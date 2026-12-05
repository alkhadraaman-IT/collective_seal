import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/khatma.dart';
import '../create_khatma_notifier.dart';

class KhatmaSaveResult extends ConsumerWidget {
  const KhatmaSaveResult({
    required this.saved,
    required this.invite,
    super.key,
  });

  final Khatma saved;
  final bool invite;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref
        .watch(savedKhatmaProvider(saved.id))
        .when(
          data: (khatma) => _result(context, khatma),
          loading: () => _result(context, saved),
          error: (error, _) => Text(error.toString()),
        );
  }

  Widget _result(BuildContext context, Khatma khatma) {
    final message = switch (khatma.sync) {
      KhatmaSync.pending =>
        'تم حفظ الختمة على هذا الجهاز. ستُزامَن عند توفر الاتصال.',
      KhatmaSync.synced => 'تم إنشاء الختمة وحجز المقعد الأول لك.',
      KhatmaSync.rejected => khatma.syncError ?? 'تعذّرت مزامنة الختمة.',
    };
    if (!invite || khatma.sync == KhatmaSync.rejected) {
      return Semantics(liveRegion: true, child: Text(message));
    }

    const base = String.fromEnvironment('KHATMA_INVITE_URL');
    final uri = Uri.tryParse(base);
    final link = uri != null && uri.hasAuthority
        ? uri
              .replace(
                queryParameters: {
                  ...uri.queryParameters,
                  'code': khatma.joinCode,
                },
              )
              .toString()
        : null;
    final invitation = link ?? khatma.joinCode;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8.h,
      children: [
        Semantics(liveRegion: true, child: Text(message)),
        Text(link == null ? 'رمز الدعوة' : 'رابط الدعوة'),
        SelectableText(invitation, textDirection: TextDirection.ltr),
        OutlinedButton(
          style: OutlinedButton.styleFrom(
            foregroundColor: context.colors.primary,
          ),
          onPressed: () async {
            await Clipboard.setData(ClipboardData(text: invitation));
            if (!context.mounted) return;
            ScaffoldMessenger.of(context)
                .showSnackBar(const SnackBar(content: Text('تم نسخ الدعوة.')));
          },
          child: const Text('نسخ الدعوة'),
        ),
      ],
    );
  }
}

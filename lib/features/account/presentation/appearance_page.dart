import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/errors/failure.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/presentation/theme_mode_notifier.dart';

class AppearancePage extends ConsumerWidget {
  const AppearancePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(appThemeModeProvider);
    final colors = context.colors;
    return Scaffold(
      appBar: AppBar(
        title: const Text('المظهر'),
        backgroundColor: colors.header,
        foregroundColor: colors.onHeader,
      ),
      body: RadioGroup<ThemeMode>(
        groupValue: theme.mode,
        onChanged: (mode) async {
          if (mode == null) return;
          try {
            await ref.read(appThemeModeProvider.notifier).selectMode(mode);
          } on Failure catch (failure) {
            if (!context.mounted) return;
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(failure.message)));
          }
        },
        child: SafeArea(
          top: false,
          child: ListView(
            padding: EdgeInsets.all(16.r),
            children: [
              Material(
                color: colors.surface,
                borderRadius: BorderRadius.circular(16.r),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    for (final (mode, label) in const [
                      (ThemeMode.light, 'فاتح'),
                      (ThemeMode.dark, 'داكن'),
                      (ThemeMode.system, 'حسب النظام'),
                    ])
                      RadioListTile<ThemeMode>(
                        value: mode,
                        title: Text(label),
                        selected: mode == theme.mode,
                        enabled: !theme.saving,
                        selectedTileColor: colors.selected,
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

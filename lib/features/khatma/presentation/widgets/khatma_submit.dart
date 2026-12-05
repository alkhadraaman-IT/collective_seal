import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/khatma.dart';
import 'khatma_save_result.dart';

class KhatmaSubmit extends StatelessWidget {
  const KhatmaSubmit({
    required this.state,
    required this.invite,
    required this.onSubmit,
    required this.onReset,
    super.key,
  });

  final AsyncValue<Khatma?> state;
  final bool invite;
  final VoidCallback onSubmit;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return state.when(
      data: (saved) => saved == null
          ? _button('إنشاء الختمة', onSubmit)
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 12.h,
              children: [
                KhatmaSaveResult(saved: saved, invite: invite),
                _button('إنشاء ختمة أخرى', onReset),
              ],
            ),
      error: (error, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8.h,
        children: [
          Semantics(liveRegion: true, child: Text(error.toString())),
          _button('إعادة المحاولة', onSubmit),
        ],
      ),
      loading: () => Semantics(
        label: 'جارٍ حفظ الختمة',
        child: Container(
          height: 52.h,
          decoration: BoxDecoration(
            color: colors.control,
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
      ),
    );
  }

  Widget _button(String label, VoidCallback action) => FilledButton(
    onPressed: action,
    style: FilledButton.styleFrom(
      minimumSize: Size(0, 52.h),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
    ),
    child: Text(
      label,
      style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600),
    ),
  );
}

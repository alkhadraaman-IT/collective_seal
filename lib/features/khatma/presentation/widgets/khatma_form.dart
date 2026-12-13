import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/form_field_label.dart';
import '../../domain/khatma.dart';
import 'khatma_gender_picker.dart';
import 'khatma_invite_toggle.dart';
import 'khatma_type_picker.dart';

class KhatmaForm extends StatelessWidget {
  const KhatmaForm({
    required this.formKey,
    required this.name,
    required this.type,
    required this.gender,
    required this.date,
    required this.cityName,
    required this.invite,
    this.onType,
    this.onGender,
    this.onDate,
    this.onCity,
    this.onInvite,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController name;
  final KhatmaType type;
  final KhatmaGender gender;
  final DateTime date;
  final String? cityName;
  final bool invite;
  final ValueChanged<KhatmaType>? onType;
  final ValueChanged<KhatmaGender>? onGender;
  final VoidCallback? onDate;
  final VoidCallback? onCity;
  final ValueChanged<bool>? onInvite;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final fieldStyle = TextStyle(
      fontSize: 15.sp,
      height: 24 / 15,
      color: colors.ink,
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: colors.shadow,
            offset: Offset(0, 2.h),
            blurRadius: 6.r,
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(16.r),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 16.h,
            children: [
              _field(
                'اسم الختمة',
                Semantics(
                  label: 'اسم الختمة',
                  child: TextFormField(
                    controller: name,
                    readOnly: onType == null,
                    style: fieldStyle,
                    decoration: appFieldDecoration(
                      context,
                      hint: 'مثال: ختمة الأصدقاء — #١',
                    ),
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'أدخل اسم الختمة.'
                        : null,
                  ),
                ),
              ),
              _field(
                'نوع الختمة',
                KhatmaTypePicker(value: type, onChanged: onType),
              ),
              _field(
                'الفئة',
                KhatmaGenderPicker(value: gender, onChanged: onGender),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Flexible(child: FormFieldLabel('عدد الأعضاء')),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: colors.control,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 8.h,
                      ),
                      child: const FormFieldLabel(
                        '${Khatma.maxMembers} عضواً (ختمة كاملة)',
                      ),
                    ),
                  ),
                ],
              ),
              _field(
                'مدينة الختمة',
                FormField<String>(
                  key: ValueKey(cityName),
                  validator: (_) =>
                      cityName == null ? 'اختر مدينة لحساب وقت المغرب.' : null,
                  builder: (field) => Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      OutlinedButton(
                        onPressed: onCity,
                        child: Text(cityName ?? 'اختر المدينة'),
                      ),
                      if (field.errorText case final error?)
                        Text(
                          error,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              _field(
                switch (type) {
                  KhatmaType.weekly => 'تاريخ البدء (الجمعة عند المغرب)',
                  KhatmaType.daily => 'تاريخ البدء عند المغرب',
                  KhatmaType.monthly => 'تاريخ البدء',
                },
                Semantics(
                  button: true,
                  label: 'تاريخ البدء',
                  child: InkWell(
                    onTap: onDate,
                    borderRadius: BorderRadius.circular(12.r),
                    child: InputDecorator(
                      decoration: appFieldDecoration(context),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          '${_twoDigits(date.month)}/${_twoDigits(date.day)}/${date.year}',
                          textDirection: TextDirection.ltr,
                          style: fieldStyle,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              KhatmaInviteToggle(value: invite, onChanged: onInvite),
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(String label, Widget control) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: 4.h,
    children: [FormFieldLabel(label), control],
  );

  String _twoDigits(int value) => value.toString().padLeft(2, '0');
}

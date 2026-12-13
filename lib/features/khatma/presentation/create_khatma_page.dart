import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/theme/app_colors.dart';
import '../../prayer_reminder/domain/prayer_cities.dart';
import '../../prayer_reminder/domain/prayer_settings.dart';
import '../../prayer_reminder/presentation/prayer_city_picker.dart';
import '../../prayer_reminder/presentation/prayer_providers.dart';
import '../domain/khatma.dart';
import 'create_khatma_notifier.dart';
import 'widgets/khatma_form.dart';
import 'widgets/khatma_submit.dart';

class CreateKhatmaPage extends ConsumerStatefulWidget {
  const CreateKhatmaPage({super.key});

  @override
  ConsumerState<CreateKhatmaPage> createState() => _CreateKhatmaPageState();
}

class _CreateKhatmaPageState extends ConsumerState<CreateKhatmaPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  KhatmaType _type = KhatmaType.weekly;
  KhatmaGender _gender = KhatmaGender.male;
  static final _lastDate = DateTime(2200, 12, 31);
  DateTime _date = _weeklyDate(DateTime.now());
  PrayerPlace? _city;
  bool _invite = true;

  static DateTime _weeklyDate(DateTime date) {
    final offset = (DateTime.friday - date.weekday) % DateTime.daysPerWeek;
    final friday = DateTime(date.year, date.month, date.day + offset);
    return friday.isAfter(_lastDate)
        ? DateTime(
            date.year,
            date.month,
            date.day + offset - DateTime.daysPerWeek,
          )
        : friday;
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(1900),
      lastDate: _lastDate,
      selectableDayPredicate: _type == KhatmaType.weekly
          ? (date) => date.weekday == DateTime.friday
          : null,
    );
    if (selected == null || !mounted) return;
    setState(() => _date = selected);
  }

  Future<void> _pickCity() async {
    final city = await showPrayerCityPicker(context);
    if (city != null && mounted) setState(() => _city = city);
  }

  PrayerPlace? _selectedCity(PrayerPlace? prayerPlace) =>
      _city ??
      prayerCities.values
          .expand((cities) => cities)
          .where(
            (city) =>
                city.cityName == prayerPlace?.cityName &&
                city.timezoneId == prayerPlace?.timezoneId,
          )
          .firstOrNull;

  void _changeType(KhatmaType type) => setState(() {
    _type = type;
    if (type == KhatmaType.weekly) _date = _weeklyDate(_date);
  });

  void _submit(PrayerPlace? city) {
    if (!_formKey.currentState!.validate()) return;
    if (city == null) return;
    FocusScope.of(context).unfocus();
    ref
        .read(createKhatmaProvider.notifier)
        .submit(
          KhatmaDraft(
            name: _name.text,
            type: _type,
            gender: _gender,
            startDate: _date,
            city: city,
          ),
        );
  }

  void _reset() {
    setState(() {
      _name.clear();
      _type = KhatmaType.weekly;
      _gender = KhatmaGender.male;
      _date = _weeklyDate(DateTime.now());
      _city = null;
      _invite = true;
    });
    ref.read(createKhatmaProvider.notifier).reset();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(createKhatmaProvider);
    final city = _selectedCity(ref.watch(prayerSettingsProvider).value?.place);
    final editable = !state.isLoading && state.value == null;
    final colors = context.colors;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        toolbarHeight: 64.h,
        backgroundColor: colors.header,
        foregroundColor: colors.onHeader,
        leading: IconButton(
          tooltip: 'رجوع',
          onPressed: () => Navigator.maybePop(context),
          icon: SvgPicture.asset(
            'assets/create_khatma/back.svg',
            colorFilter: ColorFilter.mode(colors.onHeader, BlendMode.srcIn),
            width: 24.r,
            height: 24.r,
          ),
        ),
        title: Text(
          'إنشاء ختمة',
          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
        ),
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: ListView(
              padding: EdgeInsets.all(16.r),
              children: [
                KhatmaForm(
                  formKey: _formKey,
                  name: _name,
                  type: _type,
                  gender: _gender,
                  date: _date,
                  cityName: city?.cityName,
                  invite: _invite,
                  onType: editable ? _changeType : null,
                  onGender: editable
                      ? (value) => setState(() => _gender = value)
                      : null,
                  onDate: editable ? _pickDate : null,
                  onCity: editable ? _pickCity : null,
                  onInvite: editable
                      ? (value) => setState(() => _invite = value)
                      : null,
                ),
                SizedBox(height: 16.h),
                KhatmaSubmit(
                  state: state,
                  invite: _invite,
                  onSubmit: () => _submit(city),
                  onReset: _reset,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

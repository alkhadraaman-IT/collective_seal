import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../domain/prayer_cities.dart';
import '../domain/prayer_settings.dart';

Future<PrayerPlace?> showPrayerCityPicker(BuildContext context) =>
    showModalBottomSheet<PrayerPlace>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => const _PrayerCityPicker(),
    );

class _PrayerCityPicker extends StatelessWidget {
  const _PrayerCityPicker();

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    child: FractionallySizedBox(
      heightFactor: .75,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
            child: Text(
              'اختر البلد والمدينة',
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(fontSize: 20.sp),
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                for (final country in prayerCities.entries)
                  ExpansionTile(
                    key: PageStorageKey(country.key),
                    title: Text(country.key),
                    children: [
                      for (final city in country.value)
                        ListTile(
                          contentPadding: EdgeInsetsDirectional.symmetric(
                            horizontal: 32.w,
                          ),
                          title: Text(city.cityName),
                          onTap: () => Navigator.pop(context, city),
                        ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

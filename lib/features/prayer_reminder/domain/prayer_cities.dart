import 'prayer_settings.dart';

const _jordan = PrayerCalculationMethod.jordan;
const _egypt = PrayerCalculationMethod.egyptian;
const _saudi = PrayerCalculationMethod.ummAlQura;
const _karachi = PrayerCalculationMethod.karachi;
const _northAmerica = PrayerCalculationMethod.northAmerica;

const prayerCities = <String, List<PrayerPlace>>{
  'الأردن': [
    PrayerPlace('عمّان', 31.95, 35.93, 'Asia/Amman', _jordan),
    PrayerPlace('إربد', 32.56, 35.85, 'Asia/Amman', _jordan),
    PrayerPlace('العقبة', 29.53, 35.01, 'Asia/Amman', _jordan),
  ],
  'سوريا': [
    PrayerPlace('دمشق', 33.51, 36.29, 'Asia/Damascus', _egypt),
    PrayerPlace('حلب', 36.20, 37.16, 'Asia/Damascus', _egypt),
    PrayerPlace('حمص', 34.73, 36.72, 'Asia/Damascus', _egypt),
    PrayerPlace('اللاذقية', 35.52, 35.79, 'Asia/Damascus', _egypt),
  ],
  'فلسطين': [
    PrayerPlace('القدس', 31.78, 35.22, 'Asia/Jerusalem'),
    PrayerPlace('رام الله', 31.90, 35.20, 'Asia/Hebron'),
    PrayerPlace('غزة', 31.50, 34.46, 'Asia/Gaza'),
  ],
  'لبنان': [PrayerPlace('بيروت', 33.89, 35.50, 'Asia/Beirut')],
  'العراق': [PrayerPlace('بغداد', 33.32, 44.37, 'Asia/Baghdad')],
  'السعودية': [
    PrayerPlace('مكة المكرمة', 21.42, 39.83, 'Asia/Riyadh', _saudi),
    PrayerPlace('المدينة المنورة', 24.47, 39.61, 'Asia/Riyadh', _saudi),
    PrayerPlace('الرياض', 24.71, 46.68, 'Asia/Riyadh', _saudi),
    PrayerPlace('جدة', 21.54, 39.17, 'Asia/Riyadh', _saudi),
  ],
  'الإمارات': [
    PrayerPlace('أبو ظبي', 24.45, 54.38, 'Asia/Dubai'),
    PrayerPlace('دبي', 25.20, 55.27, 'Asia/Dubai'),
  ],
  'قطر': [PrayerPlace('الدوحة', 25.29, 51.53, 'Asia/Qatar')],
  'الكويت': [PrayerPlace('الكويت', 29.38, 47.99, 'Asia/Kuwait')],
  'البحرين': [PrayerPlace('المنامة', 26.23, 50.58, 'Asia/Bahrain')],
  'عُمان': [PrayerPlace('مسقط', 23.59, 58.41, 'Asia/Muscat')],
  'اليمن': [PrayerPlace('صنعاء', 15.37, 44.19, 'Asia/Aden')],
  'مصر': [
    PrayerPlace('القاهرة', 30.04, 31.24, 'Africa/Cairo', _egypt),
    PrayerPlace('الإسكندرية', 31.20, 29.92, 'Africa/Cairo', _egypt),
  ],
  'ليبيا': [PrayerPlace('طرابلس', 32.89, 13.19, 'Africa/Tripoli')],
  'تونس': [PrayerPlace('تونس', 36.81, 10.18, 'Africa/Tunis')],
  'الجزائر': [PrayerPlace('الجزائر', 36.75, 3.06, 'Africa/Algiers')],
  'المغرب': [
    PrayerPlace('الرباط', 34.02, -6.84, 'Africa/Casablanca'),
    PrayerPlace('الدار البيضاء', 33.57, -7.59, 'Africa/Casablanca'),
  ],
  'السودان': [PrayerPlace('الخرطوم', 15.50, 32.56, 'Africa/Khartoum', _egypt)],
  'تركيا': [PrayerPlace('إسطنبول', 41.01, 28.98, 'Europe/Istanbul')],
  'باكستان': [PrayerPlace('كراتشي', 24.86, 67.01, 'Asia/Karachi', _karachi)],
  'المملكة المتحدة': [PrayerPlace('لندن', 51.51, -0.13, 'Europe/London')],
  'فرنسا': [PrayerPlace('باريس', 48.86, 2.35, 'Europe/Paris')],
  'ألمانيا': [PrayerPlace('برلين', 52.52, 13.41, 'Europe/Berlin')],
  'الولايات المتحدة': [
    PrayerPlace('نيويورك', 40.71, -74.01, 'America/New_York', _northAmerica),
    PrayerPlace('شيكاغو', 41.88, -87.63, 'America/Chicago', _northAmerica),
    PrayerPlace(
      'لوس أنجلوس',
      34.05,
      -118.24,
      'America/Los_Angeles',
      _northAmerica,
    ),
  ],
  'كندا': [
    PrayerPlace('تورونتو', 43.65, -79.38, 'America/Toronto', _northAmerica),
  ],
};

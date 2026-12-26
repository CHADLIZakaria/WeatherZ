// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get network_error =>
      'تعذّر تحميل الطقس. تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get show_weather => 'عرض الطقس';

  @override
  String get toggle_favorite => 'إضافة إلى المفضلة أو إزالتها';

  @override
  String get air_quality => 'جودة الهواء';

  @override
  String get moon => 'القمر';

  @override
  String results_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نتيجة',
      many: '$count نتيجة',
      few: '$count نتائج',
      two: 'نتيجتان',
      one: 'نتيجة واحدة',
      zero: 'لا توجد نتائج',
    );
    return '$_temp0';
  }

  @override
  String get moon_new => 'قمر جديد';

  @override
  String get moon_waxing_crescent => 'هلال متزايد';

  @override
  String get moon_first_quarter => 'التربيع الأول';

  @override
  String get moon_waxing_gibbous => 'أحدب متزايد';

  @override
  String get moon_full => 'بدر';

  @override
  String get moon_waning_gibbous => 'أحدب متناقص';

  @override
  String get moon_last_quarter => 'التربيع الأخير';

  @override
  String get moon_waning_crescent => 'هلال متناقص';

  @override
  String get aq_good => 'جيد';

  @override
  String get aq_moderate => 'متوسط';

  @override
  String get aq_sensitive => 'غير صحي للفئات الحساسة';

  @override
  String get aq_unhealthy => 'غير صحي';

  @override
  String get aq_very_unhealthy => 'غير صحي جدًا';

  @override
  String get aq_hazardous => 'خطير';

  @override
  String hours_minutes(int hours, int minutes) {
    return '$hours س $minutes د';
  }

  @override
  String get sun_and_moon => 'الشمس والقمر';

  @override
  String get max => 'الأعلى';

  @override
  String get min => 'الأدنى';

  @override
  String get day_length => 'طول النهار';

  @override
  String get direction_short => 'اتجاه';

  @override
  String get wind => 'الرياح';

  @override
  String get pressure => 'الضغط';

  @override
  String get pressure_unit => 'وحدة الضغط';

  @override
  String get visibility => 'الرؤية';

  @override
  String get precipitation => 'الهطول';

  @override
  String get rainfall => 'الأمطار';

  @override
  String get rain => 'الأمطار';

  @override
  String get wind_gust => 'زخات الرياح';

  @override
  String get dew_point => 'نقطة الندى';

  @override
  String get gusts => 'الهبات';

  @override
  String get humidity => 'الرطوبة';

  @override
  String get cloud_cover => 'تغطية السحب';

  @override
  String get uv => 'الأشعة فوق البنفسجية';

  @override
  String get hourly_forecast => 'التوقعات الساعية';

  @override
  String get hours => 'ساعات';

  @override
  String get daily_forecast => 'التوقعات اليومية';

  @override
  String get days => 'أيام';

  @override
  String get home => 'الرئيسية';

  @override
  String get my_position => 'موقعي';

  @override
  String get search => 'البحث';

  @override
  String get hint_search => 'أدخل اسم المدينة أو الموقع';

  @override
  String get settings => 'الإعدادات';

  @override
  String get my_favorites => 'المفضلة';

  @override
  String get latitude => 'خط العرض';

  @override
  String get longitude => 'خط الطول';

  @override
  String get add_favorites => 'أضف إلى المفضلة';

  @override
  String get units_of_measurement => 'وحدات القياس';

  @override
  String get temperature_unit => 'وحدة الحرارة';

  @override
  String get wind_speed_unit => 'وحدة سرعة الرياح';

  @override
  String get language => 'اللغة';

  @override
  String get english => 'الإنجليزية';

  @override
  String get arabic => 'العربية';

  @override
  String get french => 'الفرنسية';

  @override
  String get sunrise => 'شروق الشمس';

  @override
  String get sunset => 'غروب الشمس';

  @override
  String get moonrise => 'شروق القمر';

  @override
  String get moonset => 'غروب القمر';

  @override
  String get no_moonset => 'لا يوجد غروب للقمر';

  @override
  String get snow_chance => 'فرصة تساقط الثلوج';

  @override
  String get will_it_snow => 'هل سيثلج؟';

  @override
  String get rain_chance => 'فرصة هطول الأمطار';

  @override
  String get will_it_rain => 'هل سيمطر؟';

  @override
  String get average_humidity => 'متوسط الرطوبة';

  @override
  String get total_snowfall => 'إجمالي تساقط الثلوج';

  @override
  String get total_precipitation => 'إجمالي الهطول';

  @override
  String get maximum_wind => 'أقصى سرعة رياح';

  @override
  String get wind_direction => 'اتجاه الرياح';

  @override
  String get feels_like => 'يشعر كما لو';

  @override
  String get snow => 'ثلج';

  @override
  String get yes => 'نعم';

  @override
  String get no => 'لا';

  @override
  String next_x_days(int numberDays) {
    return '$numberDays الأيام التالية';
  }

  @override
  String get location_permission_title => 'السماح بالوصول إلى موقعك';

  @override
  String get location_permission_description =>
      'سنحتاج إلى موقعك لتقديم تجربة أفضل لك';

  @override
  String get accept_permission => 'قبول الإذن';

  @override
  String get not_now => 'ليس الآن';

  @override
  String get details => 'التفاصيل';
}

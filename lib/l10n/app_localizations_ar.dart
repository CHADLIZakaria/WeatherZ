// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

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
  String get dew_point => 'Dew Point';

  @override
  String get gusts => 'Gusts';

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

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get network_error =>
      'Could not load the weather. Check your connection and try again.';

  @override
  String get retry => 'Retry';

  @override
  String get show_weather => 'Show weather';

  @override
  String get toggle_favorite => 'Add or remove favorite';

  @override
  String get air_quality => 'Air quality';

  @override
  String get moon => 'Moon';

  @override
  String results_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count results',
      one: '1 result',
      zero: 'No results',
    );
    return '$_temp0';
  }

  @override
  String get moon_new => 'New Moon';

  @override
  String get moon_waxing_crescent => 'Waxing Crescent';

  @override
  String get moon_first_quarter => 'First Quarter';

  @override
  String get moon_waxing_gibbous => 'Waxing Gibbous';

  @override
  String get moon_full => 'Full Moon';

  @override
  String get moon_waning_gibbous => 'Waning Gibbous';

  @override
  String get moon_last_quarter => 'Last Quarter';

  @override
  String get moon_waning_crescent => 'Waning Crescent';

  @override
  String get aq_good => 'Good';

  @override
  String get aq_moderate => 'Moderate';

  @override
  String get aq_sensitive => 'Unhealthy for sensitive groups';

  @override
  String get aq_unhealthy => 'Unhealthy';

  @override
  String get aq_very_unhealthy => 'Very unhealthy';

  @override
  String get aq_hazardous => 'Hazardous';

  @override
  String hours_minutes(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get sun_and_moon => 'Sun & moon';

  @override
  String get max => 'Max';

  @override
  String get min => 'Min';

  @override
  String get day_length => 'Day length';

  @override
  String get direction_short => 'Dir.';

  @override
  String get wind => 'Wind';

  @override
  String get pressure => 'Pressure';

  @override
  String get pressure_unit => 'Pressure Unit';

  @override
  String get visibility => 'Visibility';

  @override
  String get precipitation => 'Precipitation';

  @override
  String get rainfall => 'Rainfall';

  @override
  String get rain => 'Rain';

  @override
  String get wind_gust => 'Wind Gust';

  @override
  String get dew_point => 'Dew point';

  @override
  String get gusts => 'Gusts';

  @override
  String get humidity => 'Humidity';

  @override
  String get cloud_cover => 'Cloud Cover';

  @override
  String get uv => 'UV';

  @override
  String get hourly_forecast => 'Hourly Forecast';

  @override
  String get hours => 'Hours';

  @override
  String get daily_forecast => 'Daily Forecast';

  @override
  String get days => 'Days';

  @override
  String get home => 'Home';

  @override
  String get my_position => 'My Position';

  @override
  String get search => 'Search';

  @override
  String get hint_search => 'Enter city name or location';

  @override
  String get settings => 'Settings';

  @override
  String get my_favorites => 'My Favorites';

  @override
  String get latitude => 'Latitude';

  @override
  String get longitude => 'Longitude';

  @override
  String get add_favorites => 'Add Your Favorites';

  @override
  String get units_of_measurement => 'Units of Measurement';

  @override
  String get temperature_unit => 'Temperature Unit';

  @override
  String get wind_speed_unit => 'Wind Speed Unit';

  @override
  String get language => 'Language';

  @override
  String get english => 'English';

  @override
  String get arabic => 'Arabic';

  @override
  String get french => 'French';

  @override
  String get sunrise => 'Sunrise';

  @override
  String get sunset => 'Sunset';

  @override
  String get moonrise => 'Moonrise';

  @override
  String get moonset => 'Moonset';

  @override
  String get no_moonset => 'No Moonset';

  @override
  String get snow_chance => 'Snow Chance';

  @override
  String get will_it_snow => 'Will it snow?';

  @override
  String get rain_chance => 'Chance of rain';

  @override
  String get will_it_rain => 'Will it rain?';

  @override
  String get average_humidity => 'Average humidity';

  @override
  String get total_snowfall => 'Total snowfall';

  @override
  String get total_precipitation => 'Total precipitation';

  @override
  String get maximum_wind => 'Maximum wind';

  @override
  String get wind_direction => 'Wind direction';

  @override
  String get feels_like => 'Feels like';

  @override
  String get snow => 'Snow';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String next_x_days(int numberDays) {
    return 'Next $numberDays days';
  }

  @override
  String get location_permission_title => 'Allow access to your location';

  @override
  String get location_permission_description =>
      'We\'ll need your location to provide you with a better experience';

  @override
  String get accept_permission => 'Accept Permission';

  @override
  String get not_now => 'Not Now';

  @override
  String get details => 'Details';
}

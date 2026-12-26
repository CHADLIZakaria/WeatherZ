import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:weather/models/forecast_model.dart';
import 'package:weather/shared/constants/constants.dart';
import 'package:weather/l10n/app_localizations.dart';

class HelperUnits {
  /// Keeps [s] in left-to-right order inside right-to-left text (e.g. Arabic).
  static String ltr(String s) => '\u2066$s\u2069';

  /// The next [count] hours from [nowEpoch] (the city's local time), across all [days].
  /// Keeps the hour that is currently running, so the list never shrinks toward midnight.
  static List<Hour> upcomingHours(List<Forecastday> days, int nowEpoch, int count) {
    final hours = days.expand((day) => day.hour ?? <Hour>[]).where((hour) {
      return (hour.timeEpoch ?? 0) + 3600 > nowEpoch;
    }).toList();
    return hours.take(count).toList();
  }

  static String getTemp({required double tempC, required double tempF}) {
    return settingValue(idTemp) == 'C' ? '$tempC °C' : '$tempF °F';
  }

  static String getWind({required double windKmh, required double windMh}) {
    return settingValue(idWind) == 'kmh' ? '$windKmh km/h' : '$windMh m/h';
  }

  static String getPressure({required double pressureMb, required double pressureIn}) {
    return settingValue(idPressure) == 'mb' ? '$pressureMb mb' : '$pressureIn in';
  }

  static String getPrecipitation({required double precipitationMm, required double precipitationIn}) {
    return settingValue(idPrecipitation) == 'mm' ? '$precipitationMm mm' : '$precipitationIn in';
  }

  static String getVisibility({required double visibilityMiles, required double visibilityKm}) {
    return settingValue(idVision) == 'km' ? '$visibilityKm km' : '$visibilityMiles miles';
  }

  static String dayFormat() {
    switch (settingValue(idLang)) {
      case 'fr':
        return 'fr_FR';
      case 'ar':
        return 'ar';
      default:
        return 'en_US';
    }
  }

  static String moonPhaseLabel(AppLocalizations l, String? phase) {
    switch (phase) {
      case 'New Moon':
        return l.moon_new;
      case 'Waxing Crescent':
        return l.moon_waxing_crescent;
      case 'First Quarter':
        return l.moon_first_quarter;
      case 'Waxing Gibbous':
        return l.moon_waxing_gibbous;
      case 'Full Moon':
        return l.moon_full;
      case 'Waning Gibbous':
        return l.moon_waning_gibbous;
      case 'Last Quarter':
        return l.moon_last_quarter;
      case 'Waning Crescent':
        return l.moon_waning_crescent;
      default:
        return phase ?? '';
    }
  }

  /// Label for the US EPA air quality index (1 to 6).
  static String airQualityLabel(AppLocalizations l, dynamic index) {
    switch (index) {
      case 1:
        return l.aq_good;
      case 2:
        return l.aq_moderate;
      case 3:
        return l.aq_sensitive;
      case 4:
        return l.aq_unhealthy;
      case 5:
        return l.aq_very_unhealthy;
      case 6:
        return l.aq_hazardous;
      default:
        return '';
    }
  }

  static String getStringBool({required BuildContext context, required int status}) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    return status == 1 ? appLocalizations.yes : appLocalizations.no;
  }
}

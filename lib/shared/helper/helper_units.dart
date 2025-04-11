import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';
import 'package:weather/shared/constants/constants.dart';
import 'package:weather/shared/network/local/cache_helper.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class HelperUnits {
  static String getTemp({required double tempC, required double tempF}) {
    String temp = CacheHelper.getData(key: 'params')[ID_TEMP];
    if(temp  == 'C') {
      return '$tempC °C';
    }
    else {
      return '$tempF °F';
    }
  }

  static String getWind({required double windKmh, required double windMh}) {
    String windUnit = CacheHelper.getData(key: 'params')[ID_WIND];
    if(windUnit  == 'kmh') {
      return '$windKmh km/h';
    }
    else {
      return '$windMh m/h';
    }
  }

  static String getPressure({required double pressureMb, required double pressureIn}) {
    String pressureUnit = CacheHelper.getData(key: 'params')[ID_PRESSURE];
    if(pressureUnit  == 'mb') {
      return '$pressureMb mb';
    }
    else {
      return '$pressureIn in';
    }
  }

  static String getPrecipitation({required double precipitationMm, required double precipitationIn}) {
    String precipitationUnit = CacheHelper.getData(key: 'params')[ID_PRECIPITATION];
    if(precipitationUnit  == 'mm') {
      return '$precipitationMm mm';
    }
    else {
      return '$precipitationIn in';
    }
  }

  static String getVisibility({required double visibilityMiles, required double visibilityKm}) {
    String visibilityUnit = CacheHelper.getData(key: 'params')[ID_VISION];
    if(visibilityUnit  == 'km') {
      return '$visibilityMiles km';
    }
    else {
      return '$visibilityKm miles';
    }
  }

  static String dayFormat() {
    String lang = CacheHelper.getData(key: 'params')[ID_LANG];
    if(lang == 'fr') {
      return 'fr_FR';
    }
    else if(lang == 'ar') {
      return 'ar_AR';
    }
    else {
      return 'en_US';
    }
  }

  static String getStringBool({required BuildContext context,required int status}) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    if(status  == 1) {
      return appLocalizations.yes;
    }
    else {
      return appLocalizations.no;
    }
  }
}
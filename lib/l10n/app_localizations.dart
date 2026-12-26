import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    ...GlobalMaterialLocalizations.delegates,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr')
  ];

  /// No description provided for @network_error.
  ///
  /// In en, this message translates to:
  /// **'Could not load the weather. Check your connection and try again.'**
  String get network_error;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @show_weather.
  ///
  /// In en, this message translates to:
  /// **'Show weather'**
  String get show_weather;

  /// No description provided for @toggle_favorite.
  ///
  /// In en, this message translates to:
  /// **'Add or remove favorite'**
  String get toggle_favorite;

  /// No description provided for @air_quality.
  ///
  /// In en, this message translates to:
  /// **'Air quality'**
  String get air_quality;

  /// No description provided for @moon.
  ///
  /// In en, this message translates to:
  /// **'Moon'**
  String get moon;

  /// No description provided for @results_count.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No results} =1{1 result} other{{count} results}}'**
  String results_count(int count);

  /// No description provided for @moon_new.
  ///
  /// In en, this message translates to:
  /// **'New Moon'**
  String get moon_new;

  /// No description provided for @moon_waxing_crescent.
  ///
  /// In en, this message translates to:
  /// **'Waxing Crescent'**
  String get moon_waxing_crescent;

  /// No description provided for @moon_first_quarter.
  ///
  /// In en, this message translates to:
  /// **'First Quarter'**
  String get moon_first_quarter;

  /// No description provided for @moon_waxing_gibbous.
  ///
  /// In en, this message translates to:
  /// **'Waxing Gibbous'**
  String get moon_waxing_gibbous;

  /// No description provided for @moon_full.
  ///
  /// In en, this message translates to:
  /// **'Full Moon'**
  String get moon_full;

  /// No description provided for @moon_waning_gibbous.
  ///
  /// In en, this message translates to:
  /// **'Waning Gibbous'**
  String get moon_waning_gibbous;

  /// No description provided for @moon_last_quarter.
  ///
  /// In en, this message translates to:
  /// **'Last Quarter'**
  String get moon_last_quarter;

  /// No description provided for @moon_waning_crescent.
  ///
  /// In en, this message translates to:
  /// **'Waning Crescent'**
  String get moon_waning_crescent;

  /// No description provided for @aq_good.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get aq_good;

  /// No description provided for @aq_moderate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get aq_moderate;

  /// No description provided for @aq_sensitive.
  ///
  /// In en, this message translates to:
  /// **'Unhealthy for sensitive groups'**
  String get aq_sensitive;

  /// No description provided for @aq_unhealthy.
  ///
  /// In en, this message translates to:
  /// **'Unhealthy'**
  String get aq_unhealthy;

  /// No description provided for @aq_very_unhealthy.
  ///
  /// In en, this message translates to:
  /// **'Very unhealthy'**
  String get aq_very_unhealthy;

  /// No description provided for @aq_hazardous.
  ///
  /// In en, this message translates to:
  /// **'Hazardous'**
  String get aq_hazardous;

  /// Duration written as hours and minutes
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String hours_minutes(int hours, int minutes);

  /// No description provided for @sun_and_moon.
  ///
  /// In en, this message translates to:
  /// **'Sun & moon'**
  String get sun_and_moon;

  /// No description provided for @max.
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get max;

  /// No description provided for @min.
  ///
  /// In en, this message translates to:
  /// **'Min'**
  String get min;

  /// No description provided for @day_length.
  ///
  /// In en, this message translates to:
  /// **'Day length'**
  String get day_length;

  /// No description provided for @direction_short.
  ///
  /// In en, this message translates to:
  /// **'Dir.'**
  String get direction_short;

  /// The movement of air in the atmosphere
  ///
  /// In en, this message translates to:
  /// **'Wind'**
  String get wind;

  /// The force exerted by the atmosphere on a surface per unit area
  ///
  /// In en, this message translates to:
  /// **'Pressure'**
  String get pressure;

  /// Unit of measurement for pressure
  ///
  /// In en, this message translates to:
  /// **'Pressure Unit'**
  String get pressure_unit;

  /// The distance at which objects can be clearly seen
  ///
  /// In en, this message translates to:
  /// **'Visibility'**
  String get visibility;

  /// Any form of water, such as rain, snow, or sleet, that falls to the ground from the atmosphere
  ///
  /// In en, this message translates to:
  /// **'Precipitation'**
  String get precipitation;

  /// The amount of rainfall in a specific area over a certain period of time
  ///
  /// In en, this message translates to:
  /// **'Rainfall'**
  String get rainfall;

  /// No description provided for @rain.
  ///
  /// In en, this message translates to:
  /// **'Rain'**
  String get rain;

  /// A sudden, brief increase in wind speed
  ///
  /// In en, this message translates to:
  /// **'Wind Gust'**
  String get wind_gust;

  /// No description provided for @dew_point.
  ///
  /// In en, this message translates to:
  /// **'Dew point'**
  String get dew_point;

  /// No description provided for @gusts.
  ///
  /// In en, this message translates to:
  /// **'Gusts'**
  String get gusts;

  /// The amount of water vapor present in the air
  ///
  /// In en, this message translates to:
  /// **'Humidity'**
  String get humidity;

  /// The extent of the sky covered by clouds
  ///
  /// In en, this message translates to:
  /// **'Cloud Cover'**
  String get cloud_cover;

  /// Ultraviolet (UV) radiation from the sun
  ///
  /// In en, this message translates to:
  /// **'UV'**
  String get uv;

  /// Weather forecast for every hour
  ///
  /// In en, this message translates to:
  /// **'Hourly Forecast'**
  String get hourly_forecast;

  /// The specific time of each hourly forecast
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get hours;

  /// Weather forecast for each day
  ///
  /// In en, this message translates to:
  /// **'Daily Forecast'**
  String get daily_forecast;

  /// The specific day of each daily forecast
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get days;

  /// The main page or initial view
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// The current location or position
  ///
  /// In en, this message translates to:
  /// **'My Position'**
  String get my_position;

  /// Search for specific location or weather information
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// Hint for the search field
  ///
  /// In en, this message translates to:
  /// **'Enter city name or location'**
  String get hint_search;

  /// Adjust and customize application preferences
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// Saved locations or weather forecasts for quick access
  ///
  /// In en, this message translates to:
  /// **'My Favorites'**
  String get my_favorites;

  /// The angular distance of a location north or south of the earth's equator
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get latitude;

  /// The angular distance of a location east or west of the Prime Meridian
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get longitude;

  /// Add locations or weather forecasts to your favorites list
  ///
  /// In en, this message translates to:
  /// **'Add Your Favorites'**
  String get add_favorites;

  /// Units of Measurement
  ///
  /// In en, this message translates to:
  /// **'Units of Measurement'**
  String get units_of_measurement;

  /// Unit of measurement for temperature
  ///
  /// In en, this message translates to:
  /// **'Temperature Unit'**
  String get temperature_unit;

  /// Unit of measurement for wind speed
  ///
  /// In en, this message translates to:
  /// **'Wind Speed Unit'**
  String get wind_speed_unit;

  /// Key for language selection
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// English language
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// Arabic language
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic;

  /// French language
  ///
  /// In en, this message translates to:
  /// **'French'**
  String get french;

  /// The time in the morning when the sun appears or full daylight arrives
  ///
  /// In en, this message translates to:
  /// **'Sunrise'**
  String get sunrise;

  /// The time in the evening when the sun disappears or daylight fades
  ///
  /// In en, this message translates to:
  /// **'Sunset'**
  String get sunset;

  /// The time in the evening when the moon appears or rises above the horizon
  ///
  /// In en, this message translates to:
  /// **'Moonrise'**
  String get moonrise;

  /// The time in the morning when the moon disappears or sets below the horizon
  ///
  /// In en, this message translates to:
  /// **'Moonset'**
  String get moonset;

  /// Indicates that there is no moonset at this location or on this day
  ///
  /// In en, this message translates to:
  /// **'No Moonset'**
  String get no_moonset;

  /// The likelihood of snowfall occurring at a specific time or place
  ///
  /// In en, this message translates to:
  /// **'Snow Chance'**
  String get snow_chance;

  /// Inquiry about the possibility of snowfall.
  ///
  /// In en, this message translates to:
  /// **'Will it snow?'**
  String get will_it_snow;

  /// The likelihood of precipitation in the form of rain.
  ///
  /// In en, this message translates to:
  /// **'Chance of rain'**
  String get rain_chance;

  /// Inquiry about the possibility of rainfall.
  ///
  /// In en, this message translates to:
  /// **'Will it rain?'**
  String get will_it_rain;

  /// The mean level of water vapor present in the air.
  ///
  /// In en, this message translates to:
  /// **'Average humidity'**
  String get average_humidity;

  /// The cumulative amount of snowfall over a specific period of time.
  ///
  /// In en, this message translates to:
  /// **'Total snowfall'**
  String get total_snowfall;

  /// The cumulative amount of precipitation over a specific period of time, including rain, snow, or any other form of precipitation.
  ///
  /// In en, this message translates to:
  /// **'Total precipitation'**
  String get total_precipitation;

  /// The highest recorded wind speed during a specific period of time.
  ///
  /// In en, this message translates to:
  /// **'Maximum wind'**
  String get maximum_wind;

  /// The direction from which the wind is coming, expressed in degrees or cardinal directions (e.g., north, south, etc.).
  ///
  /// In en, this message translates to:
  /// **'Wind direction'**
  String get wind_direction;

  /// The perceived temperature accounting for the effects of wind chill, humidity, etc.
  ///
  /// In en, this message translates to:
  /// **'Feels like'**
  String get feels_like;

  /// The presence of snowfall, often measured in inches or centimeters.
  ///
  /// In en, this message translates to:
  /// **'Snow'**
  String get snow;

  /// Indicates the presence of snow or rain.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// Indicates the absence of snow or rain.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// Description for the next {numberDays} days
  ///
  /// In en, this message translates to:
  /// **'Next {numberDays} days'**
  String next_x_days(int numberDays);

  /// Title to request permission for accessing the user's location.
  ///
  /// In en, this message translates to:
  /// **'Allow access to your location'**
  String get location_permission_title;

  /// Prompt to request permission for accessing the user's location.
  ///
  /// In en, this message translates to:
  /// **'We\'ll need your location to provide you with a better experience'**
  String get location_permission_description;

  /// Button label to grant permission for accessing the user's location.
  ///
  /// In en, this message translates to:
  /// **'Accept Permission'**
  String get accept_permission;

  /// Option to indicate that the action will not be performed now.
  ///
  /// In en, this message translates to:
  /// **'Not Now'**
  String get not_now;

  /// Details Information.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}

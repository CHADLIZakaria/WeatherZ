// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get network_error =>
      'Impossible de charger la météo. Vérifiez votre connexion et réessayez.';

  @override
  String get retry => 'Réessayer';

  @override
  String get show_weather => 'Afficher la météo';

  @override
  String get toggle_favorite => 'Ajouter ou retirer des favoris';

  @override
  String get air_quality => 'Qualité de l\'air';

  @override
  String get moon => 'Lune';

  @override
  String results_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count résultats',
      one: '1 résultat',
      zero: 'Aucun résultat',
    );
    return '$_temp0';
  }

  @override
  String get moon_new => 'Nouvelle lune';

  @override
  String get moon_waxing_crescent => 'Croissant croissant';

  @override
  String get moon_first_quarter => 'Premier quartier';

  @override
  String get moon_waxing_gibbous => 'Gibbeuse croissante';

  @override
  String get moon_full => 'Pleine lune';

  @override
  String get moon_waning_gibbous => 'Gibbeuse décroissante';

  @override
  String get moon_last_quarter => 'Dernier quartier';

  @override
  String get moon_waning_crescent => 'Croissant décroissant';

  @override
  String get aq_good => 'Bon';

  @override
  String get aq_moderate => 'Modéré';

  @override
  String get aq_sensitive => 'Mauvais pour les groupes sensibles';

  @override
  String get aq_unhealthy => 'Mauvais';

  @override
  String get aq_very_unhealthy => 'Très mauvais';

  @override
  String get aq_hazardous => 'Dangereux';

  @override
  String hours_minutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get sun_and_moon => 'Soleil et lune';

  @override
  String get max => 'Max';

  @override
  String get min => 'Min';

  @override
  String get day_length => 'Durée du jour';

  @override
  String get direction_short => 'Dir.';

  @override
  String get wind => 'Vent';

  @override
  String get pressure => 'Pression';

  @override
  String get pressure_unit => 'Unité de pression';

  @override
  String get visibility => 'Visibilité';

  @override
  String get precipitation => 'Précipitations';

  @override
  String get rainfall => 'Pluie';

  @override
  String get rain => 'Pluie';

  @override
  String get wind_gust => 'Rafale de vent';

  @override
  String get dew_point => 'Dew Point';

  @override
  String get gusts => 'Gusts';

  @override
  String get humidity => 'Humidité';

  @override
  String get cloud_cover => 'Couverture nuageuse';

  @override
  String get uv => 'UV';

  @override
  String get hourly_forecast => 'Prévisions horaires';

  @override
  String get hours => 'Heures';

  @override
  String get daily_forecast => 'Prévisions quotidiennes';

  @override
  String get days => 'Jours';

  @override
  String get home => 'Accueil';

  @override
  String get my_position => 'Ma Position';

  @override
  String get search => 'Rechercher';

  @override
  String get hint_search => 'Entrez le nom de la ville ou l\'emplacement';

  @override
  String get settings => 'Paramètres';

  @override
  String get my_favorites => 'Mes Favoris';

  @override
  String get latitude => 'Latitude';

  @override
  String get longitude => 'Longitude';

  @override
  String get add_favorites => 'Ajouter à vos favoris';

  @override
  String get units_of_measurement => 'Unités de mesure';

  @override
  String get temperature_unit => 'Unité de température';

  @override
  String get wind_speed_unit => 'Unité de vitesse du vent';

  @override
  String get language => 'Langue';

  @override
  String get english => 'Anglais';

  @override
  String get arabic => 'Arabe';

  @override
  String get french => 'Français';

  @override
  String get sunrise => 'Lever du soleil';

  @override
  String get sunset => 'Coucher du soleil';

  @override
  String get moonrise => 'Lever de la lune';

  @override
  String get moonset => 'Coucher de la lune';

  @override
  String get no_moonset => 'Pas de coucher de lune';

  @override
  String get snow_chance => 'Risque de neige';

  @override
  String get will_it_snow => 'Va-t-il neiger?';

  @override
  String get rain_chance => 'Risque de pluie';

  @override
  String get will_it_rain => 'Va-t-il pleuvoir?';

  @override
  String get average_humidity => 'Humidité moyenne';

  @override
  String get total_snowfall => 'Chute de neige totale';

  @override
  String get total_precipitation => 'Précipitations totales';

  @override
  String get maximum_wind => 'Vent maximal';

  @override
  String get wind_direction => 'Direction du vent';

  @override
  String get feels_like => 'Ressenti';

  @override
  String get snow => 'Neige';

  @override
  String get yes => 'Oui';

  @override
  String get no => 'Non';

  @override
  String next_x_days(int numberDays) {
    return 'Prochains $numberDays jours';
  }

  @override
  String get location_permission_title =>
      'Autoriser l\'accès à votre emplacement';

  @override
  String get location_permission_description =>
      'Nous aurons besoin de votre emplacement pour vous offrir une meilleure expérience';

  @override
  String get accept_permission => 'Accepter la Permission';

  @override
  String get not_now => 'Pas maintenant';

  @override
  String get details => 'Détails';
}

import 'package:weather/shared/network/local/cache_helper.dart';

// Indexes into the settings list stored under the 'params' key.
const int idLang = 0;
const int idTemp = 1;
const int idWind = 2;
const int idPressure = 3;
const int idPrecipitation = 4;
const int idVision = 5;

/// Values used when nothing has been saved yet, in index order above.
const List<String> defaultSettings = ['en', 'C', 'kmh', 'mb', 'mm', 'km'];

/// Returns the saved value for [id], falling back to [defaultSettings].
String settingValue(int id) {
  final saved = CacheHelper.getData(key: 'params');
  if (saved is List && id < saved.length && saved[id] != null) {
    return saved[id].toString();
  }
  return defaultSettings[id];
}

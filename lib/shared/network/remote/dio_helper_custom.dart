import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:weather/shared/constants/constants.dart';

class DioHelper {
  static Dio? dio;

  static void init() {
    dio = Dio(
      BaseOptions(
        baseUrl: 'https://api.weatherapi.com/v1/',
        queryParameters: {
          'key': dotenv.env['WEATHER_API_KEY'] ?? '',
          'lang': settingValue(idLang),
        },
      ),
    );
  }

  static Future<Response> get({required String url, required Map<String, dynamic> queryParams}) {
    queryParams['lang'] = settingValue(idLang);
    return dio!.get(url, queryParameters: queryParams);
  }
}

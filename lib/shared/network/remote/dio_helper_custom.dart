import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:weather/shared/constants/constants.dart';
import 'package:weather/shared/network/local/cache_helper.dart';

class DioHelper {
  static Dio? dio;

  static void init() {
    String lang='en';
    if(CacheHelper.getData(key: 'params') != null) {
      lang = CacheHelper.getData(key: 'params')[ID_LANG];
    }
    dio = Dio(
      BaseOptions(
        baseUrl: 'http://api.weatherapi.com/v1/',
        queryParameters: {
          'key':  dotenv.env['WEATHER_API_KEY'] ?? '',
          'lang': lang
        }
      )
    );
  }

  static Future<Response> get({required url, required queryParams}) {
    queryParams['lang'] =  CacheHelper.getData(key: 'params')[ID_LANG];
    return dio!.get(url, queryParameters: queryParams);
  }

}
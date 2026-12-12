import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/layouts/cubit/cubit.dart';
import 'package:weather/shared/constants/constants.dart';
import 'package:weather/shared/cubit/states.dart';

import '../network/local/cache_helper.dart';

class AppCubit extends Cubit<AppStates> {
  AppCubit():super(AppInitialState());
  late List<Object?> params = [];

  static AppCubit get(context) => BlocProvider.of(context);

  void initSettings() {
    if(CacheHelper.getData(key: "params") == null) {
      params = ['en', 'C', 'kmh', 'mb', 'mm', 'km'];
      CacheHelper.putData(key: "params", value: params);
      return;
    }
    params = CacheHelper.getData(key: "params");
  }

  changeSettings({required int id, required String newValue, BuildContext? context}) {
    params[id] = newValue;
    CacheHelper.putData(key: "params", value: params).then((value) {
      if(value) {
        if(id == ID_LANG) {
          WeatherCubit.get(context).getHomeData();
        }
        emit(AppChangeSettingsState());
      }
    });
  }

}
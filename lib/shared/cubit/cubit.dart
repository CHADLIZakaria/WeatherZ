import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/layouts/cubit/cubit.dart';
import 'package:weather/shared/constants/constants.dart';
import 'package:weather/shared/cubit/states.dart';

import '../network/local/cache_helper.dart';

class AppCubit extends Cubit<AppStates> {
  AppCubit() : super(AppInitialState());

  List<Object?> params = [];

  static AppCubit get(BuildContext context) => BlocProvider.of(context);

  void initSettings() {
    final saved = CacheHelper.getData(key: 'params');
    if (saved == null) {
      params = List<Object?>.from(defaultSettings);
      CacheHelper.putData(key: 'params', value: params);
      return;
    }
    params = List<Object?>.from(saved as List);
  }

  void changeSettings({required int id, required String newValue, BuildContext? context}) {
    // Capture the weather cubit before the async save, so no BuildContext is used after the gap.
    final weatherCubit = (id == idLang && context != null) ? WeatherCubit.get(context) : null;
    params[id] = newValue;
    CacheHelper.putData(key: 'params', value: params).then((saved) {
      if (saved) {
        weatherCubit?.getHomeData();
        emit(AppChangeSettingsState());
      }
    });
  }
}

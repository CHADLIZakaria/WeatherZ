import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/layouts/cubit/states.dart';
import '../../models/forecast_model.dart';
import '../../models/search_model.dart';
import '../../modules/home/home_screen.dart';
import '../../modules/my_location/my_location_screen.dart';
import '../../modules/search/search_screen.dart';
import '../../modules/settings/settings_screen.dart';
import '../../shared/network/local/cache_helper.dart';
import '../../shared/network/remote/dio_helper_custom.dart';

class WeatherCubit extends Cubit<WeatherStates> {
  int currentPage = 0;
  ForecastModel? forecastModel;
  List<SearchModel>? searchModel;
  List<SearchModel> myFavorites=[];
  late SearchModel myLocation;

  List<Widget> pages = [
    const HomeScreen(),
    const MyLocationScreen(),
    SearchScreen(),
    const SettingsScreen()
  ];
  int dailyPageViewIndex = 0;

  WeatherCubit():super(WeatherInitialState()) {
    getHomeData();
  }

  static WeatherCubit get(context) => BlocProvider.of(context);

  void changeBottomNavigationBar(int index) {
    currentPage = index;
    emit(WeatherChangeBottomNavigationBarState());
  }

  void getHomeData() {
    emit(WeatherLoadingGetHomeDataState());
    DioHelper.get(url: 'forecast.json', queryParams: {'q': CacheHelper.getData(key: 'location'), 'days': '14'}).then((value) {
      forecastModel = ForecastModel.fromJSON(value.data);
      emit(WeatherGetHomeDataSuccessState());
    });
  }

  void getSearch({required String keyword}) {
    emit(WeatherLoadingSearchDataSuccessState());
    searchModel = [];
    DioHelper.get(url: 'search.json', queryParams: {'q': keyword}).then((value) {
      value.data.forEach((element) {
        searchModel?.add(SearchModel.fromJSON(element));
      });
      emit(WeatherGetSearchDataSuccessState());
    });
  }

  void toggleFavorites({required SearchModel myFavorite}) {
    if(myFavorites.contains(myFavorite)) {
      myFavorites.remove(myFavorite);
    }
    else {
      myFavorites.add(myFavorite);
    }
    CacheHelper.putData(
      key: 'favorites',
      value: myFavorites.map((favorite) =>
        "${favorite.lat},${favorite.lon}"
      ).toList()
    );
    emit(WeatherToggleFavoriteLocationState());
  }

  void setMyLocation({required SearchModel newLocation}) {
    //Add old location to favorite and Remove the new one from it
    myFavorites.add(myLocation);
    myFavorites.remove(newLocation);
    myLocation = newLocation;

    CacheHelper.putData(key: "location", value: "${newLocation.lat},${newLocation.lon}").then((value) {
      if(value) {
        getHomeData();
        emit(WeatherChangeCurrentLocationState());
      }
    });
    CacheHelper.putData(
        key: 'favorites',
        value: myFavorites.map((favorite) =>
        "${favorite.lat},${favorite.lon}"
        ).toList()
    );
  }

  void addMyLocation()  {
    if(CacheHelper.getData(key: 'location') != null) {
      String location = CacheHelper.getData(key: 'location');
      DioHelper.get(url: 'search.json', queryParams: {'q': location}).then((value) {
        value.data.forEach((element) {
          myLocation = SearchModel.fromJSON(element);
          emit(WeatherSetMyInitLocationState());
        });
      });
    }
  }

  void initMyFavorites() {
    List<Object?> favorites = CacheHelper.getData(key: 'favorites') ?? [];
    for (var favorite in favorites) {
      DioHelper.get(url: 'search.json', queryParams: {'q': favorite}).then((value) {
        value.data.forEach((element) {
          myFavorites.add(SearchModel.fromJSON(element));
          emit(WeatherSetMyFavoritesState());
        });
      });
    }
  }

  void changeDailyPageView(int index) {
    dailyPageViewIndex = index;
    emit(WeatherChangePageViewState());
  }
}
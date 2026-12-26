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
  List<SearchModel> myFavorites = [];
  SearchModel? myLocation;

  List<Widget> pages = [
    const HomeScreen(),
    const MyLocationScreen(),
    SearchScreen(),
    const SettingsScreen()
  ];
  int dailyPageViewIndex = 0;

  WeatherCubit() : super(WeatherInitialState()) {
    getHomeData();
  }

  static WeatherCubit get(BuildContext context) => BlocProvider.of(context);

  void changeBottomNavigationBar(int index) {
    currentPage = index;
    emit(WeatherChangeBottomNavigationBarState());
  }

  void getHomeData() {
    emit(WeatherLoadingGetHomeDataState());
    DioHelper.get(
      url: 'forecast.json',
      queryParams: {'q': CacheHelper.getData(key: 'location'), 'days': '14', 'aqi': 'yes'},
    ).then((value) {
      forecastModel = ForecastModel.fromJSON(value.data);
      emit(WeatherGetHomeDataSuccessState());
    }).catchError((Object error) {
      emit(WeatherRequestErrorState());
    });
  }

  void getSearch({required String keyword}) {
    emit(WeatherLoadingSearchDataSuccessState());
    DioHelper.get(url: 'search.json', queryParams: {'q': keyword}).then((value) {
      searchModel = (value.data as List)
          .map((element) => SearchModel.fromJSON(element as Map<String, dynamic>))
          .toList();
      emit(WeatherGetSearchDataSuccessState());
    }).catchError((Object error) {
      searchModel = [];
      emit(WeatherRequestErrorState());
    });
  }

  void toggleFavorites({required SearchModel myFavorite}) {
    if (myFavorites.contains(myFavorite)) {
      myFavorites.remove(myFavorite);
    } else {
      myFavorites.add(myFavorite);
    }
    _saveFavorites();
    emit(WeatherToggleFavoriteLocationState());
  }

  void setMyLocation({required SearchModel newLocation}) {
    // The previous current location becomes a favorite (unless it already is one).
    final previous = myLocation;
    if (previous != null && !myFavorites.contains(previous)) {
      myFavorites.add(previous);
    }
    myFavorites.remove(newLocation);
    myLocation = newLocation;

    CacheHelper.putData(key: 'location', value: '${newLocation.lat},${newLocation.lon}').then((saved) {
      if (saved) {
        getHomeData();
        emit(WeatherChangeCurrentLocationState());
      }
    });
    _saveFavorites();
  }

  void addMyLocation() {
    final location = CacheHelper.getData(key: 'location');
    if (location == null) return;
    DioHelper.get(url: 'search.json', queryParams: {'q': location}).then((value) {
      final results = value.data as List;
      if (results.isNotEmpty) {
        myLocation = SearchModel.fromJSON(results.first as Map<String, dynamic>);
        emit(WeatherSetMyInitLocationState());
      }
    }).catchError((Object error) {
      emit(WeatherRequestErrorState());
    });
  }

  void initMyFavorites() {
    final favorites = (CacheHelper.getData(key: 'favorites') as List?) ?? [];
    for (final favorite in favorites) {
      DioHelper.get(url: 'search.json', queryParams: {'q': favorite}).then((value) {
        for (final element in value.data as List) {
          final model = SearchModel.fromJSON(element as Map<String, dynamic>);
          if (!myFavorites.contains(model)) {
            myFavorites.add(model);
          }
        }
        emit(WeatherSetMyFavoritesState());
      }).catchError((Object error) {
        emit(WeatherRequestErrorState());
      });
    }
  }

  void changeDailyPageView(int index) {
    dailyPageViewIndex = index;
    emit(WeatherChangePageViewState());
  }

  void _saveFavorites() {
    CacheHelper.putData(
      key: 'favorites',
      value: myFavorites.map((favorite) => '${favorite.lat},${favorite.lon}').toList(),
    );
  }
}

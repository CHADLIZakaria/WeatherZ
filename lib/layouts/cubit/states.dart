abstract class WeatherStates {}

class WeatherInitialState extends WeatherStates {}

class WeatherChangeBottomNavigationBarState extends WeatherStates {}

class WeatherLoadingGetHomeDataState extends WeatherStates {}

class WeatherGetHomeDataSuccessState extends WeatherStates {}

class WeatherLoadingSearchDataSuccessState extends WeatherStates {}

class WeatherGetSearchDataSuccessState extends WeatherStates {}

class WeatherToggleFavoriteLocationState extends WeatherStates {}

class WeatherChangeCurrentLocationState extends WeatherStates {}

class WeatherSetMyInitLocationState extends WeatherStates {}

class WeatherSetMyFavoritesState extends WeatherStates {}

class WeatherChangePageViewState extends WeatherStates {}

class WeatherChangeSettingsState extends WeatherStates {}


class WeatherRequestErrorState extends WeatherStates {}

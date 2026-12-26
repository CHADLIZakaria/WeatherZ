import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:weather/layouts/cubit/states.dart';
import 'package:weather/l10n/app_localizations.dart';
import '../../layouts/cubit/cubit.dart';
import '../../models/search_model.dart';
import '../../shared/components/components.dart';
import '../../shared/constants/colors.dart';

class SearchScreen extends StatelessWidget {
  final TextEditingController searchController = TextEditingController();
  SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<WeatherCubit, WeatherStates>(
      builder: (BuildContext context, WeatherStates state) {
        WeatherCubit cubit = WeatherCubit.get(context);
        AppLocalizations appLocalizations = AppLocalizations.of(context)!;
        final results = cubit.searchModel;
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
          child: Column(
            children: [
              _buildSearchField(cubit, appLocalizations),
              const SizedBox(height: 10),
              if (results != null && results.isNotEmpty)
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 8),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  child: Text(
                    appLocalizations.results_count(results.length),
                    style: TextStyle(
                        color: textColor, fontWeight: FontWeight.w600),
                  ),
                ),
              if (results != null)
                Container(
                  constraints: const BoxConstraints(maxHeight: 400),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: const Color(0xFFEEF0F3).withValues(alpha: 0.9),
                  ),
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) =>
                        _buildSearchResult(
                            cubit, appLocalizations, results[index]),
                    itemCount: results.length,
                    separatorBuilder: (context, index) => separator(),
                  ),
                ),
            ],
          ),
        );
      },
      listener: (BuildContext context, WeatherStates state) {},
    );
  }

  /// Rounded, filled search field matching the design (icon, hint, no floating label).
  Widget _buildSearchField(
      WeatherCubit cubit, AppLocalizations appLocalizations) {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFEEF0F3).withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(CupertinoIcons.search, color: textColor),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: searchController,
              textInputAction: TextInputAction.search,
              onSubmitted: (String value) => cubit.getSearch(keyword: value),
              style: const TextStyle(fontSize: 16, color: Colors.black87),
              decoration: InputDecoration(
                border: InputBorder.none,
                isDense: true,
                hintText: appLocalizations.hint_search,
                hintStyle: TextStyle(color: Colors.grey[600], fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// One result row: name and place, a "show weather" button and a favourite toggle.
  Widget _buildSearchResult(WeatherCubit cubit,
      AppLocalizations appLocalizations, SearchModel model) {
    final region = model.region ?? '';
    final isFavorite = cubit.myFavorites.contains(model);
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  model.name ?? '',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  '${region.isNotEmpty ? '$region, ' : ''}${model.country ?? ''} · ${model.lat ?? ''}, ${model.lon ?? ''}',
                  style: TextStyle(color: Colors.grey[700], fontSize: 13),
                  textDirection: TextDirection.ltr,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: appLocalizations.show_weather,
            onPressed: () {
              cubit.setMyLocation(newLocation: model);
              cubit.changeBottomNavigationBar(0);
            },
            icon: const Icon(CupertinoIcons.placemark, color: Colors.black),
            style: _circleButtonStyle,
          ),
          const SizedBox(width: 10),
          IconButton(
            tooltip: appLocalizations.toggle_favorite,
            onPressed: () => cubit.toggleFavorites(myFavorite: model),
            icon: isFavorite
                ? const Icon(CupertinoIcons.heart_fill, color: Colors.red)
                : const Icon(CupertinoIcons.heart, color: Colors.black),
            style: _circleButtonStyle,
          ),
        ],
      ),
    );
  }

  static final ButtonStyle _circleButtonStyle = IconButton.styleFrom(
    backgroundColor: const Color(0xffDCE1EA),
    foregroundColor: Colors.white,
    shape: const CircleBorder(),
    padding: const EdgeInsets.all(12),
  );
}

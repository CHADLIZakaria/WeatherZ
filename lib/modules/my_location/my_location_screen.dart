import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/layouts/cubit/cubit.dart';
import '../../layouts/cubit/states.dart';
import '../../shared/components/components.dart';
import 'package:weather/l10n/app_localizations.dart';
import '../../shared/constants/colors.dart';

class MyLocationScreen extends StatelessWidget {
  const MyLocationScreen({super.key});

  /// Shaded, rounded body so the card matches its header and the empty-favorites block.
  static Widget _cardBody(Widget child) => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.vertical(bottom: Radius.circular(15)),
          color: const Color(0xFFEEF0F3).withValues(alpha: 0.9),
        ),
        child: child,
      );

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<WeatherCubit, WeatherStates>(
      builder: (BuildContext context, WeatherStates state) {
        AppLocalizations appLocalizations = AppLocalizations.of(context)!;
        WeatherCubit cubit = WeatherCubit.get(context);
        return SingleChildScrollView(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                defaultCard(
                  header: Text(appLocalizations.my_position),
                  body: _cardBody(
                    cubit.myLocation == null
                        ? const SizedBox(height: 60, child: Center(child: CircularProgressIndicator()))
                        : buildLocationComponent(
                            model: cubit.myLocation!,
                            context: context,
                            isLast: true,
                          ),
                  ),
                ),
                const SizedBox(height: 10),
                defaultCard(
                  header: Text(appLocalizations.my_favorites),
                  body: cubit.myFavorites.isEmpty
                      ? Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(15)),
                      color: const Color(0xFFEEF0F3).withValues(alpha: 0.9),
                    ),
                    height: 100,
                    child: Center(
                      child: Text(
                        appLocalizations.add_favorites,
                        style: TextStyle(
                          color: textColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  )
                      : _cardBody(
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (BuildContext context, int index) {
                        return buildLocationComponent(
                          model: cubit.myFavorites[index],
                          context: context,
                          isLast: index == cubit.myFavorites.length - 1,
                        );
                      },
                      itemCount: cubit.myFavorites.length,
                      separatorBuilder: (BuildContext context, int index) => Container(
                        height: 1,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
      listener: (BuildContext context, WeatherStates state) {},
    );
  }
}

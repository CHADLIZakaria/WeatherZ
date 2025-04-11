import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/layouts/cubit/cubit.dart';
import '../../layouts/cubit/states.dart';
import '../../shared/components/components.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../shared/constants/colors.dart';

class MyLocationScreen extends StatelessWidget {
  const MyLocationScreen({super.key});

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
                  body: buildLocationComponent(
                    model: cubit.myLocation,
                    context: context,
                    isLast: true,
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
                      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(5)),
                      color: Colors.white.withOpacity(0.75),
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
                      : SizedBox(
                   // height: 300, // Set a fixed height or calculate dynamically
                    child: ListView.separated(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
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

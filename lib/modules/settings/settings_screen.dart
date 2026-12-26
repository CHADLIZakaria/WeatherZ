import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/shared/constants/colors.dart';
import 'package:weather/l10n/app_localizations.dart';
import 'package:weather/shared/constants/constants.dart';
import 'package:weather/shared/cubit/cubit.dart';
import 'package:weather/shared/cubit/states.dart';
import '../../shared/components/components.dart';

class SettingsScreen extends StatelessWidget {
   const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    return BlocConsumer<AppCubit, AppStates>(
      listener: (BuildContext context, AppStates state) {  },
      builder: (BuildContext context, AppStates state) {
        var cubit = AppCubit.get(context);
        return SingleChildScrollView(
          child: SizedBox(
            width: double.infinity,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  defaultCard(
                    header: Text(appLocalizations.language),
                    body: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEEF0F3).withValues(alpha: 0.9),
                        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(15)),
                      ),
                      child: buildMeasuringUnit(
                        values: [
                          {'text': appLocalizations.english, 'code': 'en'},
                          {'text': appLocalizations.french, 'code': 'fr'},
                          {'text': appLocalizations.arabic, 'code': 'ar'},
                        ],
                        icon: Icons.language,
                        title: appLocalizations.language,
                        currentValue: cubit.params[idLang].toString(),
                        onTap: (String value) {
                          cubit.changeSettings(id: idLang, newValue: value, context: context);
                        },
                        context: context
                      ),
                    ),
                  ),
                  const SizedBox(height: 10,),
                  defaultCard(
                    header: Text(appLocalizations.units_of_measurement),
                    body: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEEF0F3).withValues(alpha: 0.9),
                        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(15)),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          //temp
                          buildMeasuringUnit(
                            values: [
                              {'text': '° C', 'code': 'C'},
                              {'text': '° F', 'code': 'F'},
                            ],
                            icon: CupertinoIcons.thermometer_sun,
                            title: appLocalizations.temperature_unit,
                            currentValue: cubit.params[idTemp].toString(),
                            context: context,
                            onTap: (String value) {
                              cubit.changeSettings(id: idTemp, newValue: value);
                            },
                          ),
                          const SizedBox(height: 10,),
                          //wind
                          buildMeasuringUnit(
                            values: [
                              {'text': 'Km/h', 'code': 'kmh'},
                              {'text': 'Miles/h', 'code': 'mh'},
                            ],
                            icon: CupertinoIcons.wind,
                            title: appLocalizations.wind_speed_unit,
                            currentValue: cubit.params[idWind].toString(),
                            context: context,
                            onTap: (String value) {
                              cubit.changeSettings(id: idWind, newValue: value);
                            },
                          ),
                          const SizedBox(height: 10,),
                          //pressure
                          buildMeasuringUnit(
                            values: [
                              {'text': 'Mb', 'code': 'mb'},
                              {'text': 'Inches', 'code': 'in'},
                            ],
                            icon: CupertinoIcons.thermometer,
                            title: appLocalizations.pressure_unit,
                            currentValue: cubit.params[idPressure].toString(),
                            context: context,
                            onTap: (String value) {
                              cubit.changeSettings(id: idPressure, newValue: value);
                            },
                          ),
                          const SizedBox(height: 10,),
                          //Precipitation
                          buildMeasuringUnit(
                            values: [
                              {'text': 'Mm', 'code': 'mm'},
                              {'text': 'In', 'code': 'in'},
                            ],
                            icon: CupertinoIcons.umbrella,
                            title: appLocalizations.precipitation,
                            currentValue: cubit.params[idPrecipitation].toString(),
                            context: context,
                            onTap: (String value) {
                              cubit.changeSettings(id: idPrecipitation, newValue: value);
                            },
                          ),
                          const SizedBox(height: 10,),
                          //Vision
                          buildMeasuringUnit(
                            values: [
                              {'text': 'Miles', 'code': 'miles'},
                              {'text': 'Km', 'code': 'km'},
                            ],
                            icon: CupertinoIcons.eye,
                            title: appLocalizations.visibility,
                            currentValue: cubit.params[idVision].toString(),
                            context: context,
                            onTap: (String value) {
                              cubit.changeSettings(id: idVision, newValue: value);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget buildMeasuringUnit({
    required List<Map<String, String>> values,
    required IconData icon,
    required String title,
    required String currentValue,
    required BuildContext context,
    required Function(String)? onTap
  }) {
    return Column(
      children: [
        Row(
          children: [
            Icon(icon, color: iconColor,),
            const SizedBox(width: 10,),
            Text(title, style: TextStyle(color: textColor),),
          ],
        ),
        const SizedBox(height: 10,),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            children: values.map((element)  {
              String text = element['text']!;
              String code = element['code']!;
              return Expanded(
                child: OutlinedButton(
                  onPressed: ()  => onTap!(code),
                 style: OutlinedButton.styleFrom(
                   side: const BorderSide(
                     color: Colors.white,
                     width: 1
                   ),
                   foregroundColor: currentValue==code  ? Colors.white : iconColor,
                   backgroundColor: currentValue==code ? iconColor: Colors.white,
                   shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(5)),
                   ),
                  ),
                  child: FittedBox(
                    fit: BoxFit.contain,
                    child: Text(
                      text,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16
                      ),
                    )
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }


}
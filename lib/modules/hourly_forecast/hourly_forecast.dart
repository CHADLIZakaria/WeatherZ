import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:weather/shared/helper/helper_units.dart';
import '../../models/forecast_model.dart';
import '../../shared/constants/colors.dart';
import 'package:weather/l10n/app_localizations.dart';
import 'dart:ui' as ui;

class HourlyForecast extends StatelessWidget {
  final List<Hour> hours;
  final bool isDay;
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  HourlyForecast({super.key, required this.hours, required this.isDay});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        key: scaffoldKey,
        body: Container(
          decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(
                    isDay ?
                    'assets/images/background_day.jpeg':
                    'assets/images/background_night.jpg'),
                  fit: BoxFit.cover,
                  opacity: .9
              )
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 0),
            child: Container(
              color: Colors.white.withValues(alpha: .7),
              child: SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          MaterialButton(
                              minWidth: 10,
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: const Icon(Icons.chevron_left, size: 30,),
                          ),
                          Text(
                            DateFormat("EEEE MM/y", HelperUnits.dayFormat()).format(DateFormat("yyyy-MM-dd HH:mm").parse(hours[0].time!)),
                            style: const TextStyle(fontSize: 18),
                          )
                        ],
                      ),
                    ),
                    const Divider(),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ListView.separated(
                          physics: const BouncingScrollPhysics(),
                          itemBuilder: (BuildContext context, int index) {
                            return buildHourWidget(model: hours[index], context: context);
                          },
                          separatorBuilder: (BuildContext context, int index) {
                            return Container(
                              height: 1,
                              color: Colors.grey,
                            );
                          },
                          itemCount: hours.length,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        )
    );
  }

  Widget buildHourWidget({required Hour model, required BuildContext context}) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(
                width: 65,
                child: Text(
                  DateFormat("HH:mm").format(DateFormat("yyyy-MM-dd HH:mm").parse(model.time!)),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(width: 10,),
              Text(
                model.condition!.text!,
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold
                ),
              ),
              const Spacer(),
              MaterialButton(
                  padding: const EdgeInsets.all(0),
                  minWidth: 50,
                  height: 30,
                  elevation: 10,
                  onPressed: () {
                    scaffoldKey.currentState?.showBottomSheet(
                            (context) => buildBottomSheet(
                            model: model,
                            context: context
                        )
                    );
                  },
                  child: Row(
                    children: [
                      const SizedBox(width: 5,),
                      Text(
                        appLocalizations.details,
                        style: TextStyle(
                            color: textColor
                        ),
                      ),
                      const SizedBox(width: 5,),
                      Icon(
                          CupertinoIcons.right_chevron,
                          size: 14,
                          color: textColor
                      ),
                    ],
                  )
              )
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Image(image: NetworkImage('https:${model.condition!.icon!}'),
                    width: 65,
                    height: 65,
                    fit: BoxFit.cover,
                  ),
                  Text(
                    HelperUnits.getTemp(tempC: model.tempC!, tempF: model.tempF!),
                    textDirection: ui.TextDirection.ltr,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 25,
                      fontFamily: 'Caveat'
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 10,),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.thermostat_outlined, color: iconColor,),
                        const SizedBox(width: 5,),
                        Text(appLocalizations.feels_like, style: textStyle,),
                        const Spacer(),
                        Text(
                          HelperUnits.getTemp(tempC: model.feelslikeC!, tempF: model.feelslikeF!),
                          textDirection: ui.TextDirection.ltr,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 22,
                            fontFamily: 'Caveat',
                            color: textColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10,),
                    Row(
                      children: [
                        Icon(CupertinoIcons.wind, color: iconColor,),
                        const SizedBox(width: 5,),
                        Text(appLocalizations.wind, style: textStyle,),
                        const Spacer(),
                        Text(
                          HelperUnits.getWind(windMh: model.windMph!, windKmh: model.windKph!),
                          style: valueTextStyle,
                          textDirection: ui.TextDirection.ltr,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10,),
                    Row(
                      children: [
                        Icon(CupertinoIcons.wind_snow, color: iconColor,),
                        const SizedBox(width: 5,),
                        Text(appLocalizations.wind_gust, style: textStyle,),
                        const Spacer(),
                        Text(
                          HelperUnits.getWind(windMh: model.gustMph!, windKmh: model.gustKph!),
                          style: valueTextStyle,
                          textDirection: ui.TextDirection.ltr,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10,),
                    Row(
                      children: [
                        Icon(CupertinoIcons.umbrella, color: iconColor,),
                        const SizedBox(width: 5,),
                        Text(appLocalizations.precipitation, style: textStyle,),
                        const Spacer(),
                        Text(
                          HelperUnits.getPrecipitation(
                              precipitationIn: model.precipIn!,
                              precipitationMm: model.precipMm!
                          ),
                          style: valueTextStyle,
                          textDirection: ui.TextDirection.ltr,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10,),
                    Row(
                      children: [
                        Icon(CupertinoIcons.cloud, color: iconColor,),
                        const SizedBox(width: 5,),
                        Text(appLocalizations.cloud_cover, style: textStyle,),
                        const Spacer(),
                        Text(
                          '${model.cloud} %',
                          style: valueTextStyle,
                          textDirection: ui.TextDirection.ltr,
                        ),
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
  
  Widget buildBottomSheet({required Hour model, required BuildContext context}) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    return SafeArea(
      child: Container(
          height: MediaQuery.of(context).size.height * 1,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 20,),
              Row(
                children: [
                  Expanded(
                    child: Center(
                        child: Text(
                          DateFormat("HH:mm, MM/y", HelperUnits.dayFormat()).format(DateFormat("yyyy-MM-dd HH:mm").parse(model.time!)),
                          style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600
                          ),
                        )
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.close),
                  )
                ],
              ),
              const Divider(),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image(image: NetworkImage('https:${model.condition!.icon!}')),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      HelperUnits.getTemp(tempC: model.tempC!, tempF: model.tempF!),
                                      style: const TextStyle(
                                          fontSize: 30,
                                          fontWeight: FontWeight.w700,
                                          fontFamily: 'Caveat'
                                      ),
                                    ),
                                    const SizedBox(width: 20,),
                                    Text(model.condition!.text!,
                                      style: const TextStyle(
                                        fontSize: 25,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(CupertinoIcons.thermometer_sun, color: iconColor,),
                                    const SizedBox(width: 5,),
                                    Text(appLocalizations.feels_like, style: textStyle,),
                                  ],
                                ),
                                Text(
                                  HelperUnits.getTemp(tempC: model.feelslikeC!, tempF: model.feelslikeF!),
                                  style: valueTextStyle,
                                  textDirection: ui.TextDirection.ltr,
                                ),
                              ],
                            ),
                            const Divider(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(CupertinoIcons.wind, color: iconColor,),
                                    const SizedBox(width: 5,),
                                    Text(appLocalizations.wind, style: textStyle,),
                                  ],
                                ),
                                Text(
                                  HelperUnits.getWind(
                                      windMh: model.windMph!,
                                      windKmh: model.windMph!
                                  ),
                                  style: valueTextStyle,
                                  textDirection: ui.TextDirection.ltr,
                                ),
                              ],
                            ),
                            const Divider(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(CupertinoIcons.compass, color: iconColor,),
                                    const SizedBox(width: 5,),
                                    Text(appLocalizations.wind_direction, style: textStyle,),
                                  ],
                                ),
                                Text(
                                  '${model.windDegree} ${model.windDir}',
                                  style: valueTextStyle,
                                  textDirection: ui.TextDirection.ltr,
                                ),
                              ],
                            ),
                            const Divider(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(CupertinoIcons.wind_snow, color: iconColor,),
                                    const SizedBox(width: 5,),
                                    Text(appLocalizations.wind_gust, style: textStyle,),
                                  ],
                                ),
                                Text(
                                  HelperUnits.getWind(
                                    windMh: model.gustMph!,
                                    windKmh: model.gustKph!,
                                  ),
                                  style: valueTextStyle,
                                  textDirection: ui.TextDirection.ltr,
                                ),
                              ],
                            ),
                            const Divider(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(CupertinoIcons.cloud, color: iconColor,),
                                    const SizedBox(width: 5,),
                                    Text(appLocalizations.cloud_cover, style: textStyle,),
                                  ],
                                ),
                                Text(
                                  '${model.cloud} %',
                                  style: valueTextStyle,
                                  textDirection: ui.TextDirection.ltr,
                                ),
                              ],
                            ),
                            const Divider(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.dew_point, color: iconColor,),
                                    const SizedBox(width: 5,),
                                    Text(appLocalizations.pressure, style: textStyle,),
                                  ],
                                ),
                                Text(
                                  HelperUnits.getPressure(
                                      pressureMb: model.pressureMb!,
                                      pressureIn: model.pressureIn!
                                  ),
                                  style: valueTextStyle,
                                  textDirection: ui.TextDirection.ltr,
                                ),
                              ],
                            ),
                            const Divider(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(CupertinoIcons.thermometer, color: iconColor,),
                                    const SizedBox(width: 5,),
                                    Text(appLocalizations.humidity, style: textStyle,),
                                  ],
                                ),
                                Text(
                                  '${model.humidity} %',
                                  style: valueTextStyle,
                                  textDirection: ui.TextDirection.ltr,
                                ),
                              ],
                            ),
                            const Divider(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(CupertinoIcons.question_circle, color: iconColor,),
                                    const SizedBox(width: 5,),
                                    Text(appLocalizations.will_it_rain, style: textStyle,),
                                  ],
                                ),
                                Text(
                                  HelperUnits.getStringBool(
                                      context: context,
                                      status: model.willItRain
                                  ),
                                  style: valueTextStyle,
                                  textDirection: ui.TextDirection.ltr,
                                ),
                              ],
                            ),
                            const Divider(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(CupertinoIcons.cloud_rain, color: iconColor,),
                                    const SizedBox(width: 5,),
                                    Text(appLocalizations.rain_chance, style: textStyle,),
                                  ],
                                ),
                                Text(
                                  '${model.chanceOfRain} %',
                                  style: valueTextStyle,
                                  textDirection: ui.TextDirection.ltr,
                                ),
                              ],
                            ),
                            const Divider(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(CupertinoIcons.umbrella, color: iconColor,),
                                    const SizedBox(width: 5,),
                                    Text(appLocalizations.precipitation, style: textStyle,),
                                  ],
                                ),
                                Text(
                                  HelperUnits.getPrecipitation(
                                      precipitationMm: model.precipMm!,
                                      precipitationIn: model.precipIn!
                                  ),
                                  style: valueTextStyle,
                                  textDirection: ui.TextDirection.ltr,
                                ),
                              ],
                            ),
                            const Divider(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(CupertinoIcons.question_circle, color: iconColor,),
                                    const SizedBox(width: 5,),
                                    Text(appLocalizations.will_it_snow, style: textStyle,),
                                  ],
                                ),
                                Text(
                                  HelperUnits.getStringBool(
                                      context: context,
                                      status: model.willItSnow
                                  ),
                                  style: valueTextStyle,
                                  textDirection: ui.TextDirection.ltr,
                                ),
                              ],
                            ),
                            const Divider(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(CupertinoIcons.cloud_snow, color: iconColor,),
                                    const SizedBox(width: 5,),
                                    Text(appLocalizations.snow_chance, style: textStyle,),
                                  ],
                                ),
                                Text(
                                  '${model.chanceOfSnow} %',
                                  style: valueTextStyle,
                                  textDirection: ui.TextDirection.ltr,
                                ),
                              ],
                            ),
                            const Divider(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(CupertinoIcons.snow, color: iconColor,),
                                    const SizedBox(width: 5,),
                                    Text(appLocalizations.snow, style: textStyle,),
                                  ],
                                ),
                                Text(
                                  '${model.snowCm} cm',
                                  style: valueTextStyle,
                                  textDirection: ui.TextDirection.ltr,
                                ),
                              ],
                            ),
                            const Divider(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(CupertinoIcons.eye, color: iconColor,),
                                    const SizedBox(width: 5,),
                                    Text(appLocalizations.visibility, style: textStyle,),
                                  ],
                                ),
                                Text(
                                  HelperUnits.getVisibility(
                                    visibilityKm: model.visKm,
                                    visibilityMiles: model.visMiles,
                                  ),
                                  style: valueTextStyle,
                                  textDirection: ui.TextDirection.ltr,
                                ),
                              ],
                            ),
                            const Divider(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.wb_sunny_outlined, color: iconColor,),
                                    const SizedBox(width: 5,),
                                    Text(appLocalizations.uv, style: textStyle,),
                                  ],
                                ),
                                Text(
                                  '${model.uv}',
                                  style: valueTextStyle,
                                  textDirection: ui.TextDirection.ltr,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          )
      ),
    );
  }
}
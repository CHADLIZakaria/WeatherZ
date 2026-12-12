import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:weather/shared/helper/helper_units.dart';
import '../../models/forecast_model.dart';
import '../../shared/constants/colors.dart';
import 'package:weather/l10n/app_localizations.dart';
import 'dart:ui' as ui;

import 'cubit/cubit.dart';

class DailyForecast extends StatelessWidget {
  final List<Forecastday> dailyForecast;
  final bool isDay;

  DailyForecast({super.key, required this.dailyForecast, required this.isDay});

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  final PageController _pageController =  PageController();

  @override
  Widget build(BuildContext context) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    return BlocProvider(
      create: (BuildContext context) => PageCubit(),
      child: BlocConsumer<PageCubit, int>(
        listener: (BuildContext context, int state) {  },
        builder: (BuildContext context, int pageIndex) {
          PageCubit cubit = BlocProvider.of(context);
          return Scaffold(
              key: scaffoldKey,
              body: Container(
                  decoration: BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage(isDay ?
                          'assets/images/background_day.jpeg': 'assets/images/background_night.jpg'),
                          fit: BoxFit.cover,
                          opacity: .9
                      )
                  ),
                  child: Container(
                      color: Colors.white.withValues(alpha: .7),
                      child: SafeArea(
                          child: SingleChildScrollView(
                            physics: const BouncingScrollPhysics(),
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
                                          appLocalizations.next_x_days(dailyForecast.length),
                                          style: const TextStyle(fontSize: 18),)
                                      ],
                                    ),
                                  ),
                                  Divider(color: Colors.grey[400],),
                                  const SizedBox(height: 10,),
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    height: 65,
                                    child: ListView.separated(
                                      scrollDirection: Axis.horizontal,
                                      itemBuilder: (itemBuilder, index) => OutlinedButton(
                                        style: OutlinedButton.styleFrom(
                                          side: BorderSide(color: textColor, width: index == pageIndex ? 0:1),
                                          foregroundColor: index == pageIndex ?  Colors.white : textColor,
                                          backgroundColor: index == pageIndex ? textColor : Colors.transparent,
                                          shape: const RoundedRectangleBorder(
                                            borderRadius: BorderRadius.all(Radius.circular(5)),
                                          ),
                                        ),
                                        onPressed: () {
                                          cubit.changePage(index);
                                          _pageController.animateToPage(
                                            index,
                                            duration: const Duration(milliseconds: 400),
                                            curve: Curves.fastOutSlowIn,
                                          );
                                        },
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              DateFormat("EEEE", HelperUnits.dayFormat()).format(DateFormat("yyyy-MM-dd").parse(dailyForecast[index].date!)),
                                              style: const TextStyle(fontWeight: FontWeight.bold),
                                            ),
                                            Text(
                                              DateFormat("dd/MM").format(DateFormat("yyyy-MM-dd").parse(dailyForecast[index].date!)),
                                              style: const TextStyle(fontWeight: FontWeight.bold),
                                            ),
                                          ],
                                        ),
                                      ),
                                      separatorBuilder: (BuildContext context, int index) => Container(
                                        width: 10,
                                      ),
                                      itemCount: dailyForecast.length,
                                    ),
                                  ),
                                  SizedBox(
                                    height: MediaQuery.of(context).size.height,
                                    child: PageView.builder(
                                      controller: _pageController,
                                      itemCount: dailyForecast.length,
                                      itemBuilder: (context, index) {
                                        return buildDayWidget(model: dailyForecast[index], context: context);
                                      },
                                      onPageChanged: (index) {
                                        cubit.changePage(index);
                                        _pageController.animateToPage(
                                          index,
                                          duration: const Duration(milliseconds: 400),
                                          curve: Curves.fastOutSlowIn,
                                        );
                                      },
                                    ),
                                  )
                                ]
                            ),
                          )
                      )
                  )
              )
          );
        },
      )
    );
  }

  Widget buildDayWidget({required Forecastday model, required BuildContext context}) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    return  Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image(
                image: NetworkImage('https:${model.day!.condition!.icon}'),
              ),
              const SizedBox(width: 20,),
              Column(
                children: [
                  Text(
                    HelperUnits.getTemp(tempC: model.day!.avgtempC!, tempF: model.day!.avgtempF!),
                    style: TextStyle(
                      fontFamily: 'Caveat',
                      color: textColor,
                      fontSize: 60,
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.bold
                    ),
                    textDirection: ui.TextDirection.ltr,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20,),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                HelperUnits.getTemp(tempC: model.day!.mintempC!, tempF: model.day!.mintempF!),
                textDirection: ui.TextDirection.ltr,
                style: TextStyle(
                    fontSize: 25,
                    fontFamily: 'Caveat',
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                ),),
              Text(' - ',
                style: TextStyle(
                    color: textColor,
                    fontSize: 25,
                    fontFamily: 'Caveat',
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.bold
                ),),
              Text(
                HelperUnits.getTemp(tempC: model.day!.maxtempC!, tempF: model.day!.maxtempF!),
                textDirection: ui.TextDirection.ltr,
                style: TextStyle(
                    color: textColor,
                    fontSize: 25,
                    fontFamily: 'Caveat',
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.bold,
                ),),
              const Spacer(),
              Text(model.day!.condition!.text!,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: textColor,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
          const Divider(),
          Row(
            children: [
              Icon(CupertinoIcons.wind, color: iconColor,),
              const SizedBox(width: 5,),
              Text(appLocalizations.maximum_wind, style: textStyle,),
              const Spacer(),
              Text(
                HelperUnits.getWind(
                  windMh: model.day!.maxwindMph!,
                  windKmh: model.day!.maxwindKph!,
                ),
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
              Text(appLocalizations.total_precipitation, style: textStyle,),
              const Spacer(),
              Text(
                HelperUnits.getPrecipitation(
                  precipitationMm: model.day!.totalprecipMm!,
                  precipitationIn: model.day!.totalprecipIn!,
                ),
                style: valueTextStyle,
                textDirection: ui.TextDirection.ltr,
              ),
            ],
          ),
          const SizedBox(height: 10,),
          Row(
            children: [
              Icon(CupertinoIcons.snow, color: iconColor,),
              const SizedBox(width: 5,),
              Text(appLocalizations.total_snowfall, style: textStyle,),
              const Spacer(),
              Text(
                '${model.day!.totalsnowCm} cm',
                style: valueTextStyle,
                textDirection: ui.TextDirection.ltr,
              ),
            ],
          ),
          const SizedBox(height: 10,),
          Row(
            children: [
              Icon(CupertinoIcons.thermometer, color: iconColor,),
              const SizedBox(width: 5,),
              Text(appLocalizations.average_humidity, style: textStyle,),
              const Spacer(),
              Text(
                '${model.day!.avghumidity} %',
                style: valueTextStyle,
                textDirection: ui.TextDirection.ltr,
              ),
            ],
          ),
          const SizedBox(height: 10,),
          Row(
            children: [
              Icon(CupertinoIcons.question_circle, color: iconColor,),
              const SizedBox(width: 5,),
              Text(appLocalizations.will_it_rain, style: textStyle,),
              const Spacer(),
              Text(
                HelperUnits.getStringBool(context: context, status: model.day!.dailyWillItRain),
                style: valueTextStyle,
                textDirection: ui.TextDirection.ltr,
              ),
            ],
          ),
          const SizedBox(height: 10,),
          Row(
            children: [
              Icon(CupertinoIcons.cloud_rain, color: iconColor,),
              const SizedBox(width: 5,),
              Text(appLocalizations.rain_chance, style: textStyle,),
              const Spacer(),
              Text(
                '${model.day!.dailyChanceOfRain} %',
                style: valueTextStyle,
                textDirection: ui.TextDirection.ltr,
              ),
            ],
          ),
          const SizedBox(height: 10,),
          Row(
            children: [
              Icon(CupertinoIcons.question_circle, color: iconColor,),
              const SizedBox(width: 5,),
              Text(appLocalizations.will_it_snow, style: textStyle,),
              const Spacer(),
              Text(
                HelperUnits.getStringBool(context: context, status: model.day!.dailyWillItSnow),
                style: valueTextStyle,
                textDirection: ui.TextDirection.ltr,
              ),
            ],
          ),
          const SizedBox(height: 10,),
          Row(
            children: [
              Icon(Icons.percent, color: iconColor,),
              const SizedBox(width: 5,),
              Text(appLocalizations.snow_chance, style: textStyle,),
              const Spacer(),
              Text(
                '${model.day!.dailyChanceOfSnow} %',
                style: valueTextStyle,
                textDirection: ui.TextDirection.ltr,
              ),
            ],
          ),
          const SizedBox(height: 10,),
          Row(
            children: [
              Icon(Icons.wb_sunny_outlined, color: iconColor,),
              const SizedBox(width: 12,),
              Text(appLocalizations.uv, style: textStyle,),
              const Spacer(),
              Text(
                '${model.day!.uv}',
                style: valueTextStyle,
                textDirection: ui.TextDirection.ltr,
              ),
            ],
          ),
          const SizedBox(height: 10,),
          Column(
            children: [
              const Row(
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Icon(CupertinoIcons.sun_max, color: Colors.yellowAccent, size: 38,),
                      ],
                    ),
                  ),
                  Expanded(child: Row(
                    children: [
                      Icon(CupertinoIcons.moon_circle, color: Colors.grey, size: 38,),
                    ],
                  )),
                ],
              ),
              const SizedBox(height: 20,),
              Row(
                children: [
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(appLocalizations.sunrise, style: textStyle,),
                        Text(DateFormat("HH:mm").format(DateFormat("hh:mm a").parse(model.astro!.sunrise!)), style: valueTextStyle,),
                      ],
                    ),
                  ),
                  const SizedBox(width: 20,),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(appLocalizations.moonrise, style: textStyle,),
                        Text(DateFormat("HH:mm").format(DateFormat("hh:mm a").parse(model.astro!.moonrise!)), style: valueTextStyle,),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20,),
              Row(
                children: [
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(appLocalizations.sunset, style: textStyle,),
                        Text(DateFormat("HH:mm").format(DateFormat("hh:mm a").parse(model.astro!.sunrise!)), style: valueTextStyle,),
                      ],
                    ),
                  ),
                  const SizedBox(width: 20,),

                  Expanded(
                    child:  model.astro!.moonset! == 'No moonset'?
                    Container():
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(appLocalizations.moonset, style: textStyle,),
                        Text(DateFormat("HH:mm").format(DateFormat("hh:mm a").parse(model.astro!.moonset!)), style: valueTextStyle,),
                      ],
                    ),
                  ),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }
}
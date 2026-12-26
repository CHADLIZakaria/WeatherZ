import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:intl/intl.dart';
import 'package:weather/layouts/cubit/states.dart';
import 'package:weather/modules/hourly_forecast/hourly_forecast.dart';
import 'package:weather/shared/components/components.dart';
import 'package:weather/shared/constants/colors.dart';
import '../../layouts/cubit/cubit.dart';
import '../../shared/cubit/banner_ad_cubit.dart';
import '../../shared/cubit/banner_ad_state.dart';
import '../../shared/helper/helper_units.dart';
import '../daily_forecast/daily_forecast.dart';
import 'package:weather/l10n/app_localizations.dart';
import 'dart:ui' as ui;

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<WeatherCubit, WeatherStates>(
      listener: (BuildContext context, WeatherStates state) {},
      builder: (BuildContext context, WeatherStates state) {
        WeatherCubit cubit = WeatherCubit.get(context);
        AppLocalizations appLocalizations = AppLocalizations.of(context)!;
        return state is WeatherLoadingGetHomeDataState
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: <Widget>[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                defaultText(
                                    text:
                                        '${cubit.forecastModel!.location?.name}, ${cubit.forecastModel!.location?.country}',
                                    context: context,
                                    fontWeight: FontWeight.bold),
                                defaultText(
                                    text: DateFormat('EEE dd MMM yyyy HH:mm',
                                            HelperUnits.dayFormat())
                                        .format(DateTime.parse(cubit
                                            .forecastModel!
                                            .location!
                                            .localtime!)),
                                    context: context),
                                defaultText(
                                    text:
                                        '${cubit.forecastModel!.location?.lat}, ${cubit.forecastModel!.location?.lon} ${cubit.forecastModel!.location?.tzId}',
                                    context: context,
                                    textDirection: ui.TextDirection.ltr),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              cubit.getHomeData();
                            },
                            icon: const Icon(CupertinoIcons.arrow_clockwise,
                                color: Colors.black),
                            style: IconButton.styleFrom(
                              backgroundColor: const Color(0xffDCE1EA),
                              foregroundColor: Colors.white,
                              shape: const CircleBorder(),
                              padding: const EdgeInsets.all(12),
                            ),
                          )
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              defaultText(
                                  text: HelperUnits.getTemp(
                                      tempC:
                                          cubit.forecastModel!.current?.tempC,
                                      tempF:
                                          cubit.forecastModel!.current?.tempF),
                                  fontSize: 50,
                                  textDirection: ui.TextDirection.ltr,
                                  fontWeight: FontWeight.bold,
                                  context: context),
                              defaultText(
                                  text: cubit.forecastModel!.current?.condition
                                          ?.text ??
                                      '',
                                  context: context,
                                  fontWeight: FontWeight.bold),
                              defaultText(
                                  text:
                                      '${appLocalizations.feels_like} ${HelperUnits.ltr(HelperUnits.getTemp(
                                    tempC: cubit
                                        .forecastModel!.current!.feelslikeC!,
                                    tempF: cubit
                                        .forecastModel!.current!.feelslikeF,
                                  ))}  ${appLocalizations.max} ${HelperUnits.ltr(HelperUnits.getTemp(
                                    tempC: cubit.forecastModel!.forecast!
                                        .forecastday![0].day!.maxtempC!,
                                    tempF: cubit.forecastModel!.forecast!
                                        .forecastday![0].day!.maxtempF!,
                                  ))} / ${appLocalizations.min} ${HelperUnits.ltr(HelperUnits.getTemp(
                                    tempC: cubit.forecastModel!.forecast!
                                        .forecastday![0].day!.mintempC!,
                                    tempF: cubit.forecastModel!.forecast!
                                        .forecastday![0].day!.mintempF!,
                                  ))}',
                                  context: context)
                            ],
                          ),
                          Image(
                            image: NetworkImage(
                                'https:${cubit.forecastModel!.current?.condition?.icon}'),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      defaultCard(
                        header: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(appLocalizations.hourly_forecast),
                            SizedBox(
                              height: 30,
                              child: MaterialButton(
                                  padding: const EdgeInsets.all(0),
                                  height: 30,
                                  elevation: 10,
                                  onPressed: () {
                                    Navigator.of(context)
                                        .push(MaterialPageRoute(
                                      builder: (context) => HourlyForecast(
                                          hours: HelperUnits.upcomingHours(
                                              cubit.forecastModel!.forecast!
                                                  .forecastday!,
                                              cubit.forecastModel!.location!
                                                  .localtimeEpoch as int,
                                              24),
                                          isDay: cubit.forecastModel!.current!
                                                  .isDay ==
                                              1),
                                    ));
                                  },
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        '${HelperUnits.upcomingHours(cubit.forecastModel!.forecast!.forecastday!, cubit.forecastModel!.location!.localtimeEpoch as int, 24).length} ${appLocalizations.hours}',
                                        style: TextStyle(
                                          color: textColor,
                                          decorationColor: textColor,
                                          decoration: TextDecoration.underline,
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 5,
                                      ),
                                      Icon(CupertinoIcons.right_chevron,
                                          size: 14, color: textColor)
                                    ],
                                  )),
                            )
                          ],
                        ),
                        body: buildListForecastBody(
                          list: HelperUnits.upcomingHours(
                              cubit.forecastModel!.forecast!.forecastday!,
                              cubit.forecastModel!.location!.localtimeEpoch
                                  as int,
                              6),
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      GridView.count(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        scrollDirection: Axis.vertical,
                        crossAxisCount: 3,
                        mainAxisSpacing: 5,
                        crossAxisSpacing: 5,
                        padding: EdgeInsets.zero,
                        mainAxisExtent: 100,
                        children: [
                          {
                            'title': appLocalizations.wind,
                            'subtitle':
                                '${appLocalizations.direction_short} ${cubit.forecastModel!.current?.windDir}',
                            'icon': CupertinoIcons.wind,
                            'value': HelperUnits.getWind(
                                    windKmh:
                                        cubit.forecastModel!.current?.windKph,
                                    windMh:
                                        cubit.forecastModel!.current?.windMph)
                                .split(" ")[0],
                            'unit': HelperUnits.getWind(
                                    windKmh:
                                        cubit.forecastModel!.current?.windKph,
                                    windMh:
                                        cubit.forecastModel!.current?.windMph)
                                .split(" ")[1]
                          },
                          {
                            'title': appLocalizations.gusts,
                            'icon': CupertinoIcons.wind,
                            'value': HelperUnits.getWind(
                                    windKmh:
                                        cubit.forecastModel!.current?.gustKph,
                                    windMh:
                                        cubit.forecastModel!.current?.gustMph)
                                .split(" ")[0],
                            'unit': HelperUnits.getWind(
                                    windKmh:
                                        cubit.forecastModel!.current?.gustKph,
                                    windMh:
                                        cubit.forecastModel!.current?.gustMph)
                                .split(" ")[1]
                          },
                          {
                            'title': appLocalizations.rain,
                            'subtitle':
                                '${appLocalizations.rain_chance} ${cubit.forecastModel!.forecast!.forecastday![0].day!.dailyChanceOfRain} %',
                            'icon': CupertinoIcons.umbrella,
                            'value': HelperUnits.getPrecipitation(
                                    precipitationIn:
                                        cubit.forecastModel!.current?.precipIn,
                                    precipitationMm:
                                        cubit.forecastModel!.current?.precipMm)
                                .split(" ")[0],
                            'unit': HelperUnits.getPrecipitation(
                                    precipitationIn:
                                        cubit.forecastModel!.current?.precipIn,
                                    precipitationMm:
                                        cubit.forecastModel!.current?.precipMm)
                                .split(" ")[1],
                          },
                          {
                            'title': appLocalizations.humidity,
                            'icon': CupertinoIcons.thermometer,
                            'value': cubit.forecastModel!.current?.humidity,
                            'unit': '%',
                          },
                          {
                            'title': appLocalizations.feels_like,
                            'icon': CupertinoIcons.thermometer_sun,
                            'value': HelperUnits.getTemp(
                                    tempC: cubit
                                        .forecastModel!.current?.feelslikeC,
                                    tempF: cubit
                                        .forecastModel!.current?.feelslikeF)
                                .split(" ")[0],
                            'unit': HelperUnits.getTemp(
                                    tempC: cubit
                                        .forecastModel!.current?.feelslikeC,
                                    tempF: cubit
                                        .forecastModel!.current?.feelslikeF)
                                .split(" ")[1],
                          },
                          {
                            'title': appLocalizations.dew_point,
                            'icon': CupertinoIcons.drop,
                            'value': HelperUnits.getTemp(
                                    tempC: cubit
                                        .forecastModel!.current?.feelslikeC,
                                    tempF: cubit
                                        .forecastModel!.current?.feelslikeF)
                                .split(" ")[0],
                            'unit': HelperUnits.getTemp(
                                    tempC: cubit
                                        .forecastModel!.current?.feelslikeC,
                                    tempF: cubit
                                        .forecastModel!.current?.feelslikeF)
                                .split(" ")[1],
                          },
                          {
                            'title': appLocalizations.pressure,
                            'icon': CupertinoIcons.gauge,
                            'value': HelperUnits.getPressure(
                                    pressureMb: cubit
                                        .forecastModel!.current?.pressureMb,
                                    pressureIn: cubit
                                        .forecastModel!.current?.pressureIn)
                                .split(" ")[0],
                            'unit': HelperUnits.getPressure(
                                    pressureMb: cubit
                                        .forecastModel!.current?.pressureMb,
                                    pressureIn: cubit
                                        .forecastModel!.current?.pressureIn)
                                .split(" ")[1]
                          },
                          {
                            'title': appLocalizations.visibility,
                            'icon': CupertinoIcons.eye,
                            'value': HelperUnits.getVisibility(
                                    visibilityMiles:
                                        cubit.forecastModel!.current?.visMiles,
                                    visibilityKm:
                                        cubit.forecastModel!.current?.visKm)
                                .split(" ")[0],
                            'unit': HelperUnits.getVisibility(
                                    visibilityMiles:
                                        cubit.forecastModel!.current?.visMiles,
                                    visibilityKm:
                                        cubit.forecastModel!.current?.visKm)
                                .split(" ")[1]
                          },
                          {
                            'title': appLocalizations.cloud_cover,
                            'icon': CupertinoIcons.cloud,
                            'value': cubit.forecastModel!.current?.cloud,
                            'unit': '%'
                          },
                          {
                            'title': appLocalizations.uv,
                            'icon': Icons.wb_sunny_outlined,
                            'value': cubit.forecastModel!.current?.uv,
                            'unit': '%'
                          },
                          {
                            'title': appLocalizations.air_quality,
                            'icon': CupertinoIcons.smoke,
                            'value': cubit.forecastModel!.current?.airQuality
                                    ?.usEpaIndex ??
                                '--',
                            'unit': '',
                            'subtitle': HelperUnits.airQualityLabel(
                                appLocalizations,
                                cubit.forecastModel!.current?.airQuality
                                    ?.usEpaIndex),
                          },
                          {
                            'title': appLocalizations.moon,
                            'icon': CupertinoIcons.moon,
                            'value': cubit.forecastModel!.forecast!
                                    .forecastday![0].astro!.moonIllumination ??
                                '--',
                            'unit': '%',
                            'subtitle': HelperUnits.moonPhaseLabel(
                                appLocalizations,
                                cubit.forecastModel!.forecast!.forecastday![0]
                                    .astro!.moonPhase),
                          },
                          /*
                    {
                      'title': appLocalizations.precipitation,
                      'icon': CupertinoIcons.umbrella,
                      'data': HelperUnits.getPrecipitation(
                          precipitationIn: cubit.forecastModel!.current?.precipMm,
                          precipitationMm: cubit.forecastModel!.current?.precipMm
                      )
                    },
                    {
                      'title': appLocalizations.visibility,
                      'icon': CupertinoIcons.eye,
                      'data': HelperUnits.getVisibility(
                          visibilityMiles: cubit.forecastModel!.current?.visMiles,
                          visibilityKm: cubit.forecastModel!.current?.visKm
                      )
                    },
                    {
                      'title': appLocalizations.wind_gust,
                      'icon': CupertinoIcons.wind_snow,
                      'data': HelperUnits.getWind(
                          windKmh: cubit.forecastModel!.current?.gustKph,
                          windMh: cubit.forecastModel!.current?.gustMph
                      )
                    },
                    {
                      'title': appLocalizations.cloud_cover,
                      'icon': CupertinoIcons.cloud,
                      'data': '${cubit.forecastModel!.current?.cloud} %',
                      'value': cubit.forecastModel!.current?.cloud,
                      'unit': '%'
                    },
                    {
                      'text': appLocalizations.humidity,
                      'icon': CupertinoIcons.thermometer,
                      'data': '${cubit.forecastModel!.current?.humidity} %'
                    },
                    {
                      'title': appLocalizations.uv,
                      'icon': Icons.wb_sunny_outlined,
                      'data': '${cubit.forecastModel!.current?.uv}'
                    },

                     */
                        ].map((element) {
                          return Container(
                            padding: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: Color(0xffEEF0F3).withValues(alpha: 0.9),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Icon(
                                  element['icon'] as IconData,
                                  color: iconColor,
                                ),
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        element['title'].toString(),
                                        textAlign: TextAlign.center,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        textDirection: ui.TextDirection.ltr,
                                        children: [
                                          Text(
                                            '${element['value']}',
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold),
                                            textDirection: ui.TextDirection.ltr,
                                          ),
                                          Text(' '),
                                          Text(
                                            '${element['unit']}',
                                            textDirection: ui.TextDirection.ltr,
                                          ),
                                        ],
                                      ),
                                      if (element['subtitle']
                                              ?.toString()
                                              .isNotEmpty ??
                                          false)
                                        Text(
                                          element['subtitle'].toString(),
                                          textAlign: TextAlign.center,
                                        )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                      BlocBuilder<BannerAdCubit, BannerAdState>(
                        builder: (context, state) {
                          if (state is BannerAdLoaded) {
                            final bannerAd =
                                context.read<BannerAdCubit>().bannerAd!;
                            return Column(
                              children: [
                                const SizedBox(
                                  height: 15,
                                ),
                                SizedBox(
                                    width: bannerAd.size.width.toDouble(),
                                    height: bannerAd.size.height.toDouble(),
                                    child: AdWidget(ad: bannerAd)),
                              ],
                            );
                          }
                          return const SizedBox();
                        },
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      Container(
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Color(0xffEEF0F3).withValues(alpha: 0.9),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(appLocalizations.sun_and_moon),
                            SizedBox(
                              height: 5,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Text('${appLocalizations.sunrise} '),
                                    Text(
                                      DateFormat('H:mm').format(
                                          DateFormat('hh:mm a').parse(cubit
                                                  .forecastModel!
                                                  .forecast
                                                  ?.forecastday![0]
                                                  .astro!
                                                  .sunrise ??
                                              '00:00')),
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold),
                                    )
                                  ],
                                ),
                                Row(
                                  children: [
                                    Text('${appLocalizations.sunset} '),
                                    Text(
                                      DateFormat('H:mm').format(
                                          DateFormat('hh:mm a').parse(cubit
                                                  .forecastModel!
                                                  .forecast
                                                  ?.forecastday![0]
                                                  .astro!
                                                  .sunset ??
                                              '00:00')),
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold),
                                    )
                                  ],
                                ),
                                Row(
                                  children: [
                                    Text('${appLocalizations.day_length} '),
                                    Text(
                                      getDiffDate(
                                          appLocalizations,
                                          DateFormat('H:mm a').parse(cubit
                                                  .forecastModel!
                                                  .forecast
                                                  ?.forecastday![0]
                                                  .astro!
                                                  .sunrise ??
                                              '00:00'),
                                          DateFormat('H:mm a').parse(cubit
                                                  .forecastModel!
                                                  .forecast
                                                  ?.forecastday![0]
                                                  .astro!
                                                  .sunset ??
                                              '00:00')),
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Text('${appLocalizations.moonrise} '),
                                    Text(
                                      DateFormat('H:mm').format(
                                          DateFormat('hh:mm a').parse(cubit
                                                  .forecastModel!
                                                  .forecast
                                                  ?.forecastday![0]
                                                  .astro!
                                                  .moonrise ??
                                              '00:00')),
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold),
                                    )
                                  ],
                                ),
                                Row(
                                  children: [
                                    Text('${appLocalizations.moonset} '),
                                    Text(
                                      DateFormat('H:mm').format(
                                          DateFormat('hh:mm a').parse(cubit
                                                  .forecastModel!
                                                  .forecast
                                                  ?.forecastday![0]
                                                  .astro!
                                                  .moonset ??
                                              '00:00')),
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold),
                                    )
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      defaultCard(
                          header: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(appLocalizations.daily_forecast),
                              SizedBox(
                                height: 30,
                                child: MaterialButton(
                                    padding: const EdgeInsets.all(0),
                                    height: 30,
                                    elevation: 10,
                                    onPressed: () {
                                      Navigator.of(context)
                                          .push(MaterialPageRoute(
                                        builder: (context) => DailyForecast(
                                            dailyForecast: cubit.forecastModel!
                                                .forecast!.forecastday!,
                                            isDay: cubit.forecastModel!.current!
                                                    .isDay ==
                                                1),
                                      ));
                                    },
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Text(
                                          '${cubit.forecastModel!.forecast!.forecastday!.length} ${appLocalizations.days}',
                                          style: TextStyle(
                                            color: textColor,
                                            decoration:
                                                TextDecoration.underline,
                                            decorationColor: textColor,
                                          ),
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Icon(CupertinoIcons.right_chevron,
                                            size: 14, color: textColor),
                                      ],
                                    )),
                              )
                            ],
                          ),
                          body: buildListDailyForecastBody(
                              list: cubit.forecastModel!.forecast!.forecastday!
                                  .take(7)
                                  .toList())),
                    ],
                  ),
                ),
              );
      },
    );
  }

  String getDiffDate(
      AppLocalizations appLocalizations, DateTime start, DateTime end) {
    Duration difference = end.difference(start);
    final hours = difference.inHours;
    final minutes = difference.inMinutes.remainder(60);
    return appLocalizations.hours_minutes(hours, minutes);
  }

  Widget buildListForecastBody({required List list}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFFEEF0F3).withValues(alpha: 0.9),
        borderRadius: const BorderRadius.vertical(
          bottom: Radius.circular(15),
        ),
      ),
      child: Row(
        children: List.generate(list.length, (index) {
          final item = list[index];
          return Expanded(
            child: buildItemForecastBody(
              icon: item.condition.icon,
              time: DateFormat('HH').format(
                DateTime.parse(item.time),
              ),
              temp: HelperUnits.getTemp(
                tempC: item.tempC,
                tempF: item.tempF,
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget buildItemForecastBody(
          {required String icon, required String time, required String temp}) =>
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 2),
        child: Column(
          children: [
            Text("${time}h"),
            const SizedBox(
              height: 5,
            ),
            Image(
              fit: BoxFit.cover,
              image: NetworkImage(
                'https:$icon',
              ),
              height: 50,
              width: 50,
            ),
            const SizedBox(
              height: 5,
            ),
            Text(temp, textDirection: ui.TextDirection.ltr),
          ],
        ),
      );

  Widget buildListDailyForecastBody({required List list}) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 5),
        decoration: BoxDecoration(
          color: const Color(0xFFEEF0F3).withValues(alpha: 0.9),
          borderRadius:
              const BorderRadius.vertical(bottom: Radius.circular(15)),
        ),
        child: ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (context, index) => Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(DateFormat("EEEE, MM/dd", HelperUnits.dayFormat())
                          .format(DateFormat("yyyy-MM-dd").parse(
                        list[index].date,
                      ))),
                      Row(
                        children: [
                          Image(
                            image: NetworkImage(
                                'https:${list[index].day.condition.icon}'),
                          ),
                          Text(
                            list[index].day.condition.text,
                            style: TextStyle(
                                color: textColor, fontWeight: FontWeight.w500),
                          ),
                          const Spacer(),
                          Text(
                            textDirection: ui.TextDirection.ltr,
                            HelperUnits.getTemp(
                                tempC: list[index].day.mintempC,
                                tempF: list[index].day.mintempF),
                            style: const TextStyle(
                                fontSize: 14, fontWeight: FontWeight.bold),
                          ),
                          const Text(
                            ' - ',
                            style: TextStyle(
                                fontSize: 14, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            textDirection: ui.TextDirection.ltr,
                            HelperUnits.getTemp(
                                tempC: list[index].day.maxtempC,
                                tempF: list[index].day.maxtempF),
                            style: const TextStyle(
                                fontSize: 14, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
            separatorBuilder: (context, index) => separator(),
            itemCount: list.length),
      );
}

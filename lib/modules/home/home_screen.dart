import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:weather/layouts/cubit/states.dart';
import 'package:weather/modules/hourly_forecast/hourly_forecast.dart';
import 'package:weather/shared/components/components.dart';
import 'package:weather/shared/constants/colors.dart';
import '../../layouts/cubit/cubit.dart';
import '../../shared/helper/helper_units.dart';
import '../daily_forecast/daily_forecast.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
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
        return state is WeatherLoadingGetHomeDataState ? const Center(child: CircularProgressIndicator()):
        SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: <Widget>[
                card(widget: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            defaultText(text: DateFormat("EEEE", HelperUnits.dayFormat()).format(DateFormat("yyyy-MM-dd").parse(cubit.forecastModel!.location!.localtime!)), context: context),
                            const SizedBox(width: 10,),
                            defaultText(text: '${cubit.forecastModel!.location!.localtime}', context: context),
                          ],
                        ),
                        IconButton(
                          onPressed: () {
                            cubit.getHomeData();
                          },
                          icon: const Icon(CupertinoIcons.refresh_bold)
                        )
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Row(
                              children: [
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    defaultText(text: '${appLocalizations.latitude}: ', context: context, fontSize: 12,),
                                    defaultText(text: '${appLocalizations.longitude}: ', context: context, fontSize: 12,),
                                  ],
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    defaultText(text: cubit.forecastModel!.location!.lat!.toString(), context: context, fontSize: 12,),
                                    defaultText(text: cubit.forecastModel!.location!.lon!.toString(), context: context, fontSize: 12,),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 5,),
                        defaultText(text: '|', context: context),
                        const SizedBox(width: 5,),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Text(
                                '${cubit.forecastModel!.location?.name}, ${cubit.forecastModel!.location?.country}',
                                style: const TextStyle(fontSize: 12),
                                maxLines: 2,
                                overflow: TextOverflow.fade,
                                textAlign: TextAlign.center,
                              ),
                              defaultText(
                                  text: cubit.forecastModel!.location!.tzId!,
                                  fontSize: 12,
                                  context: context),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                )),
                const SizedBox(height: 15,),
                card(
                  widget: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            Image(
                              image: NetworkImage('https:${cubit.forecastModel!.current?.condition?.icon!}'),
                            ),
                          ],
                        ),
                        const SizedBox(width: 10,),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              FittedBox(
                                child: defaultText(
                                  text: HelperUnits.getTemp(
                                      tempC: cubit.forecastModel!.current?.tempC,
                                      tempF: cubit.forecastModel!.current?.tempF
                                  ),
                                  context: context,
                                  fontSize: 45,
                                  fontFamily: 'Caveat',
                                  fontWeight: FontWeight.w700,
                                  textDirection: ui.TextDirection.ltr,
                                ),
                              ),
                              FittedBox(
                                child: Text(cubit.forecastModel!.current!.condition!.text!,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 18
                                  ),
                                )
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 15,),
                card(
                  widget: Container(
                    height: 150,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: Colors.grey.withOpacity(0.8),
                    ),
                    child: GridView.count(
                      scrollDirection: Axis.horizontal,
                      crossAxisCount: 2,
                      mainAxisSpacing: 1,
                      crossAxisSpacing: 1,
                      padding: EdgeInsets.zero,
                      childAspectRatio: 0.7,
                      children: [
                        {
                          'text': appLocalizations.wind,
                          'icon': CupertinoIcons.wind,
                          'data': HelperUnits.getWind(
                            windKmh: cubit.forecastModel!.current?.windKph,
                            windMh: cubit.forecastModel!.current?.windMph
                          )
                        },
                        {
                          'text': appLocalizations.pressure,
                          'icon': Icons.dew_point,
                          'data': HelperUnits.getPressure(
                            pressureMb: cubit.forecastModel!.current?.pressureMb,
                            pressureIn: cubit.forecastModel!.current?.pressureIn
                          )
                        },
                        {
                          'text': appLocalizations.precipitation,
                          'icon': CupertinoIcons.umbrella,
                          'data': HelperUnits.getPrecipitation(
                            precipitationIn: cubit.forecastModel!.current?.precipMm,
                            precipitationMm: cubit.forecastModel!.current?.precipMm
                          )
                        },
                        {
                          'text': appLocalizations.visibility,
                          'icon': CupertinoIcons.eye,
                          'data': HelperUnits.getVisibility(
                            visibilityMiles: cubit.forecastModel!.current?.visMiles,
                            visibilityKm: cubit.forecastModel!.current?.visKm
                          )
                        },
                        {
                          'text': appLocalizations.wind_gust,
                          'icon': CupertinoIcons.wind_snow,
                          'data': HelperUnits.getWind(
                            windKmh: cubit.forecastModel!.current?.gustKph,
                            windMh: cubit.forecastModel!.current?.gustMph
                          )
                        },
                        {
                          'text': appLocalizations.cloud_cover,
                          'icon': CupertinoIcons.cloud,
                          'data': '${cubit.forecastModel!.current?.cloud} %'
                        },
                        {
                          'text': appLocalizations.humidity,
                          'icon': CupertinoIcons.thermometer,
                          'data': '${cubit.forecastModel!.current?.humidity} %'
                        },
                        {
                          'text': appLocalizations.uv,
                          'icon': Icons.wb_sunny_outlined,
                          'data': '${cubit.forecastModel!.current?.uv}'
                        },
                      ].map((element) {
                        return Container(
                          color: const Color(0xffF8F8F8).withOpacity(0.8),
                          padding: const EdgeInsets.all(4),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(element['text'].toString()),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Icon(element['icon'] as IconData, color: iconColor,),
                                  const SizedBox(width: 2,),
                                  Text(
                                    element['data'].toString(),
                                    style: TextStyle(color: textColor),
                                    textDirection: ui.TextDirection.ltr,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
                const SizedBox(height: 15,),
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
                            Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                                HourlyForecast(
                                  hours: cubit.forecastModel!.forecast!.forecastday![0].hour!,
                                  isDay: cubit.forecastModel!.current!.isDay==1
                                ),
                            ));
                          },
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text('${cubit.forecastModel!.forecast!.forecastday![0].hour!.length} ${appLocalizations.hours}',
                                style: TextStyle(
                                  color: textColor
                                ),
                              ),
                              const SizedBox(width: 5,),
                              Icon(CupertinoIcons.right_chevron, size: 14, color: textColor)
                            ],
                          )
                        ),
                      )
                    ],
                  ),
                  body: buildListForecastBody(list: cubit.forecastModel!.forecast!.forecastday![0].hour!,),
                ),
                const SizedBox(height: 15,),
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
                              Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                                  DailyForecast(
                                    dailyForecast: cubit.forecastModel!.forecast!.forecastday!,
                                    isDay: cubit.forecastModel!.current!.isDay==1
                                  ),
                              ));
                            },
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  '${cubit.forecastModel!.forecast!.forecastday!.length} ${appLocalizations.days}',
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
                         ),
                        )
                      ],
                    ),
                    body: buildListDailyForecastBody(list: cubit.forecastModel!.forecast!.forecastday!,)
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget buildListForecastBody({required List list}) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 5),
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.75),
      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(5)),
    ),
    child: Column(
      children: [
        SizedBox(
          height: 120,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) => buildItemForecastBody(
              icon: list[index].condition.icon,
              time: DateFormat("HH:mm").format(DateFormat("yyyy-MM-dd HH:mm").parse(list[index].time)),
              temp: HelperUnits.getTemp(
                tempC: list[index].tempC,
                tempF: list[index].tempF
              )
            ),
            separatorBuilder: (context, index) => Container(
              width: 1,
              color: Colors.grey,
            ),
            itemCount: list.length
          ),
        ),
      ],
    ),
  );

  Widget buildItemForecastBody({required String icon, required String time, required String temp}) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 2),
    child: Column(
      children: [
        Image(
          fit: BoxFit.cover,
          image: NetworkImage(
            'https:$icon',
          ),
          height: 50,
          width: 50,
        ),
        Text(time, style: const TextStyle(color: Colors.grey),),
        const SizedBox(height: 5,),
        Text(
          temp,
          textDirection: ui.TextDirection.ltr,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontFamily: 'Caveat',
            fontSize: 18
          ),
        ),
      ],
    ),
  );

  Widget buildListDailyForecastBody({required List list}) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 5),
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.75),
      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(5)),
    ),
    child: ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) =>
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(DateFormat("EEEE, MM/dd", HelperUnits.dayFormat()).format(DateFormat("yyyy-MM-dd").parse(list[index].date,))),
            Row(
              children: [
                Image(
                  image: NetworkImage('https:${list[index].day.condition.icon}'),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      HelperUnits.getTemp(
                        tempC: list[index].day.avgtempC,
                        tempF: list[index].day.avgtempF
                      ),
                      textDirection: ui.TextDirection.ltr,
                      style: const TextStyle(
                        fontFamily: 'Caveat',
                        fontSize: 18,
                        fontWeight: FontWeight.bold
                      ),
                    ),
                    Text(list[index].day.condition.text,
                      style: TextStyle(
                        color: textColor,
                        fontWeight: FontWeight.w500
                      ),
                    )
                  ],
                ),
                const Spacer(),
                Text(
                  textDirection: ui.TextDirection.ltr,
                    HelperUnits.getTemp(
                        tempC: list[index].day.mintempC,
                        tempF: list[index].day.mintempF),
                  style: const TextStyle(
                    fontFamily: 'Caveat',
                    fontSize: 18,
                    fontWeight: FontWeight.bold
                ),),
                const Text(
                  ' - ',
                  style: TextStyle(
                      fontFamily: 'Caveat',
                      fontSize: 18,
                      fontWeight: FontWeight.bold
                  ),
                ),
                Text(
                  textDirection: ui.TextDirection.ltr,
                  HelperUnits.getTemp(
                      tempC: list[index].day.maxtempC,
                      tempF: list[index].day.maxtempF),
                 style: const TextStyle(
                    fontFamily: 'Caveat',
                    fontSize: 18,
                    fontWeight: FontWeight.bold
                ),),

              ],
            ),
          ],
        ),
      ),
      separatorBuilder: (context, index) => Container(
        width: double.infinity,
        height: 1,
        color: Colors.grey[400],
      ),
      itemCount: list.length
    ),
  );


}
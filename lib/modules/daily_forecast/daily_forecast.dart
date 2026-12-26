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

  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    return BlocProvider(
      create: (BuildContext context) => PageCubit(),
      child: BlocConsumer<PageCubit, int>(
        listener: (BuildContext context, int state) {},
        builder: (BuildContext context, int pageIndex) {
          PageCubit cubit = BlocProvider.of(context);
          return Scaffold(
            key: scaffoldKey,
            body: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(isDay
                      ? 'assets/images/background_day.jpeg'
                      : 'assets/images/background_night.jpg'),
                  fit: BoxFit.cover,
                  opacity: .9,
                ),
              ),
              child: SafeArea(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: () => Navigator.pop(context),
                              icon: const Icon(Icons.chevron_left, size: 30),
                            ),
                            Text(
                              appLocalizations.next_x_days(dailyForecast.length),
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),
                      // Day chips: filled when selected, outlined otherwise.
                      SizedBox(
                        height: 64,
                        child: ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          scrollDirection: Axis.horizontal,
                          itemCount: dailyForecast.length,
                          separatorBuilder: (context, index) => const SizedBox(width: 8),
                          itemBuilder: (context, index) {
                            final selected = index == pageIndex;
                            return SizedBox(
                              width: 92,
                              child: OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  side: BorderSide(color: iconColor),
                                  foregroundColor: selected ? Colors.white : iconColor,
                                  backgroundColor: selected ? iconColor : Colors.white.withValues(alpha: 0.7),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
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
                                      DateFormat("EEE", HelperUnits.dayFormat()).format(DateFormat("yyyy-MM-dd").parse(dailyForecast[index].date!)),
                                      style: const TextStyle(fontWeight: FontWeight.bold),
                                    ),
                                    Text(
                                      DateFormat("dd/MM").format(DateFormat("yyyy-MM-dd").parse(dailyForecast[index].date!)),
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height - 170,
                        child: PageView.builder(
                          controller: _pageController,
                          itemCount: dailyForecast.length,
                          itemBuilder: (context, index) =>
                              buildDayWidget(model: dailyForecast[index], context: context),
                          onPageChanged: (index) {
                            cubit.changePage(index);
                            _pageController.animateToPage(
                              index,
                              duration: const Duration(milliseconds: 400),
                              curve: Curves.fastOutSlowIn,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget buildDayWidget({required Forecastday model, required BuildContext context}) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    final day = model.day!;
    final astro = model.astro!;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          // Hero card: condition, average temperature and the day's range.
          _card(
            child: Row(
              children: [
                Image(image: NetworkImage('https:${day.condition!.icon}'), width: 72, height: 72),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        HelperUnits.getTemp(tempC: day.avgtempC!, tempF: day.avgtempF!),
                        textDirection: ui.TextDirection.ltr,
                        style: TextStyle(fontSize: 44, fontWeight: FontWeight.w600, color: textColor),
                      ),
                      Text(day.condition!.text!, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
                      const SizedBox(height: 4),
                      Text(
                        '${HelperUnits.getTemp(tempC: day.mintempC!, tempF: day.mintempF!)} – '
                        '${HelperUnits.getTemp(tempC: day.maxtempC!, tempF: day.maxtempF!)}',
                        textDirection: ui.TextDirection.ltr,
                        style: textStyle,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 2.1,
            children: [
              _tile(
                appLocalizations.maximum_wind,
                HelperUnits.getWind(windKmh: day.maxwindKph!, windMh: day.maxwindMph!),
              ),
              _tile(
                appLocalizations.average_humidity,
                '${day.avghumidity} %',
              ),
              _tile(
                appLocalizations.total_precipitation,
                HelperUnits.getPrecipitation(precipitationMm: day.totalprecipMm!, precipitationIn: day.totalprecipIn!),
                subtitle: '${appLocalizations.will_it_rain}: '
                    '${HelperUnits.getStringBool(context: context, status: day.dailyWillItRain)} · '
                    '${day.dailyChanceOfRain} %',
              ),
              _tile(
                appLocalizations.total_snowfall,
                '${day.totalsnowCm} cm',
                subtitle: '${appLocalizations.will_it_snow}: '
                    '${HelperUnits.getStringBool(context: context, status: day.dailyWillItSnow)} · '
                    '${day.dailyChanceOfSnow} %',
              ),
              _tile(appLocalizations.uv, '${day.uv}'),
            ],
          ),
          const SizedBox(height: 10),
          // Sun & moon card.
          _card(
            child: Column(
              children: [
                _row(appLocalizations.sunrise, _time(astro.sunrise), appLocalizations.sunset, _time(astro.sunset)),
                const SizedBox(height: 10),
                _row(
                  appLocalizations.moonrise,
                  _time(astro.moonrise),
                  appLocalizations.moonset,
                  astro.moonset == 'No moonset' ? '—' : _time(astro.moonset),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _card({required Widget child}) => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFFEEF0F3).withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(18),
        ),
        child: child,
      );

  Widget _tile(String title, String value, {String? subtitle}) => _card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(title, style: textStyle),
            const SizedBox(height: 4),
            Text(value, style: valueTextStyle, textDirection: ui.TextDirection.ltr),
            if (subtitle != null) Text(subtitle, style: textStyle.copyWith(fontSize: 12)),
          ],
        ),
      );

  Widget _row(String leftLabel, String leftValue, String rightLabel, String rightValue) => Row(
        children: [
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(leftLabel, style: textStyle),
                Text(leftValue, style: valueTextStyle, textDirection: ui.TextDirection.ltr),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(rightLabel, style: textStyle),
                Text(rightValue, style: valueTextStyle, textDirection: ui.TextDirection.ltr),
              ],
            ),
          ),
        ],
      );

  String _time(String? value) {
    if (value == null) return '—';
    return DateFormat("HH:mm").format(DateFormat("hh:mm a").parse(value));
  }
}

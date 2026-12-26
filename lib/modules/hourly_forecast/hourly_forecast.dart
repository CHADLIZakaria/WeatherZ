import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:weather/shared/helper/helper_units.dart';
import '../../models/forecast_model.dart';
import '../../shared/constants/colors.dart';
import 'package:weather/l10n/app_localizations.dart';
import 'dart:ui' as ui;

class HourlyForecast extends StatefulWidget {
  final List<Hour> hours;
  final bool isDay;

  const HourlyForecast({super.key, required this.hours, required this.isDay});

  @override
  State<HourlyForecast> createState() => _HourlyForecastState();
}

class _HourlyForecastState extends State<HourlyForecast> {
  // The first hour starts expanded, as in the design. Tapping a row toggles its details.
  final Set<int> _expanded = {0};

  @override
  Widget build(BuildContext context) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    final hours = widget.hours;
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(widget.isDay
                ? 'assets/images/background_day.jpeg'
                : 'assets/images/background_night.jpg'),
            fit: BoxFit.cover,
            opacity: .9,
          ),
        ),
        child: SafeArea(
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
                      DateFormat("EEEE dd MMM", HelperUnits.dayFormat())
                          .format(DateFormat("yyyy-MM-dd HH:mm").parse(hours[0].time!)),
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(12),
                  physics: const BouncingScrollPhysics(),
                  itemCount: hours.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 8),
                  itemBuilder: (context, index) => _buildHourCard(index, hours[index], appLocalizations),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHourCard(int index, Hour model, AppLocalizations appLocalizations) {
    final isOpen = _expanded.contains(index);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => setState(() {
        isOpen ? _expanded.remove(index) : _expanded.add(index);
      }),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFFEEF0F3).withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            Row(
              children: [
                SizedBox(
                  width: 52,
                  child: Text(
                    DateFormat("HH:mm").format(DateFormat("yyyy-MM-dd HH:mm").parse(model.time!)),
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                ),
                Image(
                  image: NetworkImage('https:${model.condition!.icon!}'),
                  width: 42,
                  height: 42,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        model.condition!.text!,
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                      ),
                      Text(
                        '${appLocalizations.feels_like} ${HelperUnits.getTemp(tempC: model.feelslikeC!, tempF: model.feelslikeF!)}',
                        textDirection: ui.TextDirection.ltr,
                        style: textStyle.copyWith(fontSize: 12),
                      ),
                    ],
                  ),
                ),
                Text(
                  HelperUnits.getTemp(tempC: model.tempC!, tempF: model.tempF!),
                  textDirection: ui.TextDirection.ltr,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: textColor),
                ),
                Icon(isOpen ? Icons.expand_less : Icons.expand_more, color: iconColor),
              ],
            ),
            if (isOpen) ...[
              const SizedBox(height: 10),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 3,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 1.5,
                children: _details(model, appLocalizations),
              ),
            ],
          ],
        ),
      ),
    );
  }

  List<Widget> _details(Hour model, AppLocalizations appLocalizations) {
    final items = <(String, String)>[
      (appLocalizations.wind, HelperUnits.getWind(windKmh: model.windKph!, windMh: model.windMph!)),
      (appLocalizations.wind_gust, HelperUnits.getWind(windKmh: model.gustKph!, windMh: model.gustMph!)),
      (appLocalizations.wind_direction, '${model.windDegree} ${model.windDir}'),
      (appLocalizations.humidity, '${model.humidity} %'),
      (appLocalizations.pressure, HelperUnits.getPressure(pressureMb: model.pressureMb!, pressureIn: model.pressureIn!)),
      (appLocalizations.cloud_cover, '${model.cloud} %'),
      (appLocalizations.visibility, HelperUnits.getVisibility(visibilityKm: model.visKm!, visibilityMiles: model.visMiles!)),
      (appLocalizations.uv, '${model.uv}'),
      (appLocalizations.precipitation, HelperUnits.getPrecipitation(precipitationMm: model.precipMm!, precipitationIn: model.precipIn!)),
      (appLocalizations.rain_chance, '${model.chanceOfRain} %'),
      (appLocalizations.snow, '${model.snowCm} cm'),
      (appLocalizations.snow_chance, '${model.chanceOfSnow} %'),
    ];
    return [
      for (final (label, value) in items)
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(label, style: textStyle.copyWith(fontSize: 11)),
              const SizedBox(height: 2),
              Text(value, style: valueTextStyle.copyWith(fontSize: 14), textDirection: ui.TextDirection.ltr),
            ],
          ),
        ),
    ];
  }
}

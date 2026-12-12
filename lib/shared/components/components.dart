import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:weather/layouts/cubit/cubit.dart';
import 'package:weather/shared/constants/colors.dart';
import '../../models/search_model.dart';
import 'package:weather/l10n/app_localizations.dart';

Widget defaultText({
  required String text,
  required BuildContext context,
  double? fontSize=14,
  String? fontFamily,
  FontWeight? fontWeight,
  TextDirection? textDirection}) => Text(
  text,
  textDirection: textDirection,
  style: Theme.of(context).textTheme.labelMedium?.copyWith(
    fontSize: fontSize,
    color: Colors.black,
    fontFamily: fontFamily,
    fontWeight: fontWeight,
  ),
);

Widget defaultFormField({
  required String label,
  required IconData prefixIcon,
  required TextEditingController textController,
  String? hindText,
  void Function(String)? onSubmit
}) => TextFormField(
  controller: textController,
  decoration: InputDecoration(
    border: const OutlineInputBorder(
      borderSide: BorderSide(
        color: Colors.green,
        width: 2.0,
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(
        color: iconColor,
      ),
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(
        color: textColor,
      ),
    ),
    prefixIconColor: textColor,
    labelStyle: TextStyle(
      color: textColor,
    ),
    hintText: hindText,
    hintStyle: TextStyle(
      color: Colors.grey[600],
      fontSize: 14,
    ),
    label: Text(label),
    prefixIcon: Icon(prefixIcon),
  ),
  onFieldSubmitted: onSubmit
);

Widget buildLocationComponent({required SearchModel model, required BuildContext context, isLast=false}) {
  AppLocalizations appLocalizations = AppLocalizations.of(context)!;
  return Container(
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.vertical(bottom: Radius.circular(isLast ? 5: 0)),
      color: Colors.white.withValues(alpha: 0.75),
    ),
    height: 100,
    child: Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(model.name!),
                    if(model.region!.isNotEmpty) Text(', ${model.region!}'),
                  ],
                ),
                Text(model.country!),
              ],
            ),
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    WeatherCubit.get(context).setMyLocation(newLocation: model);
                  },
                  icon: Icon(
                    WeatherCubit.get(context).myLocation.compareTo(model) == 0 ?
                    CupertinoIcons.home: CupertinoIcons.location_solid, color: Colors.black,),
                ),
                if(WeatherCubit.get(context).myLocation.compareTo(model) != 0)
                  IconButton(
                    onPressed: () {
                      WeatherCubit.get(context).toggleFavorites(myFavorite: model);
                    },
                    icon: WeatherCubit.get(context).myFavorites.contains(model) ?
                    const Icon(CupertinoIcons.heart_fill, color: Colors.red,):const Icon(CupertinoIcons.heart),
                  ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 10,),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text('${appLocalizations.latitude}: ${model.lat!}'),
            const SizedBox(width: 20,),
            Text('${appLocalizations.longitude}: ${model.lon!}'),
          ],
        ),
      ],
    ),
  );
}


Widget defaultCard({required Widget header, required Widget body}) => Column(
  children: [
    Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xffF8F8F8).withValues(alpha: 0.8),
        border: const Border(
          bottom: BorderSide(color: Color(0xffCCCCCC), width: 1),
        ),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(5)),
      ),
      child: header,
    ),
    body
  ],
);

Widget card({required Widget widget}) => Container(
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(5),
    color: Colors.white.withValues(alpha: 0.75),
  ),
  child: widget,
);
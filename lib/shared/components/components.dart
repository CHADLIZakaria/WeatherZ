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
                    Text(model.name!, style: TextStyle(fontWeight: FontWeight.bold),),
                    if(model.region!.isNotEmpty) Text(', ${model.region!}'),
                  ],
                ),
                Text('${model.country!} · ${model.lat!} ${model.lon!}'),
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
                    CupertinoIcons.home: CupertinoIcons.pin, color: Colors.black,),
                    style: IconButton.styleFrom(
                      backgroundColor: Color(0xffDCE1EA),
                      foregroundColor: Colors.white,
                      shape: CircleBorder(),
                      padding: EdgeInsets.all(12),
                    ),
                ),
                if(WeatherCubit.get(context).myLocation.compareTo(model) != 0)
                  Row(
                    children: [
                      SizedBox(width: 10,),
                      IconButton(
                        onPressed: () {
                          WeatherCubit.get(context).toggleFavorites(myFavorite: model);
                        },
                        icon: WeatherCubit.get(context).myFavorites.contains(model) ?
                        const Icon(CupertinoIcons.heart_fill, color: Colors.red,):const Icon(CupertinoIcons.heart, color: Colors.black,),
                        style: IconButton.styleFrom(
                          backgroundColor: Color(0xffDCE1EA),
                          foregroundColor: Colors.white,
                          shape: CircleBorder(),
                          padding: EdgeInsets.all(12),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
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
        color: const Color(0x00eef0f3).withValues(alpha: 0.9),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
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

Widget separator() =>  LayoutBuilder(
  builder: (context, constraints) {
    return Column(
      children: [
        const SizedBox(height: 5),
        Center(
          child: Container(
            width: constraints.maxWidth * 0.75,
            height: 1,
            color: const Color(0xffC5CAD6),
          ),
        ),
        const SizedBox(height: 5),
      ],
    );
  },
);
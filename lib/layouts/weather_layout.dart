import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/layouts/cubit/cubit.dart';
import 'package:weather/layouts/cubit/states.dart';
import 'package:weather/modules/splash/splash_screen.dart';
import 'package:weather/shared/constants/colors.dart';
import 'package:weather/l10n/app_localizations.dart';

class WeatherLayout extends StatelessWidget {
  const WeatherLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<WeatherCubit, WeatherStates>(
       listener: (BuildContext context, WeatherStates state) {  },
       builder: (BuildContext context, WeatherStates state) {
         AppLocalizations appLocalizations = AppLocalizations.of(context)!;
         var iconList = [
           {"icon": CupertinoIcons.home, "title": appLocalizations.home,},
           {"icon": CupertinoIcons.placemark, "title": appLocalizations.my_position,},
           {"icon": CupertinoIcons.search, "title": appLocalizations.search,},
           {"icon": CupertinoIcons.gear, "title": appLocalizations.settings,},
         ];
         WeatherCubit cubit = WeatherCubit.get(context);
         if (cubit.forecastModel == null) {
           if (state is WeatherRequestErrorState) {
             return Scaffold(
               body: SafeArea(
                 child: Center(
                   child: Padding(
                     padding: const EdgeInsets.all(24),
                     child: Column(
                       mainAxisSize: MainAxisSize.min,
                       children: [
                         Text(
                           appLocalizations.network_error,
                           textAlign: TextAlign.center,
                           style: TextStyle(color: textColor, fontSize: 16),
                         ),
                         const SizedBox(height: 16),
                         ElevatedButton(
                           onPressed: cubit.getHomeData,
                           child: Text(appLocalizations.retry),
                         ),
                       ],
                     ),
                   ),
                 ),
               ),
             );
           }
           return const SplashScreen();
         }
         return
           Scaffold(
             extendBody: true,
             floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
             body: Container(
               height: double.infinity,
               decoration: BoxDecoration(
                   image: DecorationImage(
                     image: AssetImage(cubit.forecastModel!.current?.isDay==1 ?
                     'assets/images/background_day.jpeg': 'assets/images/background_night.jpg'),
                     fit: BoxFit.cover,
                     opacity: 1,
                   )
               ),
               child: Container(
                 color: Colors.white.withValues(alpha: 0.6),
                 child: SafeArea(child: cubit.pages[cubit.currentPage]),
               ),
             ),
             bottomNavigationBar: SafeArea(
               child: Container(
                 height: 80,
                 margin: const EdgeInsets.all(10),
                 padding: const EdgeInsets.all(20),
                 decoration: BoxDecoration(
                   color: cubit.forecastModel!.current?.isDay==1 ?
                   Colors.white.withValues(alpha: 0.7): const Color(0xff38383D),
                   borderRadius: const BorderRadius.all(Radius.circular(20)),
                 ),
                 child: Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: iconList.asMap().entries.map<Widget>((element)  {
                     Map<String, dynamic> item = element.value;
                     return InkWell(
                       onTap: () {
                         cubit.changeBottomNavigationBar(element.key);
                       },
                       child: Column(
                         children: [
                           Icon(
                             item['icon'] as IconData,
                             color:
                             cubit.forecastModel!.current?.isDay==1 ?
                             //For day
                             element.key==cubit.currentPage ? iconColor: Colors.black54:
                             //for night
                             element.key==cubit.currentPage ? iconColor: Colors.white,

                           ),
                           Text(
                             item['title'] as String,
                             style: TextStyle(
                               fontWeight: FontWeight.w700,
                               fontSize: 10,
                               color:
                               cubit.forecastModel!.current?.isDay==1 ?
                               //For day
                               element.key==cubit.currentPage ? iconColor: Colors.black54:
                               //for night
                               element.key==cubit.currentPage ? iconColor: Colors.white,
                             ),
                           ),
                         ],
                       ),
                     );
                  }
                 ).toList(),
               ),
             ),
           ));
       },

     );
  }
}
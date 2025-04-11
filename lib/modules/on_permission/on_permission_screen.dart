import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:weather/layouts/weather_layout.dart';
import 'package:weather/shared/network/local/cache_helper.dart';
import '../../shared/constants/colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class OnPermissionScreen extends StatelessWidget {
  const OnPermissionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Expanded(
              child: Image(
                image: AssetImage('assets/images/on_permission.png'),
                fit: BoxFit.cover,
              ),
            ),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      appLocalizations.location_permission_title,
                      style: const TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20,),
                    Text(
                      appLocalizations.location_permission_description,
                      style: TextStyle(
                        color: Colors.grey[500],
                        fontWeight: FontWeight.w500,
                        fontSize: 15
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const Spacer(),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
                          side: BorderSide(color: textColor, width: 1),
                          foregroundColor: Colors.white,
                          backgroundColor: textColor,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(50)),
                          ),
                        ),
                        onPressed: () async{
                          LocationPermission permission = await Geolocator.checkPermission();
                          if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
                            // Permissions are denied or denied forever, let's request it!
                            permission = await Geolocator.requestPermission();
                            if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
                              CacheHelper.putData(key: "location", value: "48.8567,2.3508").then((value) {
                                if(value) {
                                  Navigator.pushAndRemoveUntil(
                                    context,
                                    MaterialPageRoute(
                                      builder:(context) => const WeatherLayout()),
                                      (route) => false
                                  );
                                }
                              });
                            }
                            else {
                              // Permissions are granted (either can be whileInUse, always, restricted).
                              Geolocator.getCurrentPosition().then((value) {
                                CacheHelper.putData(key: "location", value: "${value.latitude},${value.longitude}").then((value) {
                                  if(value) {
                                    Navigator.pushAndRemoveUntil(
                                      context,
                                      MaterialPageRoute(builder:(context) => const WeatherLayout()),
                                      (route) => false
                                    );
                                  }
                                });
                              });
                            }
                          }
                        },
                        child: Text(appLocalizations.accept_permission, style: const TextStyle(fontWeight: FontWeight.bold),)
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        CacheHelper.putData(key: "location", value: "48.8567,2.3508").then((value) {
                          if(value) {
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder:(context) => const WeatherLayout()
                              ),
                              (route) => false
                            );
                          }
                        });
                      },
                      child: Text(
                        appLocalizations.not_now,
                        style: TextStyle(color: Colors.grey[500], fontWeight: FontWeight.w700),
                      ),
                    ),
                    const SizedBox(height: 20,)
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

}
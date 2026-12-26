import 'package:geolocator/geolocator.dart';
import 'package:material_ui/material_ui.dart';
import 'package:weather/l10n/app_localizations.dart';
import 'package:weather/layouts/weather_layout.dart';
import 'package:weather/shared/network/local/cache_helper.dart';
import '../../shared/constants/colors.dart';

// Fallback location (Paris) used when the user declines to share their position.
const String _fallbackLocation = '48.8567,2.3508';

class OnPermissionScreen extends StatelessWidget {
  const OnPermissionScreen({super.key});

  /// Saves [location] and opens the main app, replacing this screen.
  Future<void> _continueWith(BuildContext context, String location) async {
    final saved = await CacheHelper.putData(key: 'location', value: location);
    if (saved && context.mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const WeatherLayout()),
        (route) => false,
      );
    }
  }

  Future<void> _onAccept(BuildContext context) async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (!context.mounted) return;

    if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
      await _continueWith(context, _fallbackLocation);
      return;
    }

    try {
      final position = await Geolocator.getCurrentPosition();
      if (!context.mounted) return;
      await _continueWith(context, '${position.latitude},${position.longitude}');
    } catch (_) {
      // Could not read the position (e.g. location services are off): use the fallback.
      if (context.mounted) await _continueWith(context, _fallbackLocation);
    }
  }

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
                      style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      appLocalizations.location_permission_description,
                      style: TextStyle(
                        color: Colors.grey[500],
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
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
                        onPressed: () => _onAccept(context),
                        child: Text(
                          appLocalizations.accept_permission,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () => _continueWith(context, _fallbackLocation),
                      child: Text(
                        appLocalizations.not_now,
                        style: TextStyle(color: Colors.grey[500], fontWeight: FontWeight.w700),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

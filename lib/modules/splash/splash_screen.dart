import 'package:material_ui/material_ui.dart';
import 'package:lottie/lottie.dart';

class SplashScreen extends StatelessWidget {

  const SplashScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: const Color(0xff00ADB5),
        height: double.infinity,
        child: Lottie.asset('assets/images/splash_animation.json'),
      ),
   );
  }

}
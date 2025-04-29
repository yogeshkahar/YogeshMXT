import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:mxttest/feature/login/controllers/login_controller.dart';
import 'package:mxttest/feature/onboarding/controllers/onboarding_controller.dart';
import 'package:mxttest/feature/splash/controllers/splash_controller.dart';
import 'package:mxttest/utill/firebase_options.dart';
import 'package:provider/provider.dart';
import 'di_container.dart' as di;
import 'feature/splash/screens/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await di.init();
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context) => di.sl<SplashController>()),
      ChangeNotifierProvider(create: (context) => di.sl<OnBoardingController>()),
      ChangeNotifierProvider(create: (context) => di.sl<LoginController>()),
    ],
    child: const MyApp(),
  ));
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      title: "MX Test",
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        return MediaQuery(data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling), child: child!);
      },
      home: const SplashScreen(),
    );
  }
}
class Get {
  static BuildContext? get context => navigatorKey.currentContext;

  static NavigatorState? get navigator => navigatorKey.currentState;
}
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();


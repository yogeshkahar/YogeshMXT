import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:mxttest/feature/login/controllers/login_controller.dart';
import 'package:mxttest/feature/onboarding/controllers/onboarding_controller.dart';
import 'package:mxttest/feature/splash/controllers/splash_controller.dart';


final sl = GetIt.instance;

Future<void> init() async {
  sl.registerLazySingleton(() => Dio());

  // Provider
  sl.registerFactory(() => SplashController());
  sl.registerFactory(() => OnBoardingController());
  sl.registerFactory(() => LoginController());
}

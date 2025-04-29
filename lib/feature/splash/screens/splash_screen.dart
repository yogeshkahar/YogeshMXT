import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:mxttest/feature/dashboard/screens/dashboardscreen.dart';
import 'package:mxttest/feature/onboarding/screens/onboarding_screen.dart';
import 'package:provider/provider.dart';

import '../../../main.dart';
import '../../../utill/color_resources.dart';
import '../../../utill/images.dart';
import '../controllers/splash_controller.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
  });

  @override
  SplashScreenState createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  final GlobalKey<ScaffoldMessengerState> globalKey = GlobalKey();
  SplashController splashController = Provider.of<SplashController>(Get.context!, listen: false);
  int secondValue = 3;

  @override
  void initState() {
    super.initState();
    _route();
  }

  @override
  void dispose() async {
    super.dispose();
  }

  void _route() {
    Timer(Duration(seconds: secondValue), () async {
      FirebaseAuth.instance.currentUser == null?Navigator.of(Get.context!).pushReplacement(MaterialPageRoute(builder: (_) => OnBoardingScreen())):
      Navigator.of(Get.context!).pushReplacement(MaterialPageRoute(builder: (_) => const DashboardScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      key: globalKey,
      body: SafeArea(
        child: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          color: ColorResources.white,
          child: Center(
            child: Image.asset(
              Images.splashLogo,
              width: MediaQuery.of(context).size.width / 1.5,
            ),
          ),
        ),
      ),
    );
  }
}

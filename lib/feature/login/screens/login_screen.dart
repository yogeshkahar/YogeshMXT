import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:mxttest/feature/login/screens/signup_screen.dart';
import 'package:mxttest/feature/login_otp/screens/login_otp_screen.dart';
import 'package:mxttest/utill/images.dart';
import 'package:provider/provider.dart';
import '../../../main.dart';
import '../../../utill/color_resources.dart';
import '../controllers/login_controller.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
  });

  @override
  LoginScreenState createState() => LoginScreenState();
}

class LoginScreenState extends State<LoginScreen> {
  final GlobalKey<ScaffoldMessengerState> globalKey = GlobalKey();
  LoginController loginController = Provider.of<LoginController>(Get.context!, listen: false);

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() async {
    super.dispose();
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
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                    margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                    alignment: Alignment.centerRight,
                    child: Image.asset(Images.closeBlack,width: 24,height: 24,)),
                Container(
                  alignment: Alignment.center,
                  margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                  child: Image.asset(
                    Images.splashLogo,
                    width: 180,
                    height: 100,
                  ),
                ),
                Container(
                  margin: const EdgeInsets.fromLTRB(20, 40, 20, 0),
                  alignment: Alignment.center,
                  child: const Text("Welcome Back!",
                      style: TextStyle(
                          fontWeight: FontWeight.w700, fontSize: 24,
                          color: ColorResources.black),
                      textAlign: TextAlign.center),
                ),
                Container(
                  margin: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                  alignment: Alignment.center,
                  child: const Text("Login to continue",
                      style: TextStyle(
                          fontWeight: FontWeight.w400, fontSize: 16,
                          color: ColorResources.black),
                      textAlign: TextAlign.center),
                ),
                Container(
                  margin: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                  padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                  decoration: BoxDecoration(
                    border: Border.all(
                        color: ColorResources.hintTextColor.withOpacity(0.5),
                        width: 1
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Image.asset(Images.mobileGray, width: 18, height: 18,),
                      const SizedBox(width: 10,),
                      Expanded(
                        flex: 1,
                        child: Consumer<LoginController>(
                          builder: (context, controller, child) {

                            return IntlPhoneField(
                              initialCountryCode: 'IN',
                              showDropdownIcon: true,
                              keyboardType: TextInputType.number,
                              disableLengthCheck: true,

                              dropdownIconPosition:
                              IconPosition.trailing,

                              dropdownIcon: const Icon(
                                Icons.keyboard_arrow_down,
                                size: 20,
                                color: ColorResources.color_FB9400,
                              ),

                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                hintText: "Phone Number",
                              ),

                              onChanged: (phone) {

                                controller.updatePhone(
                                  code: phone.countryCode,
                                  number: phone.number,
                                );

                              },
                            );
                          },
                        ),
                      )
                    ],
                  ),
                ),
                InkWell(
                  onTap: (){
                    context
                        .read<LoginController>()
                        .sendOtp(context);

                  },child: Container(
                    width: MediaQuery.of(context).size.width,
                    margin: const EdgeInsets.fromLTRB(20, 30, 20, 0),
                    padding: const EdgeInsets.fromLTRB(10, 15, 10, 15),
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: ColorResources.color_bg,
                          width: 1
                      ),
                      color: ColorResources.color_bg,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Text("Get OTP",
                        style: TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 18,
                            color: ColorResources.white),
                        textAlign: TextAlign.center),
                  ),
                ),
                Container(
                  alignment: Alignment.center,
                  width: MediaQuery.of(context).size.width,
                  margin: const EdgeInsets.fromLTRB(20, 50, 20, 0),
                  child: const Text("Or Continue With",
                      style: TextStyle(
                          fontWeight: FontWeight.w400, fontSize: 14,
                          color: ColorResources.black),
                      textAlign: TextAlign.center),
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  margin: const EdgeInsets.fromLTRB(20, 30, 20, 0),

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: (){
                          context
                              .read<LoginController>()
                              .signInWithGoogle(context);
                        },child: Container(
                          padding: const EdgeInsets.fromLTRB(30, 7, 30, 7),
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: ColorResources.white,
                                width: 1
                            ),
                            color: ColorResources.white,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.5), // Shadow color
                                blurRadius: 5, // Blur radius
                                spreadRadius: 2, // Spread radius
                                offset: const Offset(0, 2), // Shadow offset
                              ),
                            ],
                          ),
                          child:  Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(Images.google,width: 24,height: 24,),
                              const SizedBox(height: 7,),
                              const Text("Google",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w400, fontSize: 12,
                                      color: ColorResources.black),
                                  textAlign: TextAlign.center)
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 30,),
                      Container(
                        padding: const EdgeInsets.fromLTRB(25, 7, 25, 7),
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: ColorResources.white,
                              width: 1
                          ),
                          color: ColorResources.white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.5), // Shadow color
                              blurRadius: 5, // Blur radius
                              spreadRadius: 2, // Spread radius
                              offset: const Offset(0, 2), // Shadow offset
                            ),
                          ],
                        ),
                        child:  Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset(Images.facebook,width: 24,height: 24,),
                            const SizedBox(height: 7,),
                            const Text("Facebook",
                                style: TextStyle(
                                    fontWeight: FontWeight.w400, fontSize: 12,
                                    color: ColorResources.black),
                                textAlign: TextAlign.center)
                          ],
                        ),
                      ),

                    ],
                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  margin: const EdgeInsets.fromLTRB(20, 30, 20, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text("Don’t have an account? ",
                          style: TextStyle(
                              fontWeight: FontWeight.w400, fontSize: 12,
                              color: ColorResources.hintTextColor.withOpacity(0.5)),
                          textAlign: TextAlign.center),

                       InkWell(
                         onTap: (){
                           Navigator.push(context, MaterialPageRoute(builder: (context) => const SignupScreen()));
                         },child: const Text(
                           "SIGN UP",
                            style: TextStyle(
                                fontWeight: FontWeight.w600, fontSize: 16,
                                color: ColorResources.color_bg,
                              decoration: TextDecoration.underline,
                              decorationColor: ColorResources.color_bg,
                              decorationThickness: 1.0,

                            ),
                            textAlign: TextAlign.center),
                       )

                    ],
                  ),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}

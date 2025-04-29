import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:mxttest/utill/images.dart';
import 'package:provider/provider.dart';
import '../../../main.dart';
import '../../../utill/color_resources.dart';
import '../controllers/login_controller.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({
    super.key,
  });

  @override
  SignupScreenState createState() => SignupScreenState();
}

class SignupScreenState extends State<SignupScreen> {
  final GlobalKey<ScaffoldMessengerState> globalKey = GlobalKey();
  LoginController loginController = Provider.of<LoginController>(Get.context!, listen: false);
  bool _obscureText = true;
  bool _obscureText2 = true;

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
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                      margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                      alignment: Alignment.centerLeft,
                      child: Image.asset(
                        Images.backCricle,
                        width: 40,
                        height: 40,
                      )),
                ),
                Container(
                  margin: const EdgeInsets.fromLTRB(20, 40, 20, 0),
                  alignment: Alignment.center,
                  child: const Text("Create Account",
                      style: TextStyle(fontWeight: FontWeight.w700, fontSize: 24, color: ColorResources.black), textAlign: TextAlign.center),
                ),
                Container(
                  margin: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                  alignment: Alignment.center,
                  child: const Text("Sign Up",
                      style: TextStyle(fontWeight: FontWeight.w400, fontSize: 16, color: ColorResources.black), textAlign: TextAlign.center),
                ),
                Container(
                  margin: const EdgeInsets.fromLTRB(20, 30, 20, 0),
                  padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                  decoration: BoxDecoration(
                    border: Border.all(color: ColorResources.hintTextColor.withOpacity(0.5), width: 1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Image.asset(
                        Images.email,
                        width: 18,
                        height: 18,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        flex: 1,
                        child: TextField(
                          controller: context.read<LoginController>().emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: "Email",
                              fillColor: ColorResources.black,
                              hintStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: ColorResources.hintTextColor)),
                        ),
                      )
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                  padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                  decoration: BoxDecoration(
                    border: Border.all(color: ColorResources.hintTextColor.withOpacity(0.5), width: 1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Image.asset(
                        Images.password,
                        width: 18,
                        height: 18,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        flex: 1,
                        child: TextField(
                          controller: context.read<LoginController>().passwordController,
                          obscureText: _obscureText,
                          keyboardType: TextInputType.text,
                          decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: "Special Characters ",
                              fillColor: ColorResources.black,
                              hintStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: ColorResources.hintTextColor)),
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      InkWell(
                          onTap: () {
                            setState(() {
                              _obscureText = !_obscureText;
                            });
                          },
                          child: Image.asset(
                            _obscureText ? Images.imgEyeShow : Images.hidePassword,
                            width: 14,
                            height: 14,
                          )),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                  padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                  decoration: BoxDecoration(
                    border: Border.all(color: ColorResources.hintTextColor.withOpacity(0.5), width: 1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Image.asset(
                        Images.password,
                        width: 18,
                        height: 18,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        flex: 1,
                        child: TextField(
                          controller: context.read<LoginController>().confirmPasswordController,
                          obscureText: _obscureText2,
                          keyboardType: TextInputType.text,
                          decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: "Repeat Password",
                              fillColor: ColorResources.black,
                              hintStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: ColorResources.hintTextColor)),
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      InkWell(
                          onTap: () {
                            setState(() {
                              _obscureText2 = !_obscureText2;
                            });
                          },
                          child: Image.asset(
                            _obscureText2 ? Images.imgEyeShow : Images.hidePassword,
                            width: 14,
                            height: 14,
                          )),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                  padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                  decoration: BoxDecoration(
                    border: Border.all(color: ColorResources.hintTextColor.withOpacity(0.5), width: 1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Image.asset(
                        Images.mobileGray,
                        width: 18,
                        height: 18,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        flex: 1,
                        child: IntlPhoneField(
                          controller: context.read<LoginController>().mobileController,
                          initialCountryCode: 'IN',
                          showDropdownIcon: true,
                          keyboardType: TextInputType.number,
                          inputFormatters: <TextInputFormatter>[
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          dropdownIconPosition: IconPosition.trailing,
                          dropdownIcon: const Icon(
                            Icons.keyboard_arrow_down,
                            size: 20,
                            color: ColorResources.color_FB9400,
                          ),
                          disableLengthCheck: true,
                          flagsButtonPadding: EdgeInsets.zero,
                          flagsButtonMargin: const EdgeInsets.only(right: 8),
                          decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: "Mobile Number",
                              fillColor: ColorResources.black,
                              hintStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: ColorResources.hintTextColor)),
                          onChanged: (phone) {
                            debugPrint(phone.completeNumber);
                          },
                        ),
                      )
                    ],
                  ),
                ),
                InkWell(
                  onTap: () async {
                    final loginController = context.read<LoginController>();
                    if (loginController.validateRegister(context)) {
                      await loginController.signUp(context);
                    }
                  },
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    margin: const EdgeInsets.fromLTRB(20, 30, 20, 0),
                    padding: const EdgeInsets.fromLTRB(10, 15, 10, 15),
                    decoration: BoxDecoration(
                      border: Border.all(color: ColorResources.color_bg, width: 1),
                      color: ColorResources.color_bg,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Text("Next",
                        style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18, color: ColorResources.white), textAlign: TextAlign.center),
                  ),
                ),
                Container(
                  alignment: Alignment.center,
                  width: MediaQuery.of(context).size.width,
                  margin: const EdgeInsets.fromLTRB(20, 50, 20, 0),
                  child: const Text("Or Continue With",
                      style: TextStyle(fontWeight: FontWeight.w400, fontSize: 14, color: ColorResources.black), textAlign: TextAlign.center),
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  margin: const EdgeInsets.fromLTRB(20, 30, 20, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.fromLTRB(30, 7, 30, 7),
                          decoration: BoxDecoration(
                            border: Border.all(color: ColorResources.white, width: 1),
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
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                Images.imgAppleBlack,
                                width: 24,
                                height: 24,
                              ),
                              const SizedBox(
                                height: 7,
                              ),
                              const Text("Apple",
                                  style: TextStyle(fontWeight: FontWeight.w400, fontSize: 12, color: ColorResources.black),
                                  textAlign: TextAlign.center)
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 20,
                      ),
                      Expanded(
                        child: InkWell(onTap: (){
                          context
                              .read<LoginController>()
                              .signInWithGoogle(context);
                        },
                          child: Container(
                            padding: const EdgeInsets.fromLTRB(30, 7, 30, 7),
                            decoration: BoxDecoration(
                              border: Border.all(color: ColorResources.white, width: 1),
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
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(
                                  Images.google,
                                  width: 24,
                                  height: 24,
                                ),
                                const SizedBox(
                                  height: 7,
                                ),
                                const Text("Google",
                                    style: TextStyle(fontWeight: FontWeight.w400, fontSize: 12, color: ColorResources.black),
                                    textAlign: TextAlign.center)
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 20,
                      ),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.fromLTRB(25, 7, 25, 7),
                          decoration: BoxDecoration(
                            border: Border.all(color: ColorResources.white, width: 1),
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
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                Images.facebook,
                                width: 24,
                                height: 24,
                              ),
                              const SizedBox(
                                height: 7,
                              ),
                              const Text("Facebook",
                                  style: TextStyle(fontWeight: FontWeight.w400, fontSize: 12, color: ColorResources.black),
                                  textAlign: TextAlign.center)
                            ],
                          ),
                        ),
                      ),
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

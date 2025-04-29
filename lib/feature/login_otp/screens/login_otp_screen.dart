import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mxttest/utill/images.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:provider/provider.dart';
import '../../../utill/color_resources.dart';
import '../../login/controllers/login_controller.dart';

class LoginOtpScreen extends StatefulWidget {
  const LoginOtpScreen({
    super.key,
  });

  @override
  LoginOtpScreenState createState() => LoginOtpScreenState();
}

class LoginOtpScreenState extends State<LoginOtpScreen> {
  final GlobalKey<ScaffoldMessengerState> globalKey = GlobalKey();

  final otpController =
  TextEditingController();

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
                  child: const Text("OTP Verification",
                      style: TextStyle(fontWeight: FontWeight.w700, fontSize: 24, color: ColorResources.black), textAlign: TextAlign.center),
                ),
                Container(
                  margin: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                  alignment: Alignment.center,
                  child: const Text("Enter the verification code we just sent on your email address.",
                      style: TextStyle(fontWeight: FontWeight.w400, fontSize: 16, color: ColorResources.black), textAlign: TextAlign.center),
                ),
                Container(
                  margin: const EdgeInsets.fromLTRB(20, 30, 20, 0),
                  child: PinCodeTextField(
                    length: 4,
                    controller: otpController,
                    appContext: context,
                    obscureText: false,
                    showCursor: true,
                    keyboardType: TextInputType.number,
                    inputFormatters: <TextInputFormatter>[
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                    animationType: AnimationType.fade,
                    pinTheme: PinTheme(
                      shape: PinCodeFieldShape.box,
                      fieldHeight: 63,
                      fieldWidth: 55,
                      borderWidth: 1,
                      borderRadius: BorderRadius.circular(10),
                      selectedColor: ColorResources.white,
                      selectedFillColor: Colors.white,
                      inactiveColor: ColorResources.white,
                      activeColor: ColorResources.colorMap[400],
                      inactiveFillColor: ColorResources.hintTextColor,
                    ),
                    animationDuration: const Duration(milliseconds: 300),
                    backgroundColor: Colors.transparent,
                    enableActiveFill: true,
                    onChanged: (value) {
                      // _otpController!.text = value;
                    },
                    beforeTextPaste: (text) {
                      return true;
                    },
                    enablePinAutofill: true,
                    useExternalAutoFillGroup: true,
                  ),
                ),
                InkWell(
                  onTap: (){
                    context
                        .read<LoginController>()
                        .verifyOtp(
                      context,
                      otpController.text,
                    );
                  },child: Container(
                    width: MediaQuery.of(context).size.width,
                    margin: const EdgeInsets.fromLTRB(20, 30, 20, 0),
                    padding: const EdgeInsets.fromLTRB(10, 15, 10, 15),
                    decoration: BoxDecoration(
                      border: Border.all(color: ColorResources.color_bg, width: 1),
                      color: ColorResources.color_bg,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Text("verify",
                        style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18, color: ColorResources.white), textAlign: TextAlign.center),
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

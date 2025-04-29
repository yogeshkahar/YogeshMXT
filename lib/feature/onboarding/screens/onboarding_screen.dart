import 'package:flutter/material.dart';
import 'package:mxttest/feature/login/screens/login_screen.dart';
import 'package:mxttest/feature/onboarding/controllers/onboarding_controller.dart';
import 'package:mxttest/utill/color_resources.dart';
import 'package:mxttest/utill/images.dart';
import 'package:provider/provider.dart';

import '../../common/custom_button_widget.dart';

class OnBoardingScreen extends StatelessWidget {
  final Color indicatorColor;
  final Color selectedIndicatorColor;

  OnBoardingScreen({super.key, this.indicatorColor = Colors.grey, this.selectedIndicatorColor = Colors.black});

  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    Provider.of<OnBoardingController>(context, listen: false).getOnBoardingList();

    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Consumer<OnBoardingController>(builder: (context, onBoardingList, child) {
        return Consumer<OnBoardingController>(
          builder: (context, onBoardingList, child) => ListView(
            children: [
              SizedBox(
                  height: height,
                  child: PageView.builder(
                      itemCount: onBoardingList.onBoardingList.length,
                      controller: _pageController,
                      itemBuilder: (context, index) {
                        return Container(
                          color: ColorResources.color_bg,
                          child: Column(
                            children: [
                              Expanded(
                                  flex: 65,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Image.asset(
                                        onBoardingList.onBoardingList[index].imageUrl,
                                        height: 300,
                                      ),
                                    ],
                                  )),
                              const SizedBox(
                                height: 60,
                              ),
                              Expanded(
                                  flex: 35,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: ColorResources.white,
                                      border: Border.all(
                                        color: ColorResources.white,
                                      ),
                                      borderRadius: const BorderRadius.only(topLeft: Radius.circular(30),topRight: Radius.circular(30)),
                                    ),
                                    child: Column(
                                      children: [
                                        Container(
                                          margin: const EdgeInsets.fromLTRB(20, 30, 20, 0),
                                          child: Text(onBoardingList.onBoardingList[index].title,
                                              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 20, color: ColorResources.color_FFAF00),
                                              textAlign: TextAlign.center),
                                        ),
                                        Container(
                                          margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                                          child: Text(onBoardingList.onBoardingList[index].description,
                                              textAlign: TextAlign.center,
                                              style: const TextStyle(color: ColorResources.color_8B8B8B, fontSize: 12, fontWeight: FontWeight.w500)),
                                        ),
                                        Container(
                                            margin: const EdgeInsets.fromLTRB(20, 30, 20, 10),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.end,
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              children: [
                                                Expanded(
                                                  flex: 1,
                                                  child: InkWell(
                                                    onTap: () {
                                                      Navigator.pushAndRemoveUntil(
                                                          context, MaterialPageRoute(builder: (_) => const LoginScreen()), (route) => false);
                                                    },
                                                    child: Container(
                                                      alignment: Alignment.center,
                                                      child: const Text("Skip >>",
                                                          style: TextStyle(
                                                              fontWeight: FontWeight.w700, fontSize: 20, color: ColorResources.color_FFAF00),
                                                          textAlign: TextAlign.center),
                                                    ),
                                                  ),
                                                ),
                                                InkWell(
                                                    onTap: () {
                                                      if (onBoardingList.selectedIndex == onBoardingList.onBoardingList.length - 1) {
                                                        Navigator.pushAndRemoveUntil(
                                                            context, MaterialPageRoute(builder: (_) => const LoginScreen()), (route) => false);
                                                      } else {
                                                        _pageController.nextPage(duration: const Duration(milliseconds: 500), curve: Curves.easeIn);
                                                      }
                                                    },
                                                    child: Image.asset(
                                                      Images.nextBtn,
                                                      width: 80,
                                                      height: 80,
                                                    ))
                                              ],
                                            )),
                                      ],
                                    ),
                                  )),
                            ],
                          ),
                        );
                      },
                      onPageChanged: (index) {
                        if (index != onBoardingList.onBoardingList.length) {
                          onBoardingList.changeSelectIndex(index);
                        } else {
                          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const LoginScreen()), (route) => false);
                        }
                      })),
            ],
          ),
        );
      }),
    );
  }
}

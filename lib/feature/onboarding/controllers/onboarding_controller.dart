import 'package:flutter/material.dart';
import 'package:mxttest/feature/onboarding/domain/models/onboarding_model.dart';
import 'package:mxttest/utill/images.dart';

class OnBoardingController with ChangeNotifier {
  OnBoardingController();

  List<OnboardingModel> _onBoardingList = [];

  List<OnboardingModel> get onBoardingList => _onBoardingList;

  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  changeSelectIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  void getOnBoardingList() {
    _onBoardingList = [];
    OnboardingModel model1 = OnboardingModel(Images.onBoard1, "ONLINE PAYMENT", "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Pharetra quam elementum massa, viverra. Ut turpis consectetur.");
    OnboardingModel model2 = OnboardingModel(Images.onBoard2, "ONLINE SHOPPING", "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Pharetra quam elementum massa, viverra. Ut turpis consectetur.");
    OnboardingModel model3 = OnboardingModel(Images.onBoard3, "HOME DELIVER SERVICE", "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Pharetra quam elementum massa, viverra. Ut turpis consectetur.");
    _onBoardingList.add(model1);
    _onBoardingList.add(model2);
    _onBoardingList.add(model3);
  }
}

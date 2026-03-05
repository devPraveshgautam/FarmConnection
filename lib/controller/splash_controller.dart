import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:get_x/get.dart';

class SplashController extends GetxController{
 PageController pageController = PageController();
 final box = GetStorage();
 
  var currentPage = 0.obs;
  void onPageChanged(int index) {
    currentPage.value = index;
  }
  void onSkip() {
    box.write("onboardingScreen", true);
    Get.offAllNamed("/home");
  }
  void onNext() {
    if(currentPage.value < 2) {
      pageController.nextPage(duration: Duration(milliseconds: 500), curve: Curves.ease);
    } else {
      onSkip();
    }
  }
  @override void onClose() { pageController.dispose(); super.onClose(); }
  
}

import 'package:farmer_chat/controller/splash_controller.dart';
import 'package:farmer_chat/view/widget/splash_ui.dart';
import 'package:flutter/material.dart';
import 'package:get_x/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
class GuidePage extends StatelessWidget {
  const GuidePage({super.key});
  
  @override
  Widget build(BuildContext context) {
    var controller = Get.find<SplashController>();
    return Scaffold(
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: const EdgeInsets.only(top: 25.0, right: 16),
              child: TextButton(onPressed: () {
                controller.onSkip();
              }, child: const Text("Skip", style: TextStyle(color: Colors.black),)),
            ),
          ),
          Expanded(
            child: PageView(
              controller: controller.pageController,
              onPageChanged: (index) {
                controller.onPageChanged(index);
              },
              children: [
                SplashUi(imgurl: 'assets/img1.jpg', title: "Empowering Farmers", description: "Connect directly with customers, showcase your products, and sell at fair prices — without any middleman."),
                SplashUi(imgurl: 'assets/img2.jpg', title: "Buy Fresh. Buy Direct.", description: "Discover trusted farmers, chat instantly, and purchase fresh products directly from the source."),
                SplashUi(imgurl: 'assets/img3.jpg', title: "Direct Connection. Better Value.", description: "Our platform bridges farmers and buyers through real-time communication — ensuring transparency, trust, and better profits for everyone."),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SmoothPageIndicator(
                  count: 3,
                  effect: ExpandingDotsEffect(
                    activeDotColor: Colors.black,
                    dotColor: Colors.grey,
                    dotHeight: 8,
                    dotWidth: 10,
                    spacing: 8,
                  ),
                  controller: controller.pageController,
                ),
                // SizedBox(width: 20),
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: IconButton(onPressed: () {
                    controller.onNext();
                  }, icon: Icon(
                    Icons.arrow_forward,
                    color: Colors.black,
                    size: 25,

                    ), 
                    ),
                )
              ],
            ),
          ),
        ],
      ),
      
    );
  }
}
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:qrpay/fynix/constants.dart';


import '../../routes/routes.dart';
import '../../widgets/buttons/primary_button.dart';

class FynxOnboardingPage extends StatefulWidget {
  const FynxOnboardingPage({super.key});

  @override
  State<FynxOnboardingPage> createState() => _FynxOnboardingPageState();
}

class _FynxOnboardingPageState extends State<FynxOnboardingPage> {
  int currentIndex = 0;
  PageController? _controller;

  @override
  void initState() {
    _controller = PageController(initialPage: 0);
    super.initState();
  }

  @override
  void dispose() {
    _controller!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldColor,
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: contents.length,
              onPageChanged: (int index) {
                setState(() {
                  currentIndex = index;
                });
              },
              itemBuilder: (_, i) {
                return RPadding(
                  padding:
                      REdgeInsets.symmetric(horizontal: 24.w, vertical: 40.h),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: Image.asset(
                          contents[i].image,
                          width: double.infinity,
                          fit: BoxFit.fill,
                        ),
                      ),
                      SizedBox(height: 18.h),
                      Text(contents[i].title, style: heading2),
                      SizedBox(height: 14.h),
                      Text(contents[i].discription,
                          textAlign: TextAlign.center, style: descriptionStyle),
                      SizedBox(
                        height: 113.h,
                      ),
                      Row(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                              contents.length,
                              (index) => buildDot(index, context),
                            ),
                          ),
                          const Expanded(child: SizedBox()),
                          SizedBox(
                            width: 135.w,
                            child: PrimaryButton(
                              title: currentIndex == contents.length - 1
                                  ? "Get Started"
                                  : "Continue",
                              onPressed: () {
                                if (currentIndex == contents.length - 1) {
                                  Get.toNamed(Routes.fynxSgn);
                                }
                                _controller!.nextPage(
                                  duration: const Duration(milliseconds: 100),
                                  curve: Curves.bounceIn,
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Container buildDot(int index, BuildContext context) {
    return Container(
      height: 10,
      width: currentIndex == index ? 32 : 10,
      margin: const EdgeInsets.only(right: 5),
      decoration: BoxDecoration(
        color: currentIndex == index ? secondaryColor : neutralColor,
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }

  List<OnbordingContent> contents = [
    OnbordingContent(
        title: 'Safe and easy',
        image: 'assets/images/onboarding_1.png',
        discription: "The safest and easiest way to save and save money"
    ),
    OnbordingContent(
        title: 'Integrated process',
        image: 'assets/images/onboarding_2.png',
        discription: "Say goodbye to slow and inconvenient processes"
    ),
    OnbordingContent(
        title: 'With just one app',
        image: 'assets/images/onboarding_3.png',
        discription: "All your needs are integrated with just one application"
    ),
  ];

}
class OnbordingContent {
  final String image;
  final String title;
  final String discription;

  OnbordingContent({required this.image,required this.title,required this.discription});
}

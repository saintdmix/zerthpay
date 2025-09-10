import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:qrpay/Tsaro/constants.dart';

import '../../routes/routes.dart';
import '../../widgets/buttons/primary_button.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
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
                                  Get.toNamed(Routes.tsaroSgn);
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
        title: 'Aminci da sauki',
        image: 'assets/images/onboarding_1.png',
        discription: "Hanya mafi aminci kuma mafi sauƙi don adanawa da adana kuɗi"
    ),
    OnbordingContent(
        title: 'Haɗin tsari',
        image: 'assets/images/onboarding_2.png',
        discription: "Yi bankwana da tafiyar hawainiya da rashin dacewa"
    ),
    OnbordingContent(
        title: 'Tare da app guda ɗaya kawai',
        image: 'assets/images/onboarding_3.png',
        discription: "An haɗa duk buƙatun ku don ta'aziyya da samun dama"
    ),
  ];

}
class OnbordingContent {
  final String image;
  final String title;
  final String discription;

  OnbordingContent({required this.image,required this.title,required this.discription});
}

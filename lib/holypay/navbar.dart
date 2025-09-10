import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/controller/navbar/navbar_controller.dart';
import 'package:qrpay/custom_assets/assets.gen.dart';
import 'package:qrpay/holypay/controller/hpnavbar_controller.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:qrpay/views/others/custom_image_widget.dart';
import 'package:qrpay/widgets/logo/basic_logo_widget.dart';

import '../../language/english.dart';
import '../../utils/custom_color.dart';
import '../../utils/dimensions.dart';
import '../../widgets/bottom_navbar/bottom_navber.dart';
import '../../widgets/drawer/drawer_widget.dart';
import '../../widgets/text_labels/title_heading4_widget.dart';

class HPBottomNavBarScreen extends StatelessWidget {
  final hpBottomNavBarController = Get.put(HPNavbarController(), permanent: false);
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey();

  HPBottomNavBarScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
          () => Scaffold(
        bottomNavigationBar:
        buildHPBottomNavigationMenu(context,  hpBottomNavBarController),
        floatingActionButton: FloatingActionButton(
          onPressed: () { 
            Get.toNamed(Routes.qRCodeScreen);
          },
          backgroundColor: const Color(0xffFFAE58),
          shape: const CircleBorder(),
          child: Container(
            height: 56,
            width: 56,
            padding: const EdgeInsets.all(15),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xffFFAE58)
            ),
            child: Image.asset('assets/hpcon/navIcon3.png', width: 24, height: 24,),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        body: hpBottomNavBarController.selectedIndex.value == 1 ?
        SingleChildScrollView(
          child: SizedBox(
            height: 790,
            child: hpBottomNavBarController
                  .page[hpBottomNavBarController.selectedIndex.value],
          ),
        ) :
       hpBottomNavBarController
            .page[hpBottomNavBarController.selectedIndex.value],
      ),
    );
  }

  buildHPBottomNavigationMenu(BuildContext context, HPNavbarController hpBottomNavBarController) {
    return BottomAppBar(
      color: Colors.white,
     child: SizedBox(
       height: 107,
       child: Row(
         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
         children: [
           InkWell(
             onTap: (){
               hpBottomNavBarController.selectedPage(0);
               },
             child: Image.asset('assets/hpcon/navIcon4.png', width: 24, height: 24,
               color: hpBottomNavBarController.selectedIndex.value == 0 ? CustomColor.primaryLightColor : const Color(0xffBDBDBD),),
           ),
           InkWell(
             onTap: (){
      hpBottomNavBarController.selectedPage(1);
             },
             child: Image.asset('assets/hpcon/navIcon.png', width: 24, height: 24,
               color: hpBottomNavBarController.selectedIndex.value == 1 ? CustomColor.primaryLightColor: const Color(0xffBDBDBD),),
           ),
           InkWell(
             onTap: (){
               hpBottomNavBarController.selectedPage(2);
             },
             child: Image.asset('assets/hpcon/navIcon2.png',width: 24, height: 24,
               color: hpBottomNavBarController.selectedIndex.value == 2? CustomColor.primaryLightColor : const Color(0xffBDBDBD),),
           ),
           InkWell(
             onTap: (){
               hpBottomNavBarController.selectedPage(3);
             },
             child: Image.asset('assets/hpcon/navIcon5.png', width: 24, height: 24,
               color: hpBottomNavBarController.selectedIndex.value == 3 ? CustomColor.primaryLightColor : const Color(0xffBDBDBD),),
           ),
         ],
       )
     )
     // shape: AutomaticNotchedShape(),

    );
  }


}

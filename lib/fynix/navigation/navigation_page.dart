// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:qrpay/fynix/constants.dart';
import 'package:qrpay/fynix/navigation/Fynx_nav_controller.dart';

import '../../routes/routes.dart';

class FynxNavigationPage extends StatelessWidget {
  FynxNavigationPage({super.key});

  final controller = Get.put(FynxNavController(), permanent: false);
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Obx (() => Scaffold(
          body: Center(
            child: controller.selectedIndex.value == 2 ?
      SingleChildScrollView(
      child: SizedBox(
      height: 790,
      child: controller.widgetOptions.elementAt(controller.selectedIndex.value),)) : controller.widgetOptions.elementAt(controller.selectedIndex.value),
          ),
          bottomNavigationBar: BottomNavigationBar(
              items: <BottomNavigationBarItem>[
                BottomNavigationBarItem(
                  icon: Icon(
                    Icons.dashboard,
                    color:controller.selectedIndex.value == 0 ? primaryColor : navigationIconColor,
                  ),
                  label: 'Dashboard',
                ),
                BottomNavigationBarItem(
                  icon: Icon(
                    Icons.wallet,
                    color: controller.selectedIndex.value == 1 ? primaryColor : navigationIconColor,
                  ),
                  label: 'Wallet',
                ),
                BottomNavigationBarItem(
                  icon: Icon(
                    Icons.credit_card_outlined,
                    color: controller.selectedIndex.value == 2 ? primaryColor : navigationIconColor,
                  ),
                  label: 'History',
                ),
                BottomNavigationBarItem(
                  icon: Icon(
                    Icons.person_outline_outlined,
                    color: controller.selectedIndex.value == 3 ? primaryColor : navigationIconColor,
                  ),
                  label: 'Profile',
                ),
              ],
              type: BottomNavigationBarType.fixed,
              currentIndex: controller.selectedIndex.value,
              selectedItemColor: primaryColor,
              iconSize: 24,
              // selectedIconTheme: IconThemeData(
              //   color: primaryColor
              // ),
              // unselectedIconTheme: IconThemeData(
              //   color: navigationIconColor
              // ),
              showSelectedLabels: false,
              showUnselectedLabels: false,
              unselectedLabelStyle: const TextStyle(
                  fontWeight: FontWeight.normal, color: Colors.black),
              selectedLabelStyle:
                  const TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
              onTap: controller.onItemTapped,
              elevation: 5),

          floatingActionButton: FloatingActionButton(
            backgroundColor: primaryColor,
            child: SvgPicture.asset('assets/images/scan_icon.svg'),
            onPressed: () {
              Get.toNamed(Routes.qRCodeScreen);
            },
          ),
        )
    );
  }
}

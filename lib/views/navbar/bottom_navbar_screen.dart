import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/controller/navbar/navbar_controller.dart';
import 'package:qrpay/custom_assets/assets.gen.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:qrpay/views/others/custom_image_widget.dart';
import 'package:qrpay/widgets/logo/basic_logo_widget.dart';

import '../../language/english.dart';
import '../../utils/custom_color.dart';
import '../../utils/dimensions.dart';
import '../../widgets/bottom_navbar/bottom_navber.dart';
import '../../widgets/drawer/drawer_widget.dart';
import '../../widgets/text_labels/title_heading4_widget.dart';

class BottomNavBarScreen extends StatefulWidget {
  const BottomNavBarScreen({super.key});

  @override
  State<BottomNavBarScreen> createState() => _BottomNavBarScreenState();
}

class _BottomNavBarScreenState extends State<BottomNavBarScreen> {
  final bottomNavBarController = Get.put(NavbarController(), permanent: false);
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey();
  DateTime? lastBackPressed;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return await _handleBackPress(context);
      },
      child: Obx(
        () {
          if (bottomNavBarController.selectedIndex.value == 0) {
            return Scaffold(
              drawer: CustomDrawer(),
              key: scaffoldKey,
              appBar: appBarWidget(context),
              extendBody: true,
              backgroundColor: CustomColor.primaryLightColor,
              bottomNavigationBar:
                  buildBottomNavigationMenu(context, bottomNavBarController),
              floatingActionButtonLocation:
                  FloatingActionButtonLocation.centerDocked,
              body: bottomNavBarController
                  .page[bottomNavBarController.selectedIndex.value],
            );
          } else {
            return Scaffold(
              drawer: CustomDrawer(),
              key: scaffoldKey,
              extendBody: true,
              backgroundColor: CustomColor.primaryLightColor,
              bottomNavigationBar:
                  buildBottomNavigationMenu(context, bottomNavBarController),
              floatingActionButtonLocation:
                  FloatingActionButtonLocation.centerDocked,
              body: bottomNavBarController
                  .page[bottomNavBarController.selectedIndex.value],
            );
          }
        },
      ),
    );
  }

  Future<bool> _handleBackPress(BuildContext context) async {
    // If not on home screen (index 0), navigate to home screen first
    if (bottomNavBarController.selectedIndex.value != 0) {
      bottomNavBarController.selectedPage(0);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tap again to exit app'),
          duration: Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return false; // Don't exit the app
    }
    
    // If on home screen, check for double tap to exit
    final now = DateTime.now();
    if (lastBackPressed == null || now.difference(lastBackPressed!) > const Duration(seconds: 2)) {
      lastBackPressed = now;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tap again to exit app'),
          duration: Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return false; // Don't exit the app
    }
    
    // Double tap detected, show exit dialog
    return await _showExitDialog(context);
  }

  Future<bool> _showExitDialog(BuildContext context) async {
    return await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Exit App'),
        content: const Text('Are you sure you want to exit the app?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Exit'),
          ),
        ],
      ),
    ) ?? false;
  }

  appBarWidget(BuildContext context) {
    bool isTablet() {
      return MediaQuery.of(context).size.shortestSide >= 600;
    }

    return AppBar(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      elevation: bottomNavBarController.selectedIndex.value == 0 ? 0 : 0,
      centerTitle: true,
      leading: GestureDetector(
        onTap: () {
          scaffoldKey.currentState!.openDrawer();
        },
        child: Padding(
          padding: EdgeInsets.only(
            left: isTablet()
                ? Dimensions.marginSizeHorizontal * 0.2
                : Dimensions.marginSizeHorizontal,
            right: isTablet() ? 0 : Dimensions.marginSizeHorizontal * 0.2,
          ),
          child: CustomImageWidget(
            path: Assets.icon.drawerMenu,
            height: Dimensions.heightSize * 2,
            width: Dimensions.widthSize * 2.8,
            color: Get.isDarkMode
                ? CustomColor.whiteColor
                : CustomColor.blackColor,
          ),
        ),
      ),
      title: BasicLogoWidget(isDashBoard: true),
      actions: [
        Padding(
          padding:
              EdgeInsets.only(right: Dimensions.marginSizeHorizontal * 0.6),
          child: GestureDetector(
            onTap: () {
              Get.toNamed(Routes.profileScreen);
            },
            child: CustomImageWidget(
              path: Assets.icon.profile,
              height: Dimensions.heightSize * 2,
              width: Dimensions.widthSize * 2.8,
              color: Get.isDarkMode
                  ? CustomColor.whiteColor
                  : CustomColor.blackColor,
            ),
          ),
        )
      ],
    );
  }
}

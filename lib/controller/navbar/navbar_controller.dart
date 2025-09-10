import 'package:qrpay/views/navbar/dashboard_screen.dart';
import 'package:qrpay/views/navbar/notification_screen.dart';
import 'package:get/get.dart';
import 'package:qrpay/views/referalScreen/referalScreen.dart';

class NavbarController extends GetxController {
  final RxInt selectedIndex = 0.obs;
  final List page = [DashboardScreen(), NotificationScreen(), const Referalscreen()];

  void selectedPage(int index) {
    selectedIndex.value = index;
  }
}

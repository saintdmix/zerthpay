import 'package:qrpay/holypay/holypay_dashboard.dart';
import 'package:get/get.dart';
import 'package:qrpay/paycom/drawer_screen.dart';
import '../../views/drawer/transaction_logs_screen.dart';
import 'package:qrpay/views/navbar/notification_screen.dart';


class HPNavbarController extends GetxController {
  final RxInt selectedIndex = 0.obs;
  final List page = [HolypayDashboard(),TransactionLogScreen(),NotificationScreen(),DrawerScreen(),];

  void selectedPage(int index) {
    selectedIndex.value = index;
    update();
  }
}

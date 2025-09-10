
import 'package:get/get.dart';
import 'package:qrpay/paystreet/drawer_screen.dart';
import 'package:qrpay/paystreet/paystreet_dashboard.dart';
import '../../views/drawer/transaction_logs_screen.dart';
import 'package:qrpay/views/categories/send_money/qr_code_screen.dart';

import '../../widgets/drawer/drawer_widget.dart';

class PSNavbarController extends GetxController {
  final RxInt selectedIndex = 0.obs;
  final List page = [PaystreetDashboard(),const QRCodeScreen(), TransactionLogScreen(),DrawerScreen(),];

  void selectedPage(int index) {
    selectedIndex.value = index;
  }
}

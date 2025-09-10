
import 'package:get/get.dart';
import 'package:qrpay/paycom/drawer_screen.dart';
import 'package:qrpay/paycom/paycom_dashboard.dart';
import '../../views/drawer/transaction_logs_screen.dart';
import 'package:qrpay/views/categories/send_money/qr_code_screen.dart';

import '../../widgets/drawer/drawer_widget.dart';

class PCNavbarController extends GetxController {
  final RxInt selectedIndex = 0.obs;
  final List page = [PaycomDashboard(),const QRCodeScreen(), TransactionLogScreen(),DrawerScreen(),];

  void selectedPage(int index) {
    selectedIndex.value = index;
    update();
  }
}

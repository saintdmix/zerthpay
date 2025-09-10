import 'package:get/get.dart';

class PayComDashboardController extends GetxController{
  bool obscure = true;
  List data = [];


  void setObscure(){
    obscure = !obscure;
    update();
  }

}
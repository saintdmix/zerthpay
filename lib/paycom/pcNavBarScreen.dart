import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/paycom/controller/pcnavbar_controller.dart';


class PCBottomNavBarScreen extends StatelessWidget {
  final pcBottomNavBarController = Get.put(PCNavbarController(), permanent: false);
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey();

  PCBottomNavBarScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
          () => Scaffold(
        bottomNavigationBar:
        buildPCBottomNavigationMenu(context,  pcBottomNavBarController),
        body: pcBottomNavBarController.selectedIndex.value == 2 ?
        SingleChildScrollView(
          child: SizedBox(
              height: 790,
              child: pcBottomNavBarController
                .page[pcBottomNavBarController.selectedIndex.value]
        )) :  pcBottomNavBarController
            .page[pcBottomNavBarController.selectedIndex.value],
      ),
    );
  }

  buildPCBottomNavigationMenu(BuildContext context, PCNavbarController hpBottomNavBarController) {
    return BottomAppBar(
color: Colors.white,
        child: Container(
          height: 91,
          color: Colors.white,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            buildBottomNavigationBarItem('assets/pcicon/home (2) 1.png','Home', 0),
            buildBottomNavigationBarItem('assets/pcicon/Group 2.png','Scan', 1),
            buildBottomNavigationBarItem('assets/hpcon/navIcon.png','History', 2),
            buildBottomNavigationBarItem('assets/pcicon/Vector2.png','More', 3),
          ]
          ),
        ));
  }

  buildBottomNavigationBarItem(String icon, String label, int index) {
    return
          pcBottomNavBarController.selectedIndex.value == index ?
          InkWell(
            onTap: (){
              pcBottomNavBarController.selectedPage(index);

            },
            child: Container(
                width: 92,
                height: 36,
                //padding: EdgeInsets.all(6),
                decoration: BoxDecoration(
                    color: const Color(0xff3629B7),
                    borderRadius: BorderRadius.circular(20)
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Image.asset(icon, width: 20, height: 20, color: Colors.white,),
                    Text(label,
                      style: const TextStyle(
                          fontFamily: 'DM Sans',
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Colors.white),)

                  ],
                )),
          ):
          InkWell(
          onTap: (){

            pcBottomNavBarController.selectedPage(index);
          },
          child: Image.asset(icon, width: 24, height: 24, color: const Color(0xff898989),),
        );
  }





}

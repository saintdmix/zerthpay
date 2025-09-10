import 'package:badges/badges.dart' as badges;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:qrpay/fynix/constants.dart';
import 'package:qrpay/fynix/list_tile_card.dart';
import 'package:qrpay/backend/services/api_endpoint.dart';
import 'package:qrpay/controller/others/log_out_controller.dart';
import 'package:qrpay/controller/profile/update_profile_controller.dart';
import 'package:qrpay/custom_assets/assets.gen.dart';
import 'package:qrpay/language/english.dart';

import '../../merchantlib/backend/utils/custom_loading_api.dart';

import '../../utils/custom_color.dart';
import '../../utils/dimensions.dart';
import '../../utils/drawer_utils.dart';
import '../../utils/size.dart';
import '../../widgets/buttons/primary_button.dart';
import '../../widgets/text_labels/title_heading2_widget.dart';
import '../../widgets/text_labels/title_heading4_widget.dart';

class FynxProfilePage extends StatelessWidget {
  FynxProfilePage({super.key});

  final controller = Get.put(UpdateProfileController());
  final logOutController = Get.put(LogOutController());

  @override
  Widget build(BuildContext context) {
    var data = controller.profileModel.data;

    final image =
        '${ApiEndpoint.mainDomain}/${data?.imagePath}/${data?.user.image}';
    final defaultImage =
        '${ApiEndpoint.mainDomain}/${data?.imagePath}/${data?.defaultImage}';

    return Scaffold(
      backgroundColor: scaffoldColor,
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: scaffoldColor,
        title: Text(
          'Profile',
          style: mediumTextStyle,
        ),
      ),
      body: Center(
        child: RPadding(
          padding: REdgeInsets.all(24.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                badges.Badge(
                  badgeContent: SvgPicture.asset('assets/svg/pencil_icon.svg'),
                  showBadge: true,
                  position: badges.BadgePosition.bottomEnd(),
                  badgeStyle: badges.BadgeStyle(
                      badgeColor: secondaryFocusColor,
                      padding: REdgeInsets.all(8)),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(Dimensions.radius),
                    child: FadeInImage(
                     // height: double.infinity,
                   //   width: double.infinity,
                      fit: BoxFit.cover,
                      image: NetworkImage(
                          data?.user.image.isNotEmpty ? image : defaultImage),
                      placeholder: AssetImage(
                        Assets.clipart.user.path,
                      ),
                      imageErrorBuilder: (context, error, stackTrace) {
                        return Image.asset(
                          Assets.clipart.user.path,
                          //height: double.infinity,
                        //  width: double.infinity,
                          fit: BoxFit.cover,
                        );
                      },
                    ),),
                ),
                SizedBox(
                  height: 32.h,
                ),
                Text(
                  '${data?.user.username ?? ''}',
                  style: largeTextStyle,
                ),
                SizedBox(
                  height: 8.h,
                ),
                Text(
                  '${data?.user.email ?? ''}',
                  style: xSmallTextStyle,
                ),
                SizedBox(
                  height: 24.h,
                ),
                SizedBox(
                  height: 24.h,
                ),

                ...DrawerUtils.items.map((item) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10.0),
                    child: ListTileCard(
                      iconPath: item['icon'],
                      title: item['title'],
                      onTap: () => Get.toNamed(
                        '${item['route']}',
                      ),
                    ),
                  );
                }),

                SizedBox(
                  height: 10.h,
                ),

                ListTileCard(
                  iconPath: 'assets/images/logout_icon.svg',
                  title: Strings.signOut,
                  onTap: () {
                    _logOutDialogueWidget(context);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
   _logOutDialogueWidget(
       BuildContext context,
       ) {
     showDialog(
       context: context,
       builder: (context) {
         return AlertDialog(
           backgroundColor: Colors.transparent,
           alignment: Alignment.center,
           insetPadding: EdgeInsets.all(Dimensions.paddingSize * 0.3),
           contentPadding: EdgeInsets.zero,
           clipBehavior: Clip.antiAliasWithSaveLayer,
           shape:
           RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
           content: Builder(
             builder: (context) {
               var width = MediaQuery.of(context).size.width;
               return Container(
                 width: width * 0.84,
                 margin: EdgeInsets.all(Dimensions.paddingSize * 0.5),
                 padding: EdgeInsets.all(Dimensions.paddingSize * 0.9),
                 decoration: BoxDecoration(
                   color: Get.isDarkMode
                       ? primaryColor
                       : CustomColor.whiteColor,
                   borderRadius: BorderRadius.circular(Dimensions.radius * 1.4),
                 ),
                 child: Column(
                   mainAxisSize: MainAxisSize.min,
                   crossAxisAlignment: crossCenter,
                   children: [
                     SizedBox(height: Dimensions.heightSize * 2),
                     TitleHeading2Widget(text: Strings.signOut.tr),
                     verticalSpace(Dimensions.heightSize * 1),
                     TitleHeading4Widget(text: Strings.logMessage.tr),
                     verticalSpace(Dimensions.heightSize * 1),
                     Row(
                       children: [
                         Expanded(
                           child: SizedBox(
                             width: MediaQuery.of(context).size.width * .25,
                             child: PrimaryButton(
                               title: Strings.cancel.tr,
                               onPressed: () {
                                 Get.back();
                               },
                               borderColor: CustomColor.blackColor,
                               buttonColor: CustomColor.blackColor,
                             ),
                           ),
                         ),
                         horizontalSpace(Dimensions.widthSize),
                         Expanded(
                           child: SizedBox(
                             width: MediaQuery.of(context).size.width * .25,
                             child: Obx(
                                   () => logOutController.isLoading
                                   ? const CustomLoadingAPI()
                                   : PrimaryButton(
                                 title: Strings.signOut.tr,
                                 onPressed: () {
                                   logOutController.logOutProcess();
                                 },
                                 borderColor:
                                 primaryColor,
                               ),
                             ),
                           ),
                         ),
                       ],
                     ),
                   ],
                 ),
               );
             },
           ),
         );
       },
     );
   }
}



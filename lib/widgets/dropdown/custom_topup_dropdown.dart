// // ignore_for_file: unrelated_type_equality_checks

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:google_fonts/google_fonts.dart';

// import '../../backend/model/categories/topup/ngn_topup_model.dart';
// import '../../utils/custom_color.dart';
// import '../../utils/custom_style.dart';
// import '../../utils/dimensions.dart';

// class CustomTopupDropDown extends StatelessWidget {
//   final RxString selectMethod;
//   final List<BillType> itemsList;
//   final void Function(BillType?)? onChanged;

//   const CustomTopupDropDown({
//     required this.itemsList,
//     super.key,
//     required this.selectMethod,
//     this.onChanged,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Obx(
//       () => Container(
//         height: Dimensions.inputBoxHeight * 0.72,
//         decoration: BoxDecoration(
//           border: Border.all(
//             color: CustomColor.primaryLightColor,
//             width: 2,
//           ),
//           borderRadius: BorderRadius.circular(Dimensions.radius * 0.5),
//         ),
//         child: DropdownButtonHideUnderline(
//           child: Padding(
//             padding: const EdgeInsets.only(left: 5, right: 20),
//             child: DropdownButton<BillType>(
//               hint: Padding(
//                 padding: EdgeInsets.only(left: Dimensions.paddingSize * 0.7),
//                 child: Text(
//                   selectMethod.value,
//                   style: GoogleFonts.inter(
//                       fontSize: Dimensions.headingTextSize4,
//                       fontWeight: FontWeight.w600,
//                       color: CustomColor.primaryLightColor),
//                 ),
//               ),
//               icon: const Padding(
//                 padding: EdgeInsets.only(right: 4),
//                 child: Icon(
//                   Icons.arrow_drop_down,
//                   color: CustomColor.primaryTextColor,
//                 ),
//               ),
//               isExpanded: true,
//               underline: Container(),
//               borderRadius: BorderRadius.circular(Dimensions.radius),
//               items: itemsList.map<DropdownMenuItem<BillType>>((value) {
//                 return DropdownMenuItem<BillType>(
//                   value: value,
//                   child: Text(
//                     value.name!,
//                     style: CustomStyle.lightHeading3TextStyle,
//                   ),
//                 );
//               }).toList(),
//               onChanged: onChanged,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }








// ignore_for_file: unrelated_type_equality_checks

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../utils/custom_color.dart';
import '../../utils/custom_style.dart';
import '../../utils/dimensions.dart';

class CustomTopupDropDown extends StatelessWidget {
  // final RxString selectMethod;
  // final List<BillType> itemsList;
  // final void Function(BillType?)? onChanged;
  final RxList<String> itemsList;
  final RxString selectMethod;
  final Function(String?)? onChanged;
  const CustomTopupDropDown({
    required this.itemsList,
    super.key,
    required this.selectMethod,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
          () => Container(
        height: Dimensions.inputBoxHeight * 0.72,
        decoration: BoxDecoration(
          border: Border.all(
            color: CustomColor.primaryLightColor,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(Dimensions.radius * 0.5),
        ),

 child: DropdownButtonHideUnderline(
          child: DropdownButton2<String>(
            isExpanded: true,
            hint: Text(
              'Select Operator',
              style: CustomStyle.darkHeading4TextStyle.copyWith(
                color: Get.isDarkMode 
                  ? CustomColor.primaryDarkTextColor.withOpacity(0.4) 
                  : CustomColor.primaryTextColor.withOpacity(0.4),
            ),),
            items: itemsList.map((String item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(
                  item.toUpperCase(), // or use the mapped value if needed
                  style: CustomStyle.darkHeading4TextStyle.copyWith(
                    color:Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }).toList(),
            value: selectMethod.value.isEmpty ? null : selectMethod.value,
            onChanged: (String? value) {
              selectMethod.value = value ?? '';
              if (onChanged != null) {
                onChanged!(value);
              }
            },
            buttonStyleData: const ButtonStyleData(
              padding: EdgeInsets.symmetric(horizontal: 16),
            // dropdownStyleData: DropdownStyleData(
            //   maxHeight: 200,
            //   decoration: BoxDecoration(
            //     borderRadius: BorderRadius.circular(Dimensions.radius),
            //     color: Get.isDarkMode 
            //       ? CustomColor.primaryDarkScaffoldBackgroundColor 
            //       : CustomColor.whiteColor,
            //   ),
            // ),
            // menuItemStyleData: const MenuItemStyleData(
            //   height: 40,
            // ),
          ),
        ),
      
    
          )));


        // child: DropdownButtonHideUnderline(
        //   child: Padding(
        //     padding: const EdgeInsets.only(left: 5, right: 20),
        //     child: DropdownButton<BillType>(
        //       hint: Padding(
        //         padding: EdgeInsets.only(left: Dimensions.paddingSize * 0.7),
        //         child: Text(
        //           selectMethod.value,
        //           style: GoogleFonts.inter(
        //               fontSize: Dimensions.headingTextSize4,
        //               fontWeight: FontWeight.w600,
        //               color: CustomColor.primaryLightColor),
        //         ),
        //       ),
        //       icon: const Padding(
        //         padding: EdgeInsets.only(right: 4),
        //         child: Icon(
        //           Icons.arrow_drop_down,
        //           color: CustomColor.primaryTextColor,
        //         ),
        //       ),
        //       isExpanded: true,
        //       underline: Container(),
        //       borderRadius: BorderRadius.circular(Dimensions.radius),
        //       items: itemsList.map<DropdownMenuItem<BillType>>((value) {
        //         return DropdownMenuItem<BillType>(
        //           value: value,
        //           child: Text(
        //             value!.name!,
        //             style: CustomStyle.lightHeading3TextStyle,
        //           ),
        //         );
        //       }).toList(),
        //       onChanged: onChanged,
        //     ),
        //   ),
        // ),
  //     ),
  //   );
  }
}


// ignore_for_file: prefer_const_constructors

import 'package:flutter/services.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:qrpay/agentlib/utils/basic_screen_imports.dart';
import 'package:qrpay/backend/utils/custom_snackbar.dart';
import 'package:qrpay/controller/referral/referral_controller.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:share_plus/share_plus.dart';

class Referalscreen extends StatefulWidget {
  const Referalscreen({super.key});

  @override
  State<Referalscreen> createState() => _ReferalscreenState();
}

class _ReferalscreenState extends State<Referalscreen> {
  void setStatusBarColor() {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        systemNavigationBarColor:
            CustomColor.whiteColor, //CustomColor.primaryDarkColor,
        statusBarColor: CustomColor.primaryDarkColor,
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );
  }

  void resetStatusBarColor() {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.transparent, //AppColor.white,
        statusBarColor: Colors.transparent,
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    setStatusBarColor();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    resetStatusBarColor();
    super.dispose();
  }

  bool _obscureText = true;

  final service = Get.find<ReferralController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColor.whiteColor,
      body: SafeArea(
        child: Obx(() {
          return RefreshIndicator.adaptive(
            color: CustomColor.whiteColor,
            backgroundColor: CustomColor.primaryDarkColor,
            onRefresh: () async {
              await service.fetchAllData();
            },
            child: SingleChildScrollView(
              physics: ClampingScrollPhysics(),
              scrollDirection: Axis.vertical,
              child: Column(children: [
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 15.h),
                  decoration: BoxDecoration(
                    color: CustomColor.primaryDarkColor,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(40.r),
                      bottomRight: Radius.circular(40.r),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: 10.h),
                        child: Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                Get.toNamed(Routes.bottomNavBarScreen);
                                // Get.toNamed(Routes.bottomNavBarScreen);
                              },
                              child: Container(
                                padding: EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color: CustomColor.whiteColor,
                                        width: 2),
                                    shape: BoxShape.circle),
                                child: Center(
                                  child: Padding(
                                    padding: EdgeInsets.only(left: 2.5.w),
                                    child: Icon(
                                      Icons.arrow_back_ios,
                                      color: CustomColor.whiteColor,
                                      size: 12,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 15.w),
                            TitleHeading4Widget(
                              text: "Referral",
                              textAlign: TextAlign.center,
                              fontWeight: FontWeight.w500,
                              fontSize: Dimensions.headingTextSize1 * 0.8,
                              color: CustomColor.whiteColor,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20.h),
                      Row(
                        children: [
                          _obscureText == false
                              ? Text(
                                  service.referrerDetails.value?.data.balance
                                          .toStringAsFixed(2) ??
                                      '0.00',
                                  style: CustomStyle.darkHeading3TextStyle)
                              : Text("xxxxxxx",
                                  style: CustomStyle.darkHeading3TextStyle),
                          const SizedBox(width: 5),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _obscureText = !_obscureText;
                              });
                            },
                            child: Icon(
                              _obscureText
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: CustomColor.whiteColor,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 5.h),
                      Row(
                        mainAxisAlignment: mainSpaceBet,
                        children: [
                          Text(
                            "Total Rewards",
                            style: CustomStyle.darkHeading4TextStyle,
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 8.w, vertical: 3.h),
                            decoration: BoxDecoration(
                                color: CustomColor.whiteColor,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                    color: CustomColor.yellowColor, width: 2)),
                            child: GestureDetector(
                              onTap: () {
                                showModalBottomSheet(
                                  context: context,
                                  backgroundColor: Colors.transparent,
                                  isScrollControlled: true,
                                  builder: (BuildContext context) {
                                    return Container(
                                      padding: EdgeInsets.all(20.w),
                                      decoration: BoxDecoration(
                                        color: CustomColor.whiteColor,
                                        borderRadius: BorderRadius.vertical(
                                          top: Radius.circular(20.r),
                                        ),
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Container(
                                            width: 40.w,
                                            height: 4.h,
                                            margin:
                                                EdgeInsets.only(bottom: 20.h),
                                            decoration: BoxDecoration(
                                              color: Colors.grey.shade300,
                                              borderRadius:
                                                  BorderRadius.circular(10.r),
                                            ),
                                          ),
                                          Icon(
                                            Icons.email_outlined,
                                            size: 50.sp,
                                            color: CustomColor.primaryDarkColor,
                                          ),
                                          SizedBox(height: 20.h),
                                          Text(
                                            "Referral Rewards",
                                            style: CustomStyle
                                                .darkHeading3TextStyle
                                                .copyWith(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          SizedBox(height: 15.h),
                                          Text(
                                            "When your points reach the required threshold, you will be notified by email and your referral balance will be credited to your wallet.",
                                            textAlign: TextAlign.center,
                                            style: CustomStyle
                                                .lightHeading4TextStyle
                                                .copyWith(
                                              color: Colors.grey.shade700,
                                              height: 1.5,
                                            ),
                                          ),
                                          SizedBox(height: 30.h),
                                          GestureDetector(
                                            onTap: () => Navigator.pop(context),
                                            child: Container(
                                              width: double.infinity,
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 15.h),
                                              decoration: BoxDecoration(
                                                color: CustomColor
                                                    .primaryDarkColor,
                                                borderRadius:
                                                    BorderRadius.circular(10.r),
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "Got it",
                                                  style: CustomStyle
                                                      .darkHeading4TextStyle
                                                      .copyWith(
                                                    color:
                                                        CustomColor.whiteColor,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(height: 20.h),
                                        ],
                                      ),
                                    );
                                  },
                                );
                              },
                              child: const Center(
                                child: Text("Claim Now"),
                              ),
                            ),
                          )
                        ],
                      ),
                      SizedBox(height: 20.h),
                      ReferalContainer(
                        text: 'Your Referral Link',
                        value: service.referrerDetails.value?.data.link ?? '',
                      ),
                      SizedBox(height: 10.h),
                      ReferalContainer(
                        text: 'Your Referral Code',
                        value: service.referrerDetails.value?.data.code ?? '',
                      ),
                      SizedBox(height: 20),
                      Text(
                        "Copy/Share your unique link or code to refer your friends to Zerth Pay. Earn a lifetime bonus every time they use the app",
                        style: CustomStyle.darkHeading5TextStyle,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 15.h, left: 16.w, right: 16.h),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Referral Bonus History",
                              style: CustomStyle.lightHeading3TextStyle),
                          Builder(builder: (context) {
                            if (service.referralTrxHistory.isEmpty) {
                              return SizedBox.shrink();
                            }
                            return GestureDetector(
                              onTap: () {
                                Get.toNamed(Routes.referalHistory);
                              },
                              child: Text("See More",
                                  style: CustomStyle.lightHeading4TextStyle),
                            );
                          }),
                        ],
                      ),
                      SizedBox(height: 20.h),
                      Obx(() => service.referralTrxHistory.isEmpty
                          ? Container(
                              padding: EdgeInsets.symmetric(vertical: 20.h),
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.history,
                                      size: 48,
                                      color: CustomColor.primaryLightColor
                                          .withOpacity(0.5),
                                    ),
                                    SizedBox(height: 10.h),
                                    Text(
                                      "No Referral History",
                                      style: CustomStyle.lightHeading4TextStyle
                                          .copyWith(
                                        color: CustomColor.primaryLightColor
                                            .withOpacity(0.7),
                                      ),
                                    ),
                                    SizedBox(height: 5.h),
                                    Text(
                                      "Share your referral code to start earning rewards",
                                      textAlign: TextAlign.center,
                                      style: CustomStyle.lightHeading5TextStyle
                                          .copyWith(
                                        color: CustomColor.primaryLightColor
                                            .withOpacity(0.5),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          : ListView.separated(
                              shrinkWrap: true,
                              scrollDirection: Axis.vertical,
                              physics: NeverScrollableScrollPhysics(),
                              separatorBuilder:
                                  (BuildContext context, int index) =>
                                      SizedBox(height: 10.h),
                              itemCount: service.referralTrxHistory.length > 5
                                  ? 5
                                  : service.referralTrxHistory.length,
                              itemBuilder: (BuildContext context, int index) {
                                final history =
                                    service.referralTrxHistory[index];
                                return HistoryContainer(
                                  text: history?.title ?? "Unknown",
                                  subText: history?.subtitle ?? "",
                                  amount: history?.amount.toString() ?? "0.00",
                                );
                              },
                            )),
                    ],
                  ),
                ),
              ]),
            ),
          );
        }),
      ),
    );
  }
}

class HistoryContainer extends StatelessWidget {
  const HistoryContainer({
    super.key,
    required this.text,
    required this.subText,
    required this.amount,
  });
  final String text;
  final String subText;
  final String amount;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: CircleAvatar(
          radius: 24.r,
          backgroundColor: CustomColor.primaryLightColor.withOpacity(0.1),
          child: Icon(
            Icons.card_giftcard_rounded,
            color: CustomColor.primaryDarkColor,
          ),
        ),
        title: Text(text, style: CustomStyle.lightHeading4TextStyle),
        subtitle: Text(subText, style: CustomStyle.lightHeading5TextStyle),
        trailing: Text(
          '+$amount NGN',
          style: CustomStyle.lightHeading4TextStyle.copyWith(
            color: Colors.green,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class ReferalContainer extends StatelessWidget {
  const ReferalContainer({
    super.key,
    required this.text,
    required this.value,
    this.isLink = false,
  });
  final String text;
  final String value;
  final bool isLink;

  @override
  Widget build(BuildContext context) {
    return DottedBorder(
      color: CustomColor.primaryDarkColor.withOpacity(0.3),
      strokeWidth: 1.5,
      dashPattern: const [8, 4],
      radius: Radius.circular(12.r),
      borderType: BorderType.RRect,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: CustomColor.primaryLightColor.withOpacity(0.05),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          children: [
            Icon(
              isLink ? Icons.link : Icons.qr_code_2,
              color: CustomColor.primaryDarkColor,
              size: 20.sp,
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    text,
                    style: CustomStyle.lightHeading5TextStyle.copyWith(
                      color: CustomColor.primaryLightColor.withOpacity(0.7),
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    value,
                    style: CustomStyle.lightHeading4TextStyle.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            SizedBox(width: 8.w),
            IconButton(
              onPressed: () {
                Clipboard.setData(ClipboardData(text: value))
                    .then((_) => CustomSnackBar.success('Copied to clipboard'));
              },
              icon: Icon(Icons.copy, size: 20.sp, color: Colors.grey.shade600),
            ),
            IconButton(
              onPressed: () => Share.share(value),
              icon: Icon(Icons.share, size: 20.sp, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }
}

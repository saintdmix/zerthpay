import 'package:get/get.dart';
import 'package:qrpay/Tsaro/auth/login/login_page.dart';
import 'package:qrpay/Tsaro/auth/register/register_page.dart';
import 'package:qrpay/Tsaro/dashboard_page.dart';
import 'package:qrpay/Tsaro/navigation/navigation_page.dart';
import 'package:qrpay/Tsaro/onboard/onbording_page.dart';
import 'package:qrpay/Tsaro/splash/splash_page.dart';
import 'package:qrpay/fynix/auth/login/login_page.dart';
import 'package:qrpay/fynix/auth/register/register_page.dart';
import 'package:qrpay/fynix/dashboard_page.dart';
import 'package:qrpay/fynix/navigation/navigation_page.dart';
import 'package:qrpay/fynix/onboard/onbording_page.dart';
import 'package:qrpay/fynix/splash/splash_page.dart';
import 'package:qrpay/holypay/holypay_dashboard.dart';
import 'package:qrpay/holypay/navbar.dart';
import 'package:qrpay/merchantlib/backend/services/api_endpoint.dart';
import 'package:qrpay/ngn_bank_transfer/account_transfer_screen.dart';
import 'package:qrpay/paycom/paycom_dashboard.dart';
import 'package:qrpay/paycom/pcNavBarScreen.dart';
import 'package:qrpay/paystreet/paystreet_dashboard.dart';
import 'package:qrpay/paystreet/psNavBarScreen.dart';
import 'package:qrpay/routes/getmiddleware.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:qrpay/views/advKYC/multiKycstep.dart';
import 'package:qrpay/views/auth/kyc_from/wait_for_approval_screen.dart';
import 'package:qrpay/views/auth/login/otp_verification_screen.dart';
import 'package:qrpay/views/auth/registration/email_otp_screen.dart';
import 'package:qrpay/views/auth/registration/registration_screen.dart';
import 'package:qrpay/views/categories/add_money/add_money_preview_screen.dart';
import 'package:qrpay/views/categories/add_money/deposit/selectDepositType.dart';
import 'package:qrpay/views/categories/add_money/safehave_web_payment.dart';
import 'package:qrpay/views/categories/bill_pay/bill_pay_screen.dart';
import 'package:qrpay/views/categories/cryptoCustody/conversion/cryptoConversion.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/views/assetscreen.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/views/deposit/depositcrypto.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/views/cryptohomescreen.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/views/recieve/recieve_crypto.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/views/send/Sendcryptoscreen.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/views/send/sendcrypto.dart';
import 'package:qrpay/views/categories/mobile_topup/mobile_topup_screen.dart';
import 'package:qrpay/views/categories/pdf/pdf_viewer.dart';
import 'package:qrpay/views/categories/remittance/remitance_preview_screen.dart';
import 'package:qrpay/views/categories/send_money/qr_code_screen.dart';
import 'package:qrpay/views/categories/send_money/send_money_preview_screen.dart';
import 'package:qrpay/views/categories/send_money/send_money_screen.dart';
import 'package:qrpay/views/categories/virtual_card/auto_yc_verfy.dart';
import 'package:qrpay/views/categories/virtual_card/bank_account_screen.dart';
import 'package:qrpay/views/categories/virtual_card/flutter_wave_virtual_card/add_fund_screen.dart';
import 'package:qrpay/views/categories/virtual_card/flutter_wave_virtual_card/card_details_screen.dart';
import 'package:qrpay/views/categories/virtual_card/flutter_wave_virtual_card/fund_preview_screen.dart';
import 'package:qrpay/views/categories/virtual_card/pay_scribe_virtual_card/pay_scribe_add_fund_screen.dart';
import 'package:qrpay/views/categories/virtual_card/pay_scribe_virtual_card/pay_scribe_card_details_screen.dart';
import 'package:qrpay/views/categories/virtual_card/va_otp_screen.dart';
import 'package:qrpay/views/categories/virtual_card/yc_otp_screen.dart';
import 'package:qrpay/views/categories/withdraw/withdraw_preview_screen.dart';
import 'package:qrpay/views/categories/withdraw/withdraw_safehaven_screen.dart';
import 'package:qrpay/views/drawer/bill_payment_log_screen.dart';
import 'package:qrpay/views/drawer/change_password_screen.dart';
import 'package:qrpay/views/drawer/mobile_log_screen.dart';
import 'package:qrpay/views/drawer/pn/change_pn_screen.dart';
import 'package:qrpay/views/drawer/pn/reset_pn_screen.dart';
import 'package:qrpay/views/drawer/pn/verfy_emal.dart';
import 'package:qrpay/views/drawer/pn/verfy_otp.dart';
import 'package:qrpay/views/drawer/saved_recipient_screen.dart';
import 'package:qrpay/views/drawer/setting_screen.dart';
import 'package:qrpay/views/drawer/transaction_logs_screen.dart';
import 'package:qrpay/views/navbar/bottom_navbar_screen.dart';
import 'package:qrpay/views/navbar/dashboard_screen.dart';
import 'package:qrpay/views/navbar/notification_screen.dart';
import 'package:qrpay/views/onboard/onboard_screen.dart';
import 'package:qrpay/views/profile/2fa/enable_2fa_screen.dart';
import 'package:qrpay/views/profile/2fa/two_fa_otp_screen.dart';
import 'package:qrpay/views/profile/my_wallet_screen.dart';
import 'package:qrpay/views/profile/profile_screen.dart';
// import 'package:qrpay/views/profile/update_kyc_screen.dart'; // OLD KYC SCREEN - REPLACED
import 'package:qrpay/views/profile/update_profile_screen.dart';
import 'package:qrpay/views/referalScreen/referalScreen.dart';
import 'package:qrpay/views/referalScreen/referallHistory.dart';

import '../bindings/initial_binding.dart';
import '../bindings/splash_screen_binding.dart';
import '../language/english.dart';
import '../views/advKYC/id_verification_final.dart';
import '../views/advKYC/passive_liveness_screen.dart';
import '../views/auth/kyc_from/kyc_from_screen.dart';
import '../views/auth/login/email_verification_screen.dart';
import '../views/auth/login/reset_password_screen.dart';
import '../views/auth/login/signin_screen.dart';
import '../views/categories/add_money/add_money_manual_payment_screen.dart';
import '../views/categories/add_money/coingate_payment_screen.dart';
import '../views/categories/add_money/flutterwave_web_payment_screen.dart';
import '../views/categories/add_money/pagadito_web_payment_screen.dart';
import '../views/categories/add_money/pay_stack_payment_screen.dart';
import '../views/categories/add_money/paypal_web_payment_screen.dart';
import '../views/categories/add_money/perfect_money_payment_screen.dart';
import '../views/categories/add_money/razor_pay_web_screen.dart';
import '../views/categories/add_money/ssl_web_payment_screen.dart';
import '../views/categories/add_money/stripe_web_payment_screen.dart';
import '../views/categories/add_money/tatum/tatum_payment_screen.dart';
import '../views/categories/agent_moneyout/agent_money_screen.dart';
import '../views/categories/agent_moneyout/agent_moneyout_preview_screen.dart';
import '../views/categories/agent_moneyout/qr_code_screen.dart';
import '../views/categories/bill_pay/billpay_preview_screen.dart';
import '../views/categories/exchange_money/exchange_money_preview_screen.dart';
import '../views/categories/exchange_money/exchange_money_screen.dart';
import '../views/categories/make_payment/make_payment_qr_code_screen.dart';
import '../views/categories/make_payment/make_payment_screen.dart';
import '../views/categories/mobile_topup/mobile_preview_screen.dart';
import '../views/categories/payments_screen/payment_log/payment_log_screen.dart';
import '../views/categories/payments_screen/payments_edit/payments_edit_screen.dart';
import '../views/categories/payments_screen/payments_screen.dart';
import '../views/categories/received_money/money_received_screen.dart';
import '../views/categories/remittance/add_recipient_screen.dart';
import '../views/categories/remittance/edit_recipient_screen.dart';
import '../views/categories/remittance/remitance_screen.dart';
import '../views/categories/request_money/request_money_log.dart';
import '../views/categories/request_money/request_money_preview_screen.dart';
import '../views/categories/request_money/request_money_qr_code_screen.dart';
import '../views/categories/request_money/request_money_screen.dart';
import '../views/categories/virtual_card/flutter_wave_virtual_card/transaction_history_screen.dart';
import '../views/categories/virtual_card/strowallet_card/adfund_strowallet_screen.dart';
import '../views/categories/virtual_card/strowallet_card/strowallet_details_screen.dart';
import '../views/categories/virtual_card/strowallet_card/strowallet_new_card_screen.dart';
import '../views/categories/virtual_card/strowallet_card/strowallet_transacton.dart';
import '../views/categories/virtual_card/sudo_virtual_card/sudo_add_fund_screen.dart';
import '../views/categories/virtual_card/sudo_virtual_card/sudo_card_details_screen.dart';
import '../views/categories/virtual_card/virtual_card_screen.dart';
import '../views/categories/withdraw/withdraw_flutterwave_screen.dart';
import '../views/categories/withdraw/withdraw_manual_payment_screen.dart';
import '../views/categories/withdraw/withdraw_screen.dart';
import '../views/drawer/giftcard_log_screen.dart';
import '../views/drawer/web_view.dart';
import '../views/gift_card/all_gift_card_screen.dart';
import '../views/gift_card/create_gift_card_screen.dart';
import '../views/gift_card/gift_card_screen.dart';
import '../views/navbar/wallets_screen.dart';
import '../views/splash_screen/splash_screen.dart';

import '../controller/referral/referral_controller.dart';
import '../views/referalScreen/referalScreen.dart';

class RoutePageList {
  static var list = [
    //!auth
    GetPage(
      name: Routes.splashScreen,
      page: () => SplashScreen(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: Routes.onboardScreen,
      page: () => OnboardScreen(),
    ),

    GetPage(
      name: Routes.signInScreen,
      page: () => const SignInScreen(),
    ),
    GetPage(
      name: Routes.resetOtpScreen,
      page: () => ResetOtpScreen(),
    ),
    GetPage(
      name: Routes.resetPasswordScreen,
      page: () => ResetPasswordScreen(),
    ),
    GetPage(
      name: Routes.registrationScreen,
      page: () => RegistrationScreen(),
    ),
    GetPage(
      name: Routes.emailOtpScreen,
      page: () => EmailOtpScreen(),
    ),

    GetPage(
      name: Routes.kycFromScreen,
      page: () => KycFromScreen(),
    ),
    GetPage(
      name: Routes.waitForApprovalScreen,
      page: () => const WaitForApprovalScreen(),
    ),

    //!categories
    GetPage(
      name: Routes.bottomNavBarScreen,
      page: () => BottomNavBarScreen(),
      binding: InitialScreenBindings(),
    ),
    GetPage(
      name: Routes.dashboardScreen,
      page: () => DashboardScreen(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: Routes.notificationScreen,
      page: () => NotificationScreen(),
    ),
    GetPage(
      name: Routes.withdrawSafehavenScreen,
      page: () => WithdrawSafeHavenScreen(),
    ),
    GetPage(
      name: Routes.withdrawSafeHavenScreen,
      page: () => WithdrawSafeHavenScreen(),
    ),
    GetPage(
      name: Routes.qRCodeScreen,
      page: () => const QRCodeScreen(),
    ),
    GetPage(
      name: Routes.moneyTransferScreen,
      page: () => MoneyTransferScreen(),
    ),
    GetPage(
      name: Routes.sendMoneyPreviewScreen,
      page: () => SendMoneyPreviewScreen(),
    ),
    GetPage(
      name: Routes.moneyReceiveScreen,
      page: () => MoneyReceiveScreen(),
    ),

    GetPage(
      name: Routes.convertCrypto,
      page: () => const CryptoConversionScreen(),
    ),

    GetPage(
      name: Routes.remittanceScreen,
      page: () => RemittanceScreen(),
    ),
    GetPage(
      name: Routes.remittancePreviewScreen,
      page: () => RemittancePreviewScreen(),
    ),
    GetPage(
      name: Routes.addRecipientScreen,
      page: () => AddRecipientScreen(),
    ),
    GetPage(
      name: Routes.editRecipientScreen,
      page: () => EditRecipientScreen(),
    ),
    //todo_virtual card
    GetPage(
      name: Routes.virtualCardScreen,
      page: () => const VirtualCardScreen(),
    ),
    GetPage(
      name: Routes.cardDetailsScreen,
      page: () => CardDetailsScreen(),
    ),
    GetPage(
      name: Routes.addFundScreen,
      page: () => AddFundScreen(appBarTitle: Strings.addFund),
    ),
    GetPage(
      name: Routes.buyCardScreen,
      page: () => AddFundScreen(appBarTitle: Strings.createCard),
    ),
    GetPage(
      name: Routes.sudoCreateCardScreen,
      page: () => SudoAddFundScreen(appBarTitle: Strings.createCard),
    ),
    GetPage(
      name: Routes.sudoAddFuncCardScreen,
      page: () => SudoAddFundScreen(appBarTitle: Strings.addFund),
    ),

    // Bank Account

    GetPage(
      name: Routes.bankAccount,
      page: () => const BankAccountScreen(),
    ),

// account Transfer
    GetPage(
      name: Routes.bankAccount,
      page: () => const  AccountTransferScreen(),
    ),

    GetPage(
      name: Routes.referAndEarnScreen,
      page: () => const Referalscreen(),
      binding: BindingsBuilder(() {
        Get.put(ReferralController());
      }),
    ),

    // TODO: Review
    GetPage(
      name: Routes.payScribeCreateCardScreen,
      page: () => const PayScribeAddFundScreen(appBarTitle: Strings.createCard),
    ),
    GetPage(
      name: Routes.payScribeAddFuncCardScreen,
      page: () => const PayScribeAddFundScreen(appBarTitle: Strings.addFund),
    ),
    GetPage(
      name: Routes.addFundPreviewScreen,
      page: () => const AddFundPreviewScreen(),
    ),
    GetPage(
      name: Routes.transactionHistoryScreen,
      page: () => TransactionHistoryScreen(),
    ),

    //deposti,withdraw,mobile,billpay
    GetPage(
      name: Routes.addMoneyScreen,
      page: () => const DepositTypeSelectionScreen(),
    ),
    GetPage(
      name: Routes.depositPreviewScreen,
      page: () => DepositPreviewScreen(),
    ),
    GetPage(
      name: Routes.withdrawScreen,
      page: () => WithdrawScreen(),
    ),
    GetPage(
      name: Routes.withdrawPreviewScreen,
      page: () => WithdrawPreviewScreen(),
    ),
    GetPage(
      name: Routes.mobileToUpScreen,
      page: () => const MobileTopUpScreen(),
    ),
    GetPage(
      name: Routes.mobilePreviewScreen,
      page: () => const MobilePreviewScreen(),
    ),
    GetPage(
      name: Routes.billPayScreen,
      page: () => const BillPayScreen(),
    ),
    GetPage(
      name: Routes.billPayPreviewScreen,
      page: () => const BillPayPreviewScreen(),
    ),
    GetPage(
      name: Routes.makePaymentQRCodeScreen,
      page: () => const MakePaymentQRCodeScreen(),
    ),
    GetPage(
      name: Routes.makePaymentScreen,
      page: () => MakePaymentScreen(),
    ),
    GetPage(
      name: Routes.makePaymentPreviewScreen,
      page: () => SendMoneyPreviewScreen(),
    ),

    //!drawer screens
    GetPage(
      name: Routes.saveRecipientScreen,
      page: () => SaveRecipientScreen(),
    ),

    GetPage(
      name: Routes.transactionLogScreen,
      page: () => TransactionLogScreen(),
    ),
    GetPage(
        name: Routes.giftCardLogScreen, page: () => const GiftCardLogScreen()),
    GetPage(
      name: Routes.billPaymentLogScreen,
      page: () => BillPaymentLogScreen(),
    ),
    GetPage(
      name: Routes.mobileLogScreen,
      page: () => MobileLogScreen(),
    ),
    GetPage(
      name: Routes.settingScreen,
      page: () => SettingScreen(),
    ),
    GetPage(
      name: Routes.changePasswordScreen,
      page: () => ChangePasswordScreen(),
    ),
    GetPage(
      name: Routes.changePinScreen,
      page: () => ChangePinScreen(),
    ),

    GetPage(
      name: Routes.verEmalPinScreen,
      page: () => VerifyEmailPinScreen(),
    ),

    GetPage(
      name: Routes.verOtpPinScreen,
      page: () => VerifyOTPPinScreen(),
    ),

    GetPage(
      name: Routes.resetPinScreen,
      page: () => ResetPinScreen(),
    ),

    //!profile screen
    GetPage(
      name: Routes.profileScreen,
      page: () => ProfileScreen(),
    ),
    GetPage(
      name: Routes.referalScreen,
      page: () => const Referalscreen(),
    ),
    GetPage(
      name: Routes.referalHistory,
      page: () => const ReferallHistory(),
    ),
    GetPage(
      name: Routes.myWalletScreen,
      page: () => const MyWalletScreen(),
    ),
    GetPage(
      name: Routes.updateProfileScreen,
      page: () => UpdateProfileScreen(),
    ),
    GetPage(
      name: Routes.updateKycScreen,
      page: () => const UpdateKycScreenn(),
    ),
    GetPage(
      name: Routes.enable2FaScreen,
      page: () => Enable2FaScreen(),
    ),
    GetPage(
      name: Routes.otp2FaScreen,
      page: () => Otp2FaScreen(),
    ),
    GetPage(
      name: Routes.paypalWebPaymentScreen,
      page: () => PaypalWebPaymentScreen(),
    ),
    GetPage(
      name: Routes.flutterWaveWebPaymentScreen,
      page: () => FlutterWaveWebPaymentScreen(),
    ),
    GetPage(
      name: Routes.perfectMoneyWebPaymentScreen,
      page: () => PerfectMoneyWebPaymentScreen(),
    ),
    GetPage(
      name: Routes.sendMoneyManualPaymentScreen,
      page: () => AddMoneyManualPaymentScreen(),
    ),
    GetPage(
      name: Routes.withdrawManualPaymentScreen,
      page: () => WithdrawManualPaymentScreen(),
    ),
    GetPage(
      name: Routes.withdrawFlutterwaveScreen,
      page: () => WithdrawFlutterWaveScreen(),
    ),

    GetPage(
      name: Routes.emailVerificationScreen,
      page: () => EmailVerificationScreen(),
    ),
    GetPage(
      name: Routes.sudoCardDetailsScreen,
      page: () => SudoCardDetailsScreen(),
    ),

    GetPage(
      name: Routes.payScribeCardDetailsScreen,
      page: () => PayScribeCardDetailsScreen(),
    ),

    GetPage(
      name: Routes.razorPayScreen,
      page: () => RazorPayWebPaymentScreen(),
    ),

    GetPage(
      name: Routes.pagaditoWebPaymentScreen,
      page: () => PagaditoWebPaymentScreen(),
    ),
    //agent

    GetPage(
      name: Routes.agentMoneyOutScreen,
      page: () => AgentMoneyOutScreen(),
    ),

    GetPage(
      name: Routes.agentMoneyScreenPreviewScreen,
      page: () => AgentMoneyScreenPreviewScreen(),
    ),

    GetPage(
      name: Routes.qRCodeAgentMoneyOutScreen,
      page: () => const QRCodeAgentMoneyOutScreen(),
    ),
    GetPage(
      name: Routes.helpCenterScreen,
      page: () => WebScreen(
        title: Strings.helpCenter,
        url: "${ApiEndpoint.mainDomain}/contact",
      ),
    ),

    GetPage(
      name: Routes.privacyScreen,
      page: () => WebScreen(
        title: Strings.privacyPolicy,
        url: "${ApiEndpoint.mainDomain}/page/privacy-policy",
      ),
    ),
    GetPage(
      name: Routes.aboutUsScreen,
      page: () => WebScreen(
        title: Strings.aboutUs,
        url: "${ApiEndpoint.mainDomain}/about",
      ),
    ),
    GetPage(
      name: Routes.stripeWebPaymentScreen,
      page: () => StripeWebPaymentScreen(),
    ),
    GetPage(
      name: Routes.sslWebPaymentScreen,
      page: () => SslWebPaymentScreen(),
    ),
    GetPage(
      name: Routes.coinGatePaymentScreen,
      page: () => CoinGateWebPaymentScreen(),
    ),

    GetPage(
      name: Routes.paymentsScreen,
      page: () => const PaymentsScreen(),
    ),
    GetPage(
      name: Routes.paymentsEditScreen,
      page: () => const PaymentsEditScreen(),
    ),
    GetPage(
      name: Routes.paymentLogScreen,
      page: () => const PaymentLogScreen(),
    ),
    GetPage(
      name: Routes.requestMoneyScreen,
      page: () => RequestMoneyScreen(),
    ),

    GetPage(name: Routes.homeCrypto, page: () => const HomescreenCrypt()),
    GetPage(name: Routes.deposit, page: () => const Depositcryptoscreen()),
    GetPage(name: Routes.sendcrypto, page: () => const Sendscreen()),
    GetPage(name: Routes.recievercrypto, page: () => const RecieveCrypto()),
    GetPage(
      name: Routes.sendcryptodetailscreen,
      page: () => const Sendcryptodetailscreen(),
    ),
    GetPage(
      name: Routes.depositcryptoscreendetails,
      page: () => const Sendcryptodetailscreen(),
    ),
    GetPage(name: Routes.assetscreen, page: () => const AssetScreen()),

    GetPage(
      name: Routes.requestMoneyScreen,
      page: () => const HomescreenCrypt(),
    ),
    GetPage(
      name: Routes.requestMoneyPreviewScreen,
      page: () => RequestMoneyPreviewScreen(),
    ),
    GetPage(
      name: Routes.requestMoneyQRCodeScreen,
      page: () => const RequestMoneyQRCodeScreen(),
    ),
    GetPage(
      name: Routes.requestMoneyLogScreen,
      page: () => RequestMoneyLogScreen(),
    ),
    GetPage(
      name: Routes.tatumPaymentScreen,
      page: () => TatumPaymentScreen(),
    ),

    //>>> gift card
    GetPage(
      name: Routes.giftCardScreen,
      page: () => GiftCardScreen(),
    ),
    GetPage(
      name: Routes.allGiftCardScreen,
      page: () => AllGiftCardScreen(),
    ),
    GetPage(
      name: Routes.createGiftCardScreen,
      page: () => CreateGiftCardScreen(),
    ),
    GetPage(
      name: Routes.strowalletCardDetailsScreen,
      page: () => StrowalletCardDetailsScreen(),
    ),
    GetPage(
      name: Routes.strowalletTransactionHistoryScreen,
      page: () => StrowalletTransactionHistoryScreen(),
    ),
    GetPage(
      name: Routes.strowalletAddFundScreen,
      page: () => const StrowalletAddFundScreen(),
    ),
    GetPage(
      name: Routes.crateStrowalletScreen,
      page: () => CrateStrowalletScreen(),
    ),

    // Exchange money screen
    GetPage(
      name: Routes.moneyExchange,
      page: () => ExchangeMoneyScreen(),
    ),
    GetPage(
      name: Routes.exchangeMoneyPreviewScreen,
      page: () => ExchangeMoneyPreviewScreen(),
    ),


    // Automatic KYC Scanning and LIVNESS
    GetPage(
      name: Routes.kycScanScreen,
      page: () => IDVerificationFinal(),
    ),
    GetPage(
      name: Routes.kycLivenessScreen,
      page: () => PassiveLivenessScreen(),
    ),


    GetPage(
      name: Routes.walletsScreen,
      page: () => WalletsScreen(),
    ),
    GetPage(
      name: Routes.paystackScreen,
      page: () => PaystackWebPaymentScreen(),
    ),
    GetPage(
      name: Routes.holypayDashboard,
      page: () => HolypayDashboard(),
    ),
    GetPage(
      name: Routes.paycomDashboard,
      page: () => PaycomDashboard(),
    ),
    GetPage(
      name: Routes.hpNavBarScreen,
      page: () => HPBottomNavBarScreen(),
    ),
    GetPage(
      name: Routes.pcNavBarScreen,
      page: () => PCBottomNavBarScreen(),
    ),
    GetPage(
      name: Routes.autoKycScreen,
      page: () => AutoKycScreen(),
    ),
    GetPage(
      name: Routes.otpKycScreen,
      page: () => KycOtpScreen(),
    ),
    GetPage(
      name: Routes.safehavenWebPaymentScreen,
      page: () => SafeHavenWebPaymentScreen(),
    ),
    GetPage(
      name: Routes.vaKycScreen,
      page: () => VAOtpScreen(),
    ),
    GetPage(
        name: Routes.pdfViewer,
        page: () => PdfViewerView(
              file: Get.arguments[0],
              name: Get.arguments[1],
            ),
        arguments: const <String>[]
    ),


    GetPage(
      name: Routes.tsaroNavBarScreen,
      page: () => NavigationPage(),
    ),
    GetPage(
      name: Routes.tsaroRegster,
      page: () => RegisterPage(),
    ),
    GetPage(
      name: Routes.tsaroDashboard,
      page: () => TsaroDashboard(),
    ),
    GetPage(
      name: Routes.tsaroSgn,
      page: () => LoginPage(),
    ),
    GetPage(
      name: Routes.tsaroOnboard,
      page: () => const OnboardingPage(),
    ),
    GetPage(
      name: Routes.tsaroSplash,
      page: () => const SplashPage(),
    ),

    GetPage(
      name: Routes.fynxNavBarScreen,
      page: () => FynxNavigationPage(),
    ),
    GetPage(
      name: Routes.fynxRegster,
      page: () => FynxRegisterPage(),
    ),
    GetPage(
      name: Routes.fynxDashboard,
      page: () => FynxDashboard(),
    ),
    GetPage(
      name: Routes.fynxSgn,
      page: () => FynxLoginPage(),
    ),
    GetPage(
      name: Routes.fynxOnboard,
      page: () => const FynxOnboardingPage(),
    ),
    GetPage(
      name: Routes.fynxSplash,
      page: () => const FynxSplashPage(),
    ),

    GetPage(
      name: Routes.paystreetDashboard,
      page: () => PaystreetDashboard(),
    ),
    GetPage(
      name: Routes.psNavBarScreen,
      page: () => PSBottomNavBarScreen(),
    ),
  ];
}

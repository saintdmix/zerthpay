import 'package:qrpay/utils/basic_screen_imports.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/views/categories/cryptoCustody/provider/cryptoProv.dart';
// Import your CryptoProvider and other necessary files
// import 'your_crypto_provider.dart';
// import 'your_app_colors.dart';
// Import your CryptoProvider and other necessary files
// import 'your_crypto_provider.dart';
// import 'your_app_colors.dart';
// import 'custom_style.dart';
// import 'custom_color.dart';
// import 'dimensions.dart';
// Import your CryptoProvider and other necessary files
// import 'your_crypto_provider.dart';
// import 'your_app_colors.dart';
// import 'custom_style.dart';
// import 'custom_color.dart';
// import 'dimensions.dart';

class AssetScreen extends StatefulWidget {
  const AssetScreen({super.key});

  @override
  State<AssetScreen> createState() => _AssetScreenState();
}

class _AssetScreenState extends State<AssetScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
        parent: _animationController, curve: Curves.easeOutBack));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  // Helper method to determine if we're in dark mode
  bool _isDarkMode(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

  // Get appropriate text styles based on theme
  TextStyle _getHeading1Style(BuildContext context) {
    return _isDarkMode(context)
        ? CustomStyle.darkHeading1TextStyle
        : CustomStyle.lightHeading1TextStyle;
  }

  TextStyle _getHeading2Style(BuildContext context) {
    return _isDarkMode(context)
        ? CustomStyle.darkHeading2TextStyle
        : CustomStyle.lightHeading2TextStyle;
  }

  TextStyle _getHeading3Style(BuildContext context) {
    return _isDarkMode(context)
        ? CustomStyle.darkHeading3TextStyle
        : CustomStyle.lightHeading3TextStyle;
  }

  TextStyle _getHeading4Style(BuildContext context) {
    return _isDarkMode(context)
        ? CustomStyle.darkHeading4TextStyle
        : CustomStyle.lightHeading4TextStyle;
  }

  TextStyle _getHeading5Style(BuildContext context) {
    return _isDarkMode(context)
        ? CustomStyle.darkHeading5TextStyle
        : CustomStyle.lightHeading5TextStyle;
  }

  // Get appropriate colors based on theme
  Color _getPrimaryTextColor(BuildContext context) {
    return _isDarkMode(context)
        ? CustomColor.whiteColor
        : CustomColor.primaryLightTextColor;
  }

  Color _getSecondaryTextColor(BuildContext context) {
    return _isDarkMode(context)
        ? CustomColor.whiteColor.withOpacity(0.6)
        : CustomColor.primaryLightTextColor.withOpacity(0.6);
  }

  Color _getCardBackgroundColor(BuildContext context) {
    return _isDarkMode(context)
        ? CustomColor.whiteColor.withOpacity(0.1)
        : CustomColor.whiteColor;
  }

  Color _getIconColor(BuildContext context) {
    return _isDarkMode(context)
        ? CustomColor.whiteColor
        : CustomColor.primaryLightTextColor;
  }

  @override
  Widget build(BuildContext context) {
    var h = MediaQuery.of(context).size.height;
    var w = MediaQuery.of(context).size.width;
    bool isDark = _isDarkMode(context);

    return Scaffold(
      body: Container(
        decoration: isDark
            ? CustomStyle.screenGradientBG2
            : BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    CustomColor.whiteColor,
                    CustomColor.whiteColor.withOpacity(0.95),
                  ],
                ),
              ),
        child: SafeArea(
          child: Column(
            children: [
              // Modern App Bar
              Container(
                padding: EdgeInsets.symmetric(
                    horizontal: w * 0.05, vertical: h * 0.02),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: EdgeInsets.all(h * 0.012),
                        decoration: BoxDecoration(
                          color: isDark
                              ? CustomColor.whiteColor.withOpacity(0.1)
                              : CustomColor.primaryLightColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(h * 0.015),
                          border: isDark
                              ? null
                              : Border.all(
                                  color: CustomColor.primaryLightColor
                                      .withOpacity(0.2),
                                ),
                        ),
                        child: Icon(
                          Icons.arrow_back_ios_rounded,
                          color: _getIconColor(context),
                          size: h * 0.025,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Center(
                        child: Text(
                          'My Assets',
                          style: _getHeading2Style(context),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        // Add refresh functionality
                      },
                      child: Container(
                        padding: EdgeInsets.all(h * 0.012),
                        decoration: BoxDecoration(
                          color: isDark
                              ? CustomColor.whiteColor.withOpacity(0.1)
                              : CustomColor.primaryLightColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(h * 0.015),
                          border: isDark
                              ? null
                              : Border.all(
                                  color: CustomColor.primaryLightColor
                                      .withOpacity(0.2),
                                ),
                        ),
                        child: Icon(
                          Icons.refresh_rounded,
                          color: _getIconColor(context),
                          size: h * 0.025,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Content
              Expanded(
                child: Consumer<CryptoProvider>(
                  builder: (context, cryptoProvider, child) {
                    // Show loading state
                    if (cryptoProvider.isLoading) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircularProgressIndicator(
                              color: CustomColor.primaryLightColor,
                              strokeWidth: 3,
                            ),
                            SizedBox(height: h * 0.02),
                            Text(
                              'Loading your assets...',
                              style: _getHeading4Style(context),
                            ),
                          ],
                        ),
                      );
                    }

                    // Show error state
                    if (cryptoProvider.error != null) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: EdgeInsets.all(h * 0.03),
                              decoration: BoxDecoration(
                                color: Colors.red.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(h * 0.02),
                                border: Border.all(
                                  color: Colors.red.withOpacity(0.3),
                                ),
                              ),
                              child: Icon(
                                Icons.error_outline_rounded,
                                color: Colors.red,
                                size: h * 0.06,
                              ),
                            ),
                            SizedBox(height: h * 0.02),
                            Text(
                              'Something went wrong',
                              style: _getHeading3Style(context),
                            ),
                            SizedBox(height: h * 0.01),
                            Text(
                              cryptoProvider.error!,
                              style: _getHeading4Style(context),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: h * 0.03),
                            ElevatedButton(
                              onPressed: () {
                                // Refresh data - you'll need to provide the token
                                // cryptoProvider.refreshData(yourToken);
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: CustomColor.primaryLightColor,
                                padding: EdgeInsets.symmetric(
                                  horizontal: w * 0.08,
                                  vertical: h * 0.015,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(h * 0.015),
                                ),
                              ),
                              child: Text(
                                'Try Again',
                                style: TextStyle(
                                  color: CustomColor.whiteColor,
                                  fontSize: Dimensions.headingTextSize3,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }

                    // Get all currencies and check for balances more broadly
                    List<Map<String, dynamic>> allCurrencies =
                        cryptoProvider.currencies;
                    List<Map<String, dynamic>> currenciesWithBalance = [];

                    // More flexible filtering - include any currency with amount > 0 or if it appears in balances
                    for (var currency in allCurrencies) {
                      double amount = 0.0;
                      try {
                        amount = (currency['amount'] ?? 0.0).toDouble();
                      } catch (e) {
                        amount = 0.0;
                      }

                      // Also check if this currency has a balance in the balance data
                      String symbol =
                          (currency['symbol'] ?? '').toString().toLowerCase();
                      double balanceAmount =
                          cryptoProvider.getCurrencyBalance(symbol);

                      if (amount > 0.0 || balanceAmount > 0.0) {
                        // Use the higher of the two amounts
                        currency['displayAmount'] =
                            amount > balanceAmount ? amount : balanceAmount;
                        currenciesWithBalance.add(currency);
                      }
                    }

                    // Debug: If still no currencies, show all currencies for debugging
                    if (currenciesWithBalance.isEmpty &&
                        allCurrencies.isNotEmpty) {
                      currenciesWithBalance = allCurrencies
                          .take(5)
                          .toList(); // Show first 5 for debugging
                    }

                    return FadeTransition(
                      opacity: _fadeAnimation,
                      child: SlideTransition(
                        position: _slideAnimation,
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: w * 0.05),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // User Balance Card
                              Container(
                                width: double.infinity,
                                padding: EdgeInsets.all(h * 0.025),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      CustomColor.primaryLightColor
                                          .withOpacity(0.8),
                                      CustomColor.primaryLightColor,
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius:
                                      BorderRadius.circular(h * 0.025),
                                  boxShadow: [
                                    BoxShadow(
                                      color: CustomColor.primaryLightColor
                                          .withOpacity(0.3),
                                      blurRadius: 20,
                                      offset: const Offset(0, 10),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Portfolio Balance',
                                              style: TextStyle(
                                                color: CustomColor.whiteColor,
                                                fontSize:
                                                    Dimensions.headingTextSize5,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                            SizedBox(height: h * 0.008),
                                            Text(
                                              cryptoProvider
                                                  .getFormattedBalance(),
                                              style: TextStyle(
                                                color: CustomColor.whiteColor,
                                                fontSize:
                                                    Dimensions.headingTextSize1,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Container(
                                          padding: EdgeInsets.all(h * 0.015),
                                          decoration: BoxDecoration(
                                            color: CustomColor.whiteColor
                                                .withOpacity(0.2),
                                            borderRadius: BorderRadius.circular(
                                                h * 0.015),
                                          ),
                                          child: Icon(
                                            Icons
                                                .account_balance_wallet_rounded,
                                            color: CustomColor.whiteColor,
                                            size: h * 0.035,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: h * 0.02),
                                    // Container(
                                    //   padding: EdgeInsets.symmetric(
                                    //     horizontal: w * 0.04,
                                    //     vertical: h * 0.01,
                                    //   ),
                                    //   decoration: BoxDecoration(
                                    //     color: CustomColor.whiteColor
                                    //         .withOpacity(0.2),
                                    //     borderRadius:
                                    //         BorderRadius.circular(h * 0.02),
                                    //   ),
                                    //   child: Row(
                                    //     mainAxisSize: MainAxisSize.min,
                                    //     children: [
                                    //       // Icon(
                                    //       //   Icons.person_rounded,
                                    //       //   color: CustomColor.whiteColor,
                                    //       //   size: h * 0.02,
                                    //       // ),
                                    //       // SizedBox(width: w * 0.02),
                                    //       // Text(
                                    //       //   cryptoProvider.getUserDisplayName(),
                                    //       //   style: TextStyle(
                                    //       //     color: CustomColor.whiteColor,
                                    //       //     fontSize:
                                    //       //         Dimensions.headingTextSize5,
                                    //       //     fontWeight: FontWeight.w500,
                                    //       //   ),
                                    //       // ),
                                    //     ],
                                    //   ),
                                    // ),
                                  ],
                                ),
                              ),

                              SizedBox(height: h * 0.04),

                              // Assets Header
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Your Assets',
                                    style: _getHeading2Style(context),
                                  ),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: w * 0.03,
                                      vertical: h * 0.008,
                                    ),
                                    decoration: BoxDecoration(
                                      color: CustomColor.primaryLightColor
                                          .withOpacity(0.2),
                                      borderRadius:
                                          BorderRadius.circular(h * 0.015),
                                      border: isDark
                                          ? null
                                          : Border.all(
                                              color: CustomColor
                                                  .primaryLightColor
                                                  .withOpacity(0.3),
                                            ),
                                    ),
                                    child: Text(
                                      '${currenciesWithBalance.length} assets',
                                      style:
                                          _getHeading5Style(context).copyWith(
                                        color: CustomColor.primaryLightColor,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: h * 0.02),

                              // Assets List
                              if (currenciesWithBalance.isEmpty)
                                Expanded(
                                  child: Center(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          padding: EdgeInsets.all(h * 0.04),
                                          decoration: BoxDecoration(
                                            color: _getCardBackgroundColor(
                                                context),
                                            borderRadius:
                                                BorderRadius.circular(h * 0.03),
                                            border: isDark
                                                ? Border.all(
                                                    color: CustomColor
                                                        .whiteColor
                                                        .withOpacity(0.1),
                                                  )
                                                : Border.all(
                                                    color: CustomColor
                                                        .primaryLightColor
                                                        .withOpacity(0.1),
                                                  ),
                                          ),
                                          child: Icon(
                                            Icons.currency_bitcoin_rounded,
                                            size: h * 0.08,
                                            color:
                                                _getSecondaryTextColor(context),
                                          ),
                                        ),
                                        SizedBox(height: h * 0.03),
                                        Text(
                                          'No assets found',
                                          style: _getHeading3Style(context),
                                        ),
                                        SizedBox(height: h * 0.01),
                                        Text(
                                          'Fund your account to start trading',
                                          style: _getHeading4Style(context),
                                          textAlign: TextAlign.center,
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                              else
                                Expanded(
                                  child: ListView.builder(
                                    itemCount: currenciesWithBalance.length,
                                    itemBuilder: (context, index) {
                                      final currency =
                                          currenciesWithBalance[index];
                                      final amount =
                                          (currency['displayAmount'] ??
                                                  currency['amount'] ??
                                                  0.0)
                                              .toDouble();
                                      final pendingAmount =
                                          (currency['pendingAmount'] ?? 0.0)
                                              .toDouble();
                                      final symbol =
                                          (currency['symbol'] ?? '').toString();
                                      final name =
                                          (currency['name'] ?? 'Unknown')
                                              .toString();

                                      return TweenAnimationBuilder<double>(
                                        duration: Duration(
                                            milliseconds: 300 + (index * 100)),
                                        tween: Tween(begin: 0.0, end: 1.0),
                                        builder: (context, animation, child) {
                                          return Transform.translate(
                                            offset:
                                                Offset(0, 50 * (1 - animation)),
                                            child: Opacity(
                                              opacity: animation,
                                              child: Container(
                                                margin: EdgeInsets.only(
                                                    bottom: h * 0.015),
                                                padding:
                                                    EdgeInsets.all(h * 0.02),
                                                decoration: BoxDecoration(
                                                  color:
                                                      _getCardBackgroundColor(
                                                          context),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          h * 0.02),
                                                  border: Border.all(
                                                    color: isDark
                                                        ? CustomColor.whiteColor
                                                            .withOpacity(0.1)
                                                        : CustomColor
                                                            .primaryLightColor
                                                            .withOpacity(0.1),
                                                  ),
                                                  boxShadow: isDark
                                                      ? []
                                                      : [
                                                          BoxShadow(
                                                            color: CustomColor
                                                                .primaryLightColor
                                                                .withOpacity(
                                                                    0.1),
                                                            blurRadius: 10,
                                                            offset:
                                                                const Offset(
                                                                    0, 5),
                                                          ),
                                                        ],
                                                ),
                                                child: Row(
                                                  children: [
                                                    // Currency Icon
                                                    Container(
                                                      padding: EdgeInsets.all(
                                                          h * 0.015),
                                                      decoration: BoxDecoration(
                                                        gradient:
                                                            LinearGradient(
                                                          colors: [
                                                            CustomColor
                                                                .primaryLightColor,
                                                            CustomColor
                                                                .primaryLightColor
                                                                .withOpacity(
                                                                    0.7),
                                                          ],
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(
                                                                    h * 0.015),
                                                      ),
                                                      child: Text(
                                                        symbol
                                                            .toUpperCase()
                                                            .substring(
                                                                0,
                                                                symbol.length >
                                                                        3
                                                                    ? 3
                                                                    : symbol
                                                                        .length),
                                                        style: TextStyle(
                                                          color: CustomColor
                                                              .whiteColor,
                                                          fontSize: Dimensions
                                                              .headingTextSize5,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                        ),
                                                      ),
                                                    ),

                                                    SizedBox(width: w * 0.04),

                                                    // Currency Info
                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            name,
                                                            style:
                                                                _getHeading3Style(
                                                                    context),
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                          ),
                                                          SizedBox(
                                                              height:
                                                                  h * 0.005),
                                                          Text(
                                                            symbol
                                                                .toUpperCase(),
                                                            style:
                                                                _getHeading4Style(
                                                                    context),
                                                          ),
                                                          if (pendingAmount >
                                                              0) ...[
                                                            SizedBox(
                                                                height:
                                                                    h * 0.005),
                                                            Container(
                                                              padding: EdgeInsets
                                                                  .symmetric(
                                                                horizontal:
                                                                    w * 0.02,
                                                                vertical:
                                                                    h * 0.003,
                                                              ),
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: CustomColor
                                                                    .yellowColor
                                                                    .withOpacity(
                                                                        0.2),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(h *
                                                                            0.008),
                                                              ),
                                                              child: Text(
                                                                'Pending: ${pendingAmount.toStringAsFixed(4)}',
                                                                style: CustomStyle
                                                                    .yellowTextStyle,
                                                              ),
                                                            ),
                                                          ],
                                                        ],
                                                      ),
                                                    ),

                                                    // Amount
                                                    Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .end,
                                                      children: [
                                                        Text(
                                                          amount
                                                              .toStringAsFixed(
                                                                  4),
                                                          style:
                                                              _getHeading3Style(
                                                                      context)
                                                                  .copyWith(
                                                            color: CustomColor
                                                                .primaryLightColor,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                          ),
                                                        ),
                                                        Text(
                                                          symbol.toUpperCase(),
                                                          style:
                                                              _getHeading4Style(
                                                                  context),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

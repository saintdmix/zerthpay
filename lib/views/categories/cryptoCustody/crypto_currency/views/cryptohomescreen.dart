import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/backend/local_storage/local_storage.dart';
import 'package:qrpay/backend/services/api_endpoint.dart';
import 'package:qrpay/controller/profile/update_profile_controller.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:qrpay/utils/basic_screen_imports.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/Routes/app_route.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/constants/colors.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/constants/data.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/constants/images.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/views/assetscreen.dart';
import 'package:qrpay/views/categories/cryptoCustody/provider/cryptoProv.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class HomescreenCrypt extends StatefulWidget {
  const HomescreenCrypt({super.key});

  @override
  State<HomescreenCrypt> createState() => _HomescreenCryptState();
}

class _HomescreenCryptState extends State<HomescreenCrypt>
    with TickerProviderStateMixin {
  bool _isvisible = false;
  bool _iscopied = true;
  final TextEditingController _searchController = TextEditingController();

  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _scaleController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    // Initialize animation controllers
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    // Initialize animations
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    _scaleAnimation = Tween<double>(
      begin: 0.9,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.elasticOut,
    ));

    // Start animations
    _fadeController.forward();
    _slideController.forward();
    _scaleController.forward();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final cryptoProvider =
          Provider.of<CryptoProvider>(context, listen: false);
      cryptoProvider.initializeCryptoAccount(_getAuthToken(), context);
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _scaleController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  String _getAuthToken() {
    return LocalStorages.getToken()!;
  }

  Future<void> _handleRefresh() async {
    final cryptoProvider = Provider.of<CryptoProvider>(context, listen: false);
    await cryptoProvider.refreshData(_getAuthToken(), context);
  }
    final controller = Get.put(UpdateProfileController());


  @override
  Widget build(BuildContext context) {
      var data = controller.profileModel.data;

    
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    var h = MediaQuery.of(context).size.height.round();
    var w = MediaQuery.of(context).size.width.round();

    return Scaffold(
      backgroundColor:
          isDarkMode ? CustomColor.primaryDarkColor : CustomColor.whiteColor,
      body: Container(
        decoration: isDarkMode ? CustomStyle.screenGradientBG2 : null,
        child: Consumer<CryptoProvider>(
          builder: (context, cryptoProvider, child) {
            return RefreshIndicator(
              onRefresh: _handleRefresh,
              color: CustomColor.primaryLightColor,
              backgroundColor: isDarkMode
                  ? CustomColor.primaryDarkColor
                  : CustomColor.whiteColor,
              child: Stack(
                children: [
                  SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Column(
                      children: [
                        // Header Section
                        _buildHeader(context, cryptoProvider, h, w, isDarkMode),

                        // Wallet Section
                        _buildWalletSection(
                            context, cryptoProvider, h, w, isDarkMode),

                        // Currency List Section
                        _buildCurrencyListSection(
                            context, cryptoProvider, h, w, isDarkMode),
                      ],
                    ),
                  ),

                  // Loading overlay
                  if (cryptoProvider.isLoading)
                    Container(
                      color: Colors.black.withOpacity(0.5),
                      child: Center(
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(
                            CustomColor.primaryLightColor,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(h, isDarkMode),
    );
  }

  Widget _buildHeader(BuildContext context, CryptoProvider cryptoProvider,
      int h, int w, bool isDarkMode) {

          var data = controller.profileModel.data;
final image =
        '${ApiEndpoint.mainDomain}/${data?.imagePath}/${data?.user.image}';
    final defaultImage =
        '${ApiEndpoint.mainDomain}/${data?.imagePath}/${data?.defaultImage}';
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Container(
          padding: EdgeInsets.fromLTRB(
            Dimensions.marginSizeHorizontal,
            h * 0.06,
            Dimensions.marginSizeHorizontal,
            Dimensions.marginSizeVertical,
          ),
          child: Row(
            children: [
              // Profile Avatar with Animation
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: CustomColor.primaryLightColor.withOpacity(0.3),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: CircleAvatar(
                  radius: w * 0.06,
                  backgroundColor: CustomColor.primaryLightColor,
                  backgroundImage:  NetworkImage(
                      data?.user.image.isNotEmpty ? image : defaultImage),
                ),
              ),

              SizedBox(width: w * 0.04),

              // User Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data?.user.username ?? '',
                      style: isDarkMode
                          ? CustomStyle.darkHeading3TextStyle
                          : CustomStyle.lightHeading3TextStyle,
                    ),
                    SizedBox(height: h * 0.005),
                    Row(
                      children: [
                        Text(
                          'Crypto Custody ID: ${cryptoProvider.getUserId()}',
                          style: isDarkMode
                              ? CustomStyle.darkHeading5TextStyle
                              : CustomStyle.lightHeading5TextStyle,
                        ),
                        SizedBox(width: w * 0.02),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          child: InkWell(
                            key: ValueKey(_iscopied),
                            onTap: () => _copyUserId(cryptoProvider),
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: CustomColor.primaryLightColor
                                    .withOpacity(0.1),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Icon(
                                _iscopied ? Icons.copy : Icons.check,
                                size: h * 0.018,
                                color: CustomColor.primaryLightColor,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
Widget _buildWalletSection(BuildContext context,
      CryptoProvider cryptoProvider, int h, int w, bool isDarkMode) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Container(
          margin: EdgeInsets.symmetric(
            horizontal: Dimensions.marginSizeHorizontal,
            vertical: Dimensions.marginSizeVertical,
          ),
          padding: EdgeInsets.all(Dimensions.paddingSize),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDarkMode
                  ? [
                      CustomColor.primaryDarkColor.withOpacity(0.8),
                      CustomColor.primaryBGDarkColor.withOpacity(0.9),
                    ]
                  : [
                      CustomColor.primaryLightColor.withOpacity(0.1),
                      CustomColor.primaryLightColor.withOpacity(0.05),
                    ],
            ),
            borderRadius: BorderRadius.circular(Dimensions.radius * 2),
            border: Border.all(
              color: CustomColor.primaryLightColor.withOpacity(0.3),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: CustomColor.primaryLightColor.withOpacity(0.1),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Column(
            children: [
              // Wallet Header
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Wallet Balance',
                    style: isDarkMode
                        ? CustomStyle.darkHeading4TextStyle
                        : CustomStyle.lightHeading4TextStyle,
                  ),
                  SizedBox(width: w * 0.02),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: InkWell(
                      key: ValueKey(_isvisible),
                      onTap: () {
                        setState(() {
                          _isvisible = !_isvisible;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: CustomColor.primaryLightColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Icon(
                          _isvisible ? Icons.visibility : Icons.visibility_off,
                          color: CustomColor.primaryLightColor,
                          size: h * 0.025,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: h * 0.03),

              // Balance Display
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                child: Text(
                  key: ValueKey(_isvisible),
                  _isvisible
                      ? cryptoProvider.getFormattedBalance()
                      : '••••••••',
                  style: isDarkMode
                      ? CustomStyle.darkHeading1TextStyle.copyWith(
                          fontSize: h * 0.035,
                          fontWeight: FontWeight.w800,
                        )
                      : CustomStyle.lightHeading1TextStyle.copyWith(
                          fontSize: h * 0.035,
                          fontWeight: FontWeight.w800,
                        ),
                ),
              ),

              SizedBox(height: h * 0.04),

              // Action Buttons - Fixed Overflow Issue
              SizedBox(
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                      flex: 1,
                      child: _buildActionButton(
                        'Send',
                        Icons.arrow_outward_rounded,
                        () => Get.toNamed(Routes.sendcrypto),
                        CustomColor.primaryLightColor,
                        h,
                        w,
                        isDarkMode,
                      ),
                    ),
                    SizedBox(
                        width: w * 0.015), // Reduced spacing between buttons
                    Expanded(
                      flex: 1,
                      child: _buildActionButton(
                        'Deposit',
                        Icons.add_rounded,
                        () => Get.toNamed(Routes.deposit),
                        CustomColor.primaryLightColor,
                        h,
                        w,
                        isDarkMode,
                      ),
                    ),
                    SizedBox(
                        width: w * 0.015), // Reduced spacing between buttons
                    Expanded(
                      flex: 1,
                      child: _buildActionButton(
                        'Convert',
                        Icons.swap_horiz_rounded,
                        () => Get.toNamed(Routes.convertCrypto),
                        CustomColor.primaryLightColor,
                        h,
                        w,
                        isDarkMode,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(String label, IconData icon, VoidCallback onTap,
      Color color, int h, int w, bool isDarkMode) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(Dimensions.radius * 1.5),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: w * 0.008, // Reduced horizontal padding
            vertical: h * 0.01, // Reduced vertical padding
          ),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                color,
                color.withOpacity(0.8),
              ],
            ),
            borderRadius: BorderRadius.circular(Dimensions.radius * 2),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.3),
                blurRadius: 10,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: h * 0.018, // Smaller icon to prevent overflow
                color: CustomColor.whiteColor,
              ),
              SizedBox(
                  width: w * 0.008), // Reduced spacing between icon and text
              Flexible(
                // Wrap text in Flexible to prevent overflow
                child: Text(
                  label,
                  style: CustomStyle.whiteTextStyle.copyWith(
                    fontSize: h * 0.014, // Smaller text size
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis, // Handle text overflow
                  maxLines: 1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCurrencyListSection(BuildContext context,
      CryptoProvider cryptoProvider, int h, int w, bool isDarkMode) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: isDarkMode
              ? CustomColor.primaryDarkColor.withOpacity(0.5)
              : CustomColor.whiteColor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(Dimensions.radius * 3),
            topRight: Radius.circular(Dimensions.radius * 3),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              spreadRadius: 5,
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(Dimensions.paddingSize),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search Bar
              Container(
                margin: EdgeInsets.only(bottom: h * 0.02),
                decoration: BoxDecoration(
                  color: isDarkMode
                      ? CustomColor.primaryDarkColor.withOpacity(0.3)
                      : CustomColor.primaryLightColor.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(Dimensions.radius * 2),
                  border: Border.all(
                    color: CustomColor.primaryLightColor.withOpacity(0.2),
                  ),
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) {
                    cryptoProvider.updateSearchQuery(value);
                  },
                  style: isDarkMode
                      ? CustomStyle.darkHeading5TextStyle
                      : CustomStyle.lightHeading5TextStyle,
                  decoration: InputDecoration(
                    hintText: 'Search currencies...',
                    hintStyle: isDarkMode
                        ? CustomStyle.darkHeading5TextStyle.copyWith(
                            color: CustomColor.whiteColor.withOpacity(0.5),
                          )
                        : CustomStyle.lightHeading5TextStyle.copyWith(
                            color: CustomColor.primaryLightTextColor
                                .withOpacity(0.5),
                          ),
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      color: CustomColor.primaryLightColor,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: Dimensions.paddingSize,
                      vertical: h * 0.015,
                    ),
                  ),
                ),
              ),

              // Error Message
              if (cryptoProvider.error != null)
                Container(
                  margin: EdgeInsets.only(bottom: h * 0.02),
                  padding: EdgeInsets.all(Dimensions.paddingSize),
                  decoration: BoxDecoration(
                    color: CustomColor.redColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(Dimensions.radius),
                    border: Border.all(
                      color: CustomColor.redColor.withOpacity(0.3),
                    ),
                  ),
                  child: Text(
                    cryptoProvider.error!,
                    style: TextStyle(
                      color: CustomColor.redColor,
                      fontSize: h * 0.016,
                    ),
                  ),
                ),

              // Search Results Header
              if (cryptoProvider.searchQuery.isNotEmpty)
                Padding(
                  padding: EdgeInsets.only(bottom: h * 0.02),
                  child: Text(
                    'Search results for "${cryptoProvider.searchQuery}"',
                    style: isDarkMode
                        ? CustomStyle.darkHeading5TextStyle.copyWith(
                            fontStyle: FontStyle.italic,
                          )
                        : CustomStyle.lightHeading5TextStyle.copyWith(
                            fontStyle: FontStyle.italic,
                          ),
                  ),
                ),

              // Currency List
              _buildCurrencyList(cryptoProvider, h, w, isDarkMode),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCurrencyList(
      CryptoProvider cryptoProvider, int h, int w, bool isDarkMode) {
    return Column(
      children: List.generate(
        cryptoProvider.currencies.length,
        (index) {
          final currency = cryptoProvider.currencies[index];
          final amount = currency['amount'] ?? 0.0;
          final symbol = currency['symbol'] ?? '';
          final name = currency['name'] ?? '';
          final image = currency['image'] ?? '';

          return AnimatedContainer(
            duration: Duration(milliseconds: 300 + (index * 100)),
            margin: EdgeInsets.only(bottom: h * 0.01),
            decoration: BoxDecoration(
              color: isDarkMode
                  ? CustomColor.primaryDarkColor.withOpacity(0.3)
                  : CustomColor.whiteColor,
              borderRadius: BorderRadius.circular(Dimensions.radius),
              border: Border.all(
                color: CustomColor.primaryLightColor.withOpacity(0.1),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: ListTile(
              contentPadding: EdgeInsets.all(Dimensions.paddingSize * 0.3),
              leading: CircleAvatar(
                radius: w * 0.06,
                backgroundColor: CustomColor.primaryLightColor.withOpacity(0.1),
                backgroundImage: image.isNotEmpty ? NetworkImage(image) : null,
                child: image.isEmpty
                    ? Icon(
                        Icons.currency_bitcoin,
                        size: w * 0.06,
                        color: CustomColor.primaryLightColor,
                      )
                    : null,
              ),
              title: Text(
                name,
                style: isDarkMode
                    ? CustomStyle.darkHeading4TextStyle.copyWith(
                        fontWeight: FontWeight.w600,
                      )
                    : CustomStyle.lightHeading4TextStyle.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
              ),
              subtitle: Text(
                symbol.toUpperCase(),
                style: isDarkMode
                    ? CustomStyle.darkHeading5TextStyle
                    : CustomStyle.lightHeading5TextStyle,
              ),
              trailing: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${amount.toStringAsFixed(4)}',
                    style: isDarkMode
                        ? CustomStyle.darkHeading4TextStyle.copyWith(
                            fontWeight: FontWeight.w600,
                          )
                        : CustomStyle.lightHeading4TextStyle.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                  ),
                  Text(
                    '\$${amount.toStringAsFixed(2)}',
                    style: isDarkMode
                        ? CustomStyle.darkHeading5TextStyle
                        : CustomStyle.lightHeading5TextStyle,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBottomNavigationBar(int h, bool isDarkMode) {
    return Container(
      decoration: BoxDecoration(
        color:
            isDarkMode ? CustomColor.primaryDarkColor : CustomColor.whiteColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ],
      ),
      child: BottomNavigationBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconSize: h * 0.03,
        selectedLabelStyle: isDarkMode
            ? CustomStyle.darkHeading5TextStyle
            : CustomStyle.lightHeading5TextStyle,
        unselectedLabelStyle: isDarkMode
            ? CustomStyle.darkHeading5TextStyle.copyWith(
                color: CustomColor.whiteColor.withOpacity(0.5),
              )
            : CustomStyle.lightHeading5TextStyle.copyWith(
                color: CustomColor.primaryLightTextColor.withOpacity(0.5),
              ),
        selectedItemColor: CustomColor.primaryLightColor,
        unselectedItemColor: isDarkMode
            ? CustomColor.whiteColor.withOpacity(0.5)
            : CustomColor.primaryLightTextColor.withOpacity(0.5),
        currentIndex: 0,
        onTap: (value) {
          if (value == 1) {
            Get.toNamed(Routes.assetscreen);
          } else if (value == 2) {
            Get.toNamed(Routes.transactionLogScreen);
          } else if (value == 3) {
            Get.toNamed(Routes.settingScreen);
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.currency_bitcoin_rounded),
            label: 'Coins',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.wallet_rounded),
            label: 'Assets',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }

  void _copyUserId(CryptoProvider cryptoProvider) {
    Clipboard.setData(ClipboardData(text: cryptoProvider.getUserId()));
    setState(() {
      _iscopied = false;
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _iscopied = true;
        });
      }
    });

    Get.snackbar(
      'Copied!',
      'User ID copied to clipboard',
      backgroundColor: CustomColor.primaryLightColor,
      colorText: CustomColor.whiteColor,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }
}

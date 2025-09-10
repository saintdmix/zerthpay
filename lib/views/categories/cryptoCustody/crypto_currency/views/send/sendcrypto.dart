import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:qrpay/utils/basic_screen_imports.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/constants/colors.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/constants/data.dart';
import 'package:qrpay/views/categories/cryptoCustody/provider/cryptoProv.dart';

import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/constants/colors.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/constants/data.dart';
import 'package:qrpay/views/categories/cryptoCustody/provider/cryptoProv.dart';

class Sendscreen extends StatefulWidget {
  const Sendscreen({super.key});

  @override
  State<Sendscreen> createState() => _SendscreenState();
}

class _SendscreenState extends State<Sendscreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      Provider.of<CryptoProvider>(context, listen: false)
          .updateSearchQuery(_searchController.text);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    var h = MediaQuery.of(context).size.height.round();
    var w = MediaQuery.of(context).size.width.round();

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: theme.colorScheme.surface,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded,
              color: theme.colorScheme.onSurface),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Send Crypto',
          style: theme.brightness == Brightness.dark
              ? CustomStyle.darkHeading2TextStyle
              : CustomStyle.lightHeading2TextStyle,
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding:
                EdgeInsets.symmetric(horizontal: w * 0.05, vertical: h * 0.02),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search crypto...',
                hintStyle: TextStyle(
                  color: theme.colorScheme.onSurface.withOpacity(0.5),
                ),
                prefixIcon: Icon(Icons.search_rounded,
                    color: theme.colorScheme.onSurface.withOpacity(0.7)),
                filled: true,
                fillColor: theme.colorScheme.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: EdgeInsets.symmetric(vertical: h * 0.015),
              ),
              style: TextStyle(color: theme.colorScheme.onSurface),
            ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Consumer<CryptoProvider>(
                builder: (context, cryptoProvider, child) {
                  if (cryptoProvider.isLoading) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: theme.colorScheme.primary,
                      ),
                    );
                  }

                  if (cryptoProvider.error != null) {
                    return Center(
                      child: Text(
                        'Error: ${cryptoProvider.error}',
                        style: const TextStyle(color: Colors.red),
                      ),
                    );
                  }

                  final currencies = cryptoProvider.currencies;

                  if (currencies.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.search_off_rounded,
                            size: 60,
                            color:
                                theme.colorScheme.onSurface.withOpacity(0.3),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No cryptocurrencies found',
                            style: theme.brightness == Brightness.dark
                                ? CustomStyle.darkHeading4TextStyle
                                : CustomStyle.lightHeading4TextStyle,
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.separated(
                    padding: EdgeInsets.only(
                      top: h * 0.02,
                      left: w * 0.05,
                      right: w * 0.05,
                      bottom: h * 0.05,
                    ),
                    itemCount: currencies.length,
                    separatorBuilder: (context, index) => Divider(
                      height: h * 0.03,
                      thickness: 0.5,
                      color: theme.colorScheme.onSurface.withOpacity(0.1),
                    ),
                    itemBuilder: (context, index) {
                      final currency = currencies[index];
                      final balance = currency['amount'] ?? 0.0;
                      final symbol = currency['symbol'] ?? '';
                      final name = currency['name'] ?? '';

                      return Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () {
                            Get.toNamed(
                              Routes.sendcryptodetailscreen,
                              arguments: currency,
                            );
                          },
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: h * 0.01,
                              horizontal: w * 0.02,
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: w * 0.12,
                                  height: w * 0.12,
                                  decoration: BoxDecoration(
                                    color: theme.colorScheme.primary
                                        .withOpacity(0.1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Text(
                                      symbol.substring(0, 1),
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: w * 0.05,
                                        color: theme.colorScheme.primary,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: w * 0.04),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        name,
                                        style: theme.brightness ==
                                                Brightness.dark
                                            ? CustomStyle.darkHeading3TextStyle
                                            : CustomStyle
                                                .lightHeading3TextStyle,
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        symbol,
                                        style: TextStyle(
                                          color: theme.colorScheme.onSurface
                                              .withOpacity(0.6),
                                          fontSize: w * 0.03,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      balance.toStringAsFixed(4),
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: balance > 0
                                            ? Colors.green
                                            : Colors.grey,
                                        fontSize: w * 0.035,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      symbol,
                                      style: TextStyle(
                                        fontSize: w * 0.03,
                                        color: theme.colorScheme.onSurface
                                            .withOpacity(0.6),
                                      ),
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
          ),
        ],
      ),
    );
  }
}

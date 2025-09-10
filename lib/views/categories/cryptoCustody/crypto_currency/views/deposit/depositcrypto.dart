import 'package:provider/provider.dart';
import 'package:qrpay/backend/local_storage/local_storage.dart';
import 'package:qrpay/utils/basic_screen_imports.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/views/deposit/addcryptoscreen.dart';
// import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/provider/cryptoProv.dart';
import 'package:qrpay/views/categories/cryptoCustody/provider/cryptoProv.dart';

class Depositcryptoscreen extends StatelessWidget {
  const Depositcryptoscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    var h = MediaQuery.of(context).size.height;
    var w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBar(
        backgroundColor: theme.colorScheme.background,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded,
              color: theme.colorScheme.onBackground),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Deposit Crypto',
          style: theme.brightness == Brightness.dark
              ? CustomStyle.darkHeading2TextStyle
              : CustomStyle.lightHeading2TextStyle,
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.search_rounded,
                color: theme.colorScheme.onBackground),
            onPressed: () {
              // Implement search functionality
            },
          ),
        ],
      ),
      body: Consumer<CryptoProvider>(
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
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline_rounded,
                    size: 48,
                    color: Colors.red,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Error: ${cryptoProvider.error}',
                    style: const TextStyle(color: Colors.red),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () =>
                        cryptoProvider.refreshData(LocalStorages.getToken()!, context),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (cryptoProvider.currencies.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.account_balance_wallet_outlined,
                    size: 48,
                    color: theme.colorScheme.onBackground.withOpacity(0.5),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No cryptocurrencies available',
                    style: theme.brightness == Brightness.dark
                        ? CustomStyle.darkHeading4TextStyle
                        : CustomStyle.lightHeading4TextStyle,
                  ),
                ],
              ),
            );
          }

          return Padding(
            padding: EdgeInsets.symmetric(horizontal: w * 0.05),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: h * 0.02),
                Text(
                  'Available Cryptocurrencies',
                  style: theme.brightness == Brightness.dark
                      ? CustomStyle.darkHeading3TextStyle
                      : CustomStyle.lightHeading3TextStyle,
                ),
                SizedBox(height: h * 0.03),
                Expanded(
                  child: ListView.separated(
                    itemCount: cryptoProvider.currencies.length,
                    separatorBuilder: (context, index) => Divider(
                      height: 1,
                      color: theme.colorScheme.onBackground.withOpacity(0.1),
                    ),
                    itemBuilder: (context, index) {
                      final currency = cryptoProvider.currencies[index];
                      final balance = currency['amount'] ?? 0.0;
                      final symbol = currency['symbol'] ?? '';
                      final name = currency['name'] ?? 'Unknown';

                      return Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () => Get.to(
                            Depositcryptoscreendetails(currency: currency),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: h * 0.015),
                            child: Row(
                              children: [
                                // Crypto Icon
                                Container(
                                  width: w * 0.12,
                                  height: w * 0.12,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    image: currency['image'] != null
                                        ? DecorationImage(
                                            image: NetworkImage(
                                                currency['image']!),
                                            fit: BoxFit.cover,
                                          )
                                        : null,
                                    color: currency['image'] == null
                                        ? theme.colorScheme.primary
                                            .withOpacity(0.1)
                                        : null,
                                  ),
                                  child: currency['image'] == null
                                      ? Center(
                                          child: Text(
                                            symbol.substring(0, 1),
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: w * 0.05,
                                              color: theme.colorScheme.primary,
                                            ),
                                          ),
                                        )
                                      : null,
                                ),
                                SizedBox(width: w * 0.04),

                                // Crypto Name and Balance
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
                                      const SizedBox(height: 4),
                                      Text(
                                        'Balance: ${balance.toStringAsFixed(4)} $symbol',
                                        style: TextStyle(
                                          color: theme.colorScheme.onBackground
                                              .withOpacity(0.6),
                                          fontSize: w * 0.03,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                // USD Value
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      '\$${(currency['usdValue'] ?? 0.0).toStringAsFixed(2)}',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: w * 0.035,
                                        color: theme.colorScheme.onBackground,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      symbol,
                                      style: TextStyle(
                                        color: theme.colorScheme.onBackground
                                            .withOpacity(0.6),
                                        fontSize: w * 0.03,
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
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

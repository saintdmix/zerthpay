import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/constants/colors.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/constants/data.dart';

class RecieveCrypto extends StatefulWidget {
  const RecieveCrypto({super.key});

  @override
  State<RecieveCrypto> createState() => _RecieveCryptoState();
}

class _RecieveCryptoState extends State<RecieveCrypto> {
  @override
  Widget build(BuildContext context) {
    var h = MediaQuery.of(context).size.height.round();
    var w = MediaQuery.of(context).size.width.round();
    return Scaffold(
      backgroundColor: Appcolor.mainappcolor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(h * 0.02),
              child: Column(
                children: [
                  SizedBox(height: h * 0.04),
                  ListTile(
                    leading: InkWell(
                      onTap: () => Get.back(),
                      child: const Icon(
                        Icons.arrow_drop_down,
                        color: Appcolor.textcolor,
                      ),
                    ),
                    title: const Text(
                      'Recieve Crypto',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: Appcolor.textcolor,
                      ),
                    ),
                  ),
                  Center(
                    child: TextField(
                      autocorrect: true,
                      decoration: InputDecoration(
                        hintText: 'Search',
                        prefixIcon: const Icon(Icons.search),
                        isDense: true,
                        fillColor: const Color.fromARGB(213, 184, 182, 182),
                        filled: true,
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(h * 0.02),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Container(
              width: w.toDouble(),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(h * 0.01),
                  topRight: Radius.circular(h * 0.01),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.all(h * 0.02),
                child: Column(
                  children: [
                    Column(
                      children: List.generate(appdatalist.length, (index) {
                        return ListTile(
                          contentPadding: const EdgeInsets.all(0),
                          minVerticalPadding: 0,
                          trailing: const Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [],
                          ),
                          title: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                appdatalist[index]['crypto'],
                                style: const TextStyle(fontWeight: FontWeight.w600),
                              ),
                              Text(
                                appdatalist[index]['price'],
                                style: TextStyle(fontSize: h * 0.02),
                              ),
                            ],
                          ),
                          leading: CircleAvatar(
                            radius: w * 0.06,
                            backgroundImage: AssetImage(
                              appdatalist[index]['image'],
                            ),
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

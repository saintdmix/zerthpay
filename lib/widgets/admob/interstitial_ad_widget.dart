import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'package:qrpay/widgets/admob/admob_service.dart';

class InterstitialAdWidget {
  InterstitialAd? _interstitialAd;

  final String adUnitId = AdmobService.interstitialAdUnitId;

  void loadAd() {
    InterstitialAd.load(
      adUnitId: adUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          ad.fullScreenContentCallback = FullScreenContentCallback(
            onAdShowedFullScreenContent: (ad) {
              print('Interstitial ad shown.');
            },
            onAdImpression: (ad) {
              print('Interstitial ad impression.');
            },
            onAdFailedToShowFullScreenContent: (ad, err) {
              print('Interstitial ad failed to show: $err');
              ad.dispose();
            },
            onAdDismissedFullScreenContent: (ad) {
              print('Interstitial ad dismissed.');
              ad.dispose();
              loadAd(); // Load a new ad for future use
            },
            onAdClicked: (ad) {
              print('Interstitial ad clicked.');
            },
          );
          print('Interstitial ad loaded.');
          _interstitialAd = ad;
        },
        onAdFailedToLoad: (LoadAdError error) {
          print('InterstitialAd failed to load: $error');
        },
      ),
    );
  }

  void showAd() {
    if (_interstitialAd != null) {
      _interstitialAd!.show();
      _interstitialAd = null; // Clear the ad after showing it
    } else {
      print('Attempt to show interstitial ad before it was loaded.');
    }
  }

  void dispose() {
    _interstitialAd?.dispose();
  }
}

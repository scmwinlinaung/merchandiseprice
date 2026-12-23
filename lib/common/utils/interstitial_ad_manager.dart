import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../../constants/ad_helper.dart';

/// Loads an interstitial ad and shows it once the hosting page is visible.
/// Call [load] when the page is created and [showWhenReady] when the page
/// appears; the ad is presented as soon as it finishes loading.
class InterstitialAdManager {
  InterstitialAd? _ad;
  bool _wantShow = false;
  bool _disposed = false;

  void load() {
    InterstitialAd.load(
      adUnitId: AdHelper.interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          if (_disposed) {
            ad.dispose();
            return;
          }
          _ad = ad;
          if (_wantShow) {
            show();
          }
        },
        onAdFailedToLoad: (error) {
          _ad = null;
        },
      ),
    );
  }

  void showWhenReady() {
    _wantShow = true;
    if (_ad != null) {
      show();
    }
  }

  void show() {
    final ad = _ad;
    if (ad == null) return;
    _ad = null;
    _wantShow = false;
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        load(); // Reload so the next request has an ad ready.
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        load();
      },
    );
    ad.show();
  }

  void dispose() {
    _disposed = true;
    _ad?.dispose();
    _ad = null;
  }
}

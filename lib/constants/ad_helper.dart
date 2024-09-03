import 'dart:io';

class AdHelper {
  static String get banner1Id {
    if (Platform.isAndroid) {
      return 'ca-app-pub-3550184481313879/1189580392';
    } else if (Platform.isIOS) {
      return 'ca-app-pub-3550184481313879/1189580392';
    } else {
      throw UnsupportedError('Unsupported platform');
    }
  }

  static String get interstitialAdUnitId {
    if (Platform.isAndroid) {
      return 'ca-app-pub-3550184481313879/9229650692';
    } else if (Platform.isIOS) {
      return 'ca-app-pub-3550184481313879/9229650692';
    } else {
      throw UnsupportedError('Unsupported platform');
    }
  }

  static String get rewardedAdUnitId {
    if (Platform.isAndroid) {
      return '<YOUR_ANDROID_REWARDED_AD_UNIT_ID>';
    } else if (Platform.isIOS) {
      return '<YOUR_IOS_REWARDED_AD_UNIT_ID>';
    } else {
      throw UnsupportedError('Unsupported platform');
    }
  }
}

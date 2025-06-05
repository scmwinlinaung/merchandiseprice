import 'dart:io';

class AdHelper {
  // test ad unit IDs ca-app-pub-3940256099942544/6300978111
  static String get banner1Id {
    if (Platform.isAndroid) {
      return 'ca-app-pub-5381552973021157/5146203247';
    } else if (Platform.isIOS) {
      return 'ca-app-pub-5381552973021157/5146203247';
    } else {
      throw UnsupportedError('Unsupported platform');
    }
  }

    static String get banner2Id {
    if (Platform.isAndroid) {
      return 'ca-app-pub-5381552973021157/2492716217';
    } else if (Platform.isIOS) {
      return 'ca-app-pub-5381552973021157/2492716217';
    } else {
      throw UnsupportedError('Unsupported platform');
    }
  }

    static String get banner3Id {
    if (Platform.isAndroid) {
      return 'ca-app-pub-5381552973021157/1179634549';
    } else if (Platform.isIOS) {
      return 'ca-app-pub-5381552973021157/1179634549';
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

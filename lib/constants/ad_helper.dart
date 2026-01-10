import 'dart:io';

class AdHelper {
  // test ad unit IDs ca-app-pub-3940256099942544/6300978111
  static String? get banner1Id {
    if (Platform.isAndroid) {
      return 'ca-app-pub-5381552973021157/9632161988';
    } else if (Platform.isIOS) {
      return 'ca-app-pub-5381552973021157/9632161988';
    } else {
      // Return null for unsupported platforms (macOS, Windows, Linux, web)
      return null;
    }
  }

    static String? get banner2Id {
    if (Platform.isAndroid) {
      return 'ca-app-pub-5381552973021157/2402772175';
    } else if (Platform.isIOS) {
      return 'ca-app-pub-5381552973021157/2402772175';
    } else {
      // Return null for unsupported platforms (macOS, Windows, Linux, web)
      return null;
    }
  }

    static String? get banner3Id {
    if (Platform.isAndroid) {
      return 'ca-app-pub-5381552973021157/2485133858';
    } else if (Platform.isIOS) {
      return 'ca-app-pub-5381552973021157/2485133858';
    } else {
      // Return null for unsupported platforms (macOS, Windows, Linux, web)
      return null;
    }
  }

  static String? get interstitialAdUnitId {
    if (Platform.isAndroid) {
      return 'ca-app-pub-3550184481313879/9229650692';
    } else if (Platform.isIOS) {
      return 'ca-app-pub-3550184481313879/9229650692';
    } else {
      // Return null for unsupported platforms (macOS, Windows, Linux, web)
      return null;
    }
  }

  static String? get rewardedAdUnitId {
    if (Platform.isAndroid) {
      return '<YOUR_ANDROID_REWARDED_AD_UNIT_ID>';
    } else if (Platform.isIOS) {
      return '<YOUR_IOS_REWARDED_AD_UNIT_ID>';
    } else {
      // Return null for unsupported platforms (macOS, Windows, Linux, web)
      return null;
    }
  }

  /// Check if the current platform supports ads
  static bool get isSupportedPlatform {
    return Platform.isAndroid || Platform.isIOS;
  }
}

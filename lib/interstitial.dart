import 'package:flutter/material.dart';
import 'package:huawei_ads/huawei_ads.dart' as huawei_ads;

class MyInterstitialAd {
  bool _isHuaweiAdLoaded = false;
  huawei_ads.InterstitialAd? _huaweiAd;
  int _retryCount = 0;
  static const int _maxRetries = 3;

  DateTime? _lastAdShownTime; // Tracks the last ad display time
  final Duration _adCooldown = const Duration(minutes: 2); // Cooldown period

  /// Initialize Huawei Ads SDK and load an interstitial ad.
  Future<void> initializeAds() async {
    debugPrint("Initializing Huawei Ads.");
    try {
      await huawei_ads.HwAds.init();
      _loadHuaweiInterstitialAd();
    } catch (e) {
      debugPrint("Error initializing Huawei Ads: $e");
    }
  }

  /// Load a Huawei Interstitial Ad.
  void _loadHuaweiInterstitialAd() {
    if (_retryCount >= _maxRetries) {
      debugPrint("Max retries reached. Ad won't reload.");
      return;
    }

    _huaweiAd = huawei_ads.InterstitialAd(
      adSlotId: 'e17aamq7x8',
      listener: (huawei_ads.AdEvent event, {int? errorCode}) {
        switch (event) {
          case huawei_ads.AdEvent.loaded:
            _isHuaweiAdLoaded = true;
            _retryCount = 0;
            debugPrint("Huawei Ad loaded successfully.");
            break;

          case huawei_ads.AdEvent.closed:
            _isHuaweiAdLoaded = false;
            debugPrint("Huawei Ad closed. Reloading...");
            _loadHuaweiInterstitialAd();
            break;

          case huawei_ads.AdEvent.failed:
            _retryCount++;
            debugPrint("Huawei Ad failed. Attempt $_retryCount of $_maxRetries.");
            if (_retryCount < _maxRetries) {
              _loadHuaweiInterstitialAd();
            }
            break;

          default:
            break;
        }
      },
    )..loadAd();
  }

  /// Show the Huawei Interstitial Ad if it's loaded and cooldown has passed.
  void showHuaweiAd() {
    final now = DateTime.now();
    if (_lastAdShownTime != null && now.difference(_lastAdShownTime!) < _adCooldown) {
      debugPrint("Ad display skipped due to cooldown.");
      return;
    }

    if (_isHuaweiAdLoaded && _huaweiAd != null) {
      _huaweiAd?.show();
      _lastAdShownTime = now;
      _isHuaweiAdLoaded = false;
      debugPrint("Huawei Ad displayed.");
    } else {
      debugPrint("Huawei Ad not ready.");
    }
  }

  /// Dispose of resources when not needed.
  void dispose() {
    _huaweiAd?.destroy();
    debugPrint("Huawei Ad resources disposed.");
  }
}

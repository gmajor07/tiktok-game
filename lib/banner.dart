import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:huawei_ads/huawei_ads.dart';

class HuaweiBannerAdWidget extends StatefulWidget {
  const HuaweiBannerAdWidget({Key? key}) : super(key: key);

  @override
  _HuaweiBannerAdWidgetState createState() => _HuaweiBannerAdWidgetState();
}

class _HuaweiBannerAdWidgetState extends State<HuaweiBannerAdWidget> {
  late BannerAd _bannerAd;
  bool _isAdLoaded = false;

  @override
  void initState() {
    super.initState();
    _bannerAd = BannerAd(
      adSlotId: 'p5c41lfgsk', // Use your actual ad slot ID in production
      size: BannerAdSize.s320x50,
      listener: (AdEvent event, {int? errorCode}) {
        switch (event) {
          case AdEvent.loaded:
            if (kDebugMode) {
              print('Banner Ad Loaded');
            }
            setState(() {
              _isAdLoaded = true;
            }); // Trigger rebuild to show the ad
            _bannerAd.show();
            break;
          case AdEvent.failed:
            if (kDebugMode) {
              print('Banner Ad Failed to Load: $errorCode');
            }
            break;
          default:
            break;
        }
      },
    )..loadAd();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      width: _isAdLoaded ? _bannerAd.size.width.toDouble() : 0.0,
      height: _isAdLoaded ? _bannerAd.size.height.toDouble() : 0.0,
      child: _isAdLoaded
          ? const Text("Banner Ad loaded")
          : const Text("Ad loading..."),
    );
  }

  @override
  void dispose() {
    _bannerAd.destroy();
    super.dispose();
  }
}

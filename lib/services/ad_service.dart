import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../theme/app_theme.dart';
import 'vip_service.dart';

/// Central AdMob manager wiring all 5 ad formats and automatically disabling
/// every ad the moment the user becomes VIP.
class AdService {
  static final AdService instance = AdService._();
  AdService._();

  // Production AdMob IDs
  static const String appId = 'ca-app-pub-6687779687898901~6585536638';
  static const String appOpenUnitId = 'ca-app-pub-6687779687898901/2348722817';
  static const String bannerUnitId = 'ca-app-pub-6687779687898901/6208076779';
  static const String interstitialUnitId = 'ca-app-pub-6687779687898901/8119924249';
  static const String nativeUnitId = 'ca-app-pub-6687779687898901/2706322178';
  static const String rewardedUnitId = 'ca-app-pub-6687779687898901/9818204632';

  bool _initialized = false;
  AppOpenAd? _appOpenAd;
  InterstitialAd? _interstitialAd;
  RewardedAd? _rewardedAd;

  bool _isShowingAppOpen = false;
  DateTime? _lastInterstitialShown;
  DateTime? _lastAppOpenShown;

  bool get _isMobile => !kIsWeb && (Platform.isIOS || Platform.isAndroid);
  bool get shouldShowAds => _isMobile && !VipService.instance.isVip;

  Future<void> init() async {
    if (_initialized) return;
    _initialized = true;

    VipService.instance.addListener(_onVipStatusChanged);

    if (!shouldShowAds) return;

    try {
      await MobileAds.instance.initialize();
      loadAppOpenAd();
      loadInterstitialAd();
      loadRewardedAd();
    } catch (_) {
      // Ignore initialization errors in non-mobile/test environments.
    }
  }

  void _onVipStatusChanged() {
    if (VipService.instance.isVip) {
      disposeAllPreloadedAds();
    }
  }

  void disposeAllPreloadedAds() {
    _appOpenAd?.dispose();
    _appOpenAd = null;
    _interstitialAd?.dispose();
    _interstitialAd = null;
    _rewardedAd?.dispose();
    _rewardedAd = null;
  }

  // --- App Open Ad ---

  void loadAppOpenAd() {
    if (!shouldShowAds || _appOpenAd != null) return;
    AppOpenAd.load(
      adUnitId: appOpenUnitId,
      request: const AdRequest(),
      adLoadCallback: AppOpenAdLoadCallback(
        onAdLoaded: (ad) {
          if (!shouldShowAds) {
            ad.dispose();
            return;
          }
          _appOpenAd = ad;
        },
        onAdFailedToLoad: (_) {
          _appOpenAd = null;
        },
      ),
    );
  }

  void showAppOpenIfAvailable() {
    if (!shouldShowAds || _isShowingAppOpen) return;
    final now = DateTime.now();
    if (_lastAppOpenShown != null &&
        now.difference(_lastAppOpenShown!) < const Duration(minutes: 2)) {
      return;
    }

    final ad = _appOpenAd;
    if (ad == null) {
      loadAppOpenAd();
      return;
    }

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (_) {
        _isShowingAppOpen = true;
        _lastAppOpenShown = DateTime.now();
      },
      onAdDismissedFullScreenContent: (ad) {
        _isShowingAppOpen = false;
        ad.dispose();
        _appOpenAd = null;
        loadAppOpenAd();
      },
      onAdFailedToShowFullScreenContent: (ad, _) {
        _isShowingAppOpen = false;
        ad.dispose();
        _appOpenAd = null;
        loadAppOpenAd();
      },
    );
    ad.show();
  }

  // --- Interstitial Ad ---

  void loadInterstitialAd() {
    if (!shouldShowAds || _interstitialAd != null) return;
    InterstitialAd.load(
      adUnitId: interstitialUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          if (!shouldShowAds) {
            ad.dispose();
            return;
          }
          _interstitialAd = ad;
        },
        onAdFailedToLoad: (_) {
          _interstitialAd = null;
        },
      ),
    );
  }

  void showInterstitialIfReady() {
    if (!shouldShowAds) return;
    final now = DateTime.now();
    if (_lastInterstitialShown != null &&
        now.difference(_lastInterstitialShown!) < const Duration(seconds: 45)) {
      return;
    }

    final ad = _interstitialAd;
    if (ad == null) {
      loadInterstitialAd();
      return;
    }

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (_) {
        _lastInterstitialShown = DateTime.now();
      },
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _interstitialAd = null;
        loadInterstitialAd();
      },
      onAdFailedToShowFullScreenContent: (ad, _) {
        ad.dispose();
        _interstitialAd = null;
        loadInterstitialAd();
      },
    );
    ad.show();
  }

  // --- Rewarded Ad ---

  void loadRewardedAd() {
    if (!shouldShowAds || _rewardedAd != null) return;
    RewardedAd.load(
      adUnitId: rewardedUnitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          if (!shouldShowAds) {
            ad.dispose();
            return;
          }
          _rewardedAd = ad;
        },
        onAdFailedToLoad: (_) {
          _rewardedAd = null;
        },
      ),
    );
  }

  Future<bool> showRewardedAd({required VoidCallback onRewardEarned}) async {
    if (!shouldShowAds) {
      // VIP users get rewards immediately without watching ads!
      onRewardEarned();
      return true;
    }

    final ad = _rewardedAd;
    if (ad == null) {
      loadRewardedAd();
      return false;
    }

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _rewardedAd = null;
        loadRewardedAd();
      },
      onAdFailedToShowFullScreenContent: (ad, _) {
        ad.dispose();
        _rewardedAd = null;
        loadRewardedAd();
      },
    );

    await ad.show(
      onUserEarnedReward: (_, _) => onRewardEarned(),
    );
    return true;
  }
}

/// Reusable AdMob Banner widget that automatically collapses to zero height
/// when the user is VIP or on non-mobile platforms.
class AdBannerSlot extends StatefulWidget {
  const AdBannerSlot({super.key});

  @override
  State<AdBannerSlot> createState() => _AdBannerSlotState();
}

class _AdBannerSlotState extends State<AdBannerSlot> {
  BannerAd? _bannerAd;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    VipService.instance.addListener(_handleVipChange);
    _loadIfNeeded();
  }

  void _handleVipChange() {
    if (VipService.instance.isVip) {
      _bannerAd?.dispose();
      _bannerAd = null;
      if (mounted) setState(() => _loaded = false);
    }
  }

  void _loadIfNeeded() {
    if (!AdService.instance.shouldShowAds) return;
    _bannerAd = BannerAd(
      adUnitId: AdService.bannerUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) {
          if (mounted && AdService.instance.shouldShowAds) {
            setState(() => _loaded = true);
          }
        },
        onAdFailedToLoad: (ad, _) {
          ad.dispose();
          _bannerAd = null;
        },
      ),
    )..load();
  }

  @override
  void dispose() {
    VipService.instance.removeListener(_handleVipChange);
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!AdService.instance.shouldShowAds || !_loaded || _bannerAd == null) {
      return const SizedBox.shrink();
    }
    return SafeArea(
      top: false,
      child: Container(
        alignment: Alignment.center,
        width: _bannerAd!.size.width.toDouble(),
        height: _bannerAd!.size.height.toDouble(),
        child: AdWidget(ad: _bannerAd!),
      ),
    );
  }
}

/// Reusable AdMob Native Advanced Ad card styled to match the warm notebook theme.
/// Automatically hides itself for VIP users.
class AdNativeCard extends StatefulWidget {
  const AdNativeCard({super.key});

  @override
  State<AdNativeCard> createState() => _AdNativeCardState();
}

class _AdNativeCardState extends State<AdNativeCard> {
  NativeAd? _nativeAd;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    VipService.instance.addListener(_handleVipChange);
    _loadIfNeeded();
  }

  void _handleVipChange() {
    if (VipService.instance.isVip) {
      _nativeAd?.dispose();
      _nativeAd = null;
      if (mounted) setState(() => _loaded = false);
    }
  }

  void _loadIfNeeded() {
    if (!AdService.instance.shouldShowAds) return;
    _nativeAd = NativeAd(
      adUnitId: AdService.nativeUnitId,
      request: const AdRequest(),
      nativeTemplateStyle: NativeTemplateStyle(
        templateType: TemplateType.small,
        mainBackgroundColor: AppColors.paperSurface,
        cornerRadius: 18,
        callToActionTextStyle: NativeTemplateTextStyle(
          textColor: Colors.white,
          backgroundColor: AppColors.accentOrange,
          style: NativeTemplateFontStyle.bold,
          size: 14,
        ),
        primaryTextStyle: NativeTemplateTextStyle(
          textColor: AppColors.ink,
          style: NativeTemplateFontStyle.bold,
          size: 14,
        ),
        secondaryTextStyle: NativeTemplateTextStyle(
          textColor: AppColors.inkMuted,
          size: 12,
        ),
      ),
      listener: NativeAdListener(
        onAdLoaded: (_) {
          if (mounted && AdService.instance.shouldShowAds) {
            setState(() => _loaded = true);
          }
        },
        onAdFailedToLoad: (ad, _) {
          ad.dispose();
          _nativeAd = null;
        },
      ),
    )..load();
  }

  @override
  void dispose() {
    VipService.instance.removeListener(_handleVipChange);
    _nativeAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!AdService.instance.shouldShowAds || !_loaded || _nativeAd == null) {
      return const SizedBox.shrink();
    }
    return Container(
      height: 108,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.paperSurface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border, width: 1.5),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: AdWidget(ad: _nativeAd!),
      ),
    );
  }
}

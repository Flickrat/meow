// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'Draw Cat Sound: Music Meow';

  @override
  String get studioSubtitle => 'म्याऊं म्यूज़िक स्टूडियो';

  @override
  String get tabDrawCat => 'बिल्ली बनाएं';

  @override
  String get tabLibrary => 'मेरी लाइब्रेरी';

  @override
  String get tabSettings => 'सेटिंग्स';

  @override
  String get freeDrawBadge => 'FREE DRAW';

  @override
  String get heroTitle => 'गाने वाली बिल्ली बनाएं!';

  @override
  String get heroSubtitle => '20 cat voices • 11 scales • Beats & multi-frames';

  @override
  String get startDrawing => 'ड्राइंग शुरू करें';

  @override
  String catTemplates(int count) {
    return 'Cat Templates ($count)';
  }

  @override
  String get tapToPlayRemix => 'Tap to play & remix';

  @override
  String get searchTemplatesHint =>
      'Search cat templates (e.g. pizza, yarn, sleepy)...';

  @override
  String get myCatLibrary => 'My Cat Library';

  @override
  String get newSong => 'New';

  @override
  String get noSavedSongsTitle => 'No saved cat songs yet!';

  @override
  String get noSavedSongsBody =>
      'Draw a cat or remix any template and tap the bookmark icon to save it here.';

  @override
  String get createFirstSong => 'Create First Cat Song';

  @override
  String get play => 'चलाएं';

  @override
  String get stop => 'रोकें';

  @override
  String get beats => 'Beats';

  @override
  String get brush => 'Brush';

  @override
  String get line => 'Line';

  @override
  String get eraser => 'Eraser';

  @override
  String get save => 'सहेजें';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get saveCatSong => 'Save Cat Song';

  @override
  String get songTitle => 'Song Title';

  @override
  String savedToLibrary(String title) {
    return 'Saved \"$title\" to My Library!';
  }

  @override
  String get canvasHintTitle => 'Draw a cat to make music!';

  @override
  String get canvasHintSubtitle => 'Higher lines = higher meow pitch';

  @override
  String get settings => 'Settings';

  @override
  String get language => 'भाषा';

  @override
  String get systemDefault => 'System Default';

  @override
  String get useRealCatSamples => 'Use Real Cat Sound Samples';

  @override
  String get useRealCatSamplesDesc =>
      'Play pitch-shifted WAV cat & OIIA samples instead of melodic synth';

  @override
  String get showCanvasGrid => 'Show Canvas Grid';

  @override
  String get showCanvasGridDesc => 'Display notebook pitch & beat grid lines';

  @override
  String get hapticFeedback => 'Haptic Feedback';

  @override
  String get hapticFeedbackDesc => 'Tactile clicks when picking cats and tools';

  @override
  String get defaultPlayheadCat => 'Default Playhead Cat Sticker';

  @override
  String get howToPlayTutorial => 'How to Play Tutorial';

  @override
  String get gotIt => 'Got it!';

  @override
  String get rateUsTitle => 'क्या आपको Draw Cat Sound पसंद है?';

  @override
  String get rateUsBody =>
      'If you love making cat music, would you mind taking a moment to rate us on the App Store?';

  @override
  String get rateUsButton => 'App Store पर रेट करें';

  @override
  String get notNow => 'Not Now';

  @override
  String get rateAppSetting => 'Rate Draw Cat Sound';

  @override
  String get rateAppSettingDesc => 'Support us with a review on the App Store';

  @override
  String get vipTitle => 'VIP Meow Pass';

  @override
  String get vipBadge => 'VIP';

  @override
  String get vipActive => 'VIP Active — Ads Removed';

  @override
  String get vipUpgradeBannerTitle => 'VIP बनें — सभी विज्ञापन हटाएं!';

  @override
  String get vipUpgradeBannerDesc =>
      'Unlock ad-free studio, all cats & unlimited creativity';

  @override
  String get vipHeadline => 'विज्ञापन-मुक्त म्याऊं स्टूडियो';

  @override
  String get vipSubheadline =>
      'Create, remix, and jam with every cat voice without interruptions.';

  @override
  String get vipFeatureNoAds =>
      '100% Ad-Free Experience (No Banners, Popups, or App Open Ads)';

  @override
  String get vipFeatureAllCats =>
      'All 20 Singing Cat Voices & Real Meow Samples';

  @override
  String get vipFeatureAllTemplates =>
      'All 37 Cat Templates, 15 Backgrounds & 10 Playhead Cats';

  @override
  String get vipFeatureUnlimited =>
      'Unlimited Multi-Frame Songs & Accompaniment Beats';

  @override
  String get vipWeeklyPlan => 'Weekly VIP Subscription';

  @override
  String vipWeeklyPrice(String price) {
    return '$price / week';
  }

  @override
  String vipSubscribeButton(String price) {
    return 'Continue — $price/week';
  }

  @override
  String get vipRestorePurchases => 'खरीदारी पुनर्स्थापित करें';

  @override
  String get vipLegalNote =>
      'Payment will be charged to your Apple ID account at confirmation of purchase. Subscription automatically renews unless canceled at least 24 hours before the end of the current period. Manage or cancel anytime in Account Settings.';

  @override
  String get termsOfUse => 'Terms of Use';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get watchAdToUnlock => 'Watch Short Ad';

  @override
  String get rewardEarned => 'Meow! Reward unlocked for this session!';

  @override
  String get purchaseRestored => 'VIP purchases restored! Ads are now removed.';

  @override
  String get purchaseSuccess => 'Welcome to VIP! All ads have been removed.';

  @override
  String get purchaseFailed =>
      'Purchase could not be completed. Please try again.';

  @override
  String get attPrompt =>
      'This identifier will be used to deliver personalized ads to you.';
}

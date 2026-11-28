// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Filipino Pilipino (`fil`).
class AppLocalizationsFil extends AppLocalizations {
  AppLocalizationsFil([String locale = 'fil']) : super(locale);

  @override
  String get appTitle => 'Draw Cat Sound: Music Meow';

  @override
  String get studioSubtitle => 'Meow Music Studio';

  @override
  String get tabDrawCat => 'Gumuhit ng Pusa';

  @override
  String get tabLibrary => 'Aking Library';

  @override
  String get tabSettings => 'Mga Setting';

  @override
  String get freeDrawBadge => 'FREE DRAW';

  @override
  String get heroTitle => 'Gumuhit ng Kumakantang Pusa!';

  @override
  String get heroSubtitle => '20 cat voices • 11 scales • Beats & multi-frames';

  @override
  String get startDrawing => 'Magsimulang Gumuhit';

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
  String get play => 'I-play';

  @override
  String get stop => 'Ihinto';

  @override
  String get beats => 'Beats';

  @override
  String get brush => 'Brush';

  @override
  String get line => 'Line';

  @override
  String get eraser => 'Eraser';

  @override
  String get save => 'I-save';

  @override
  String get cancel => 'Kanselahin';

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
  String get language => 'Wika';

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
  String get rateUsTitle => 'Nag-eenjoy sa Draw Cat Sound?';

  @override
  String get rateUsBody =>
      'If you love making cat music, would you mind taking a moment to rate us on the App Store?';

  @override
  String get rateUsButton => 'I-rate sa App Store';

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
  String get vipUpgradeBannerTitle => 'Mag-VIP — Alisin ang Mga Ad!';

  @override
  String get vipUpgradeBannerDesc =>
      'Unlock ad-free studio, all cats & unlimited creativity';

  @override
  String get vipHeadline => 'I-unlock ang Ad-Free Meow Studio';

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
  String get vipRestorePurchases => 'Ibalik ang Mga Binili';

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

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fil.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fil'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('ms'),
    Locale('pt'),
    Locale('ru'),
    Locale('th'),
    Locale('tr'),
    Locale('vi'),
    Locale('zh'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Draw Cat Sound: Music Meow'**
  String get appTitle;

  /// No description provided for @studioSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Meow Music Studio'**
  String get studioSubtitle;

  /// No description provided for @tabDrawCat.
  ///
  /// In en, this message translates to:
  /// **'Draw Cat'**
  String get tabDrawCat;

  /// No description provided for @tabLibrary.
  ///
  /// In en, this message translates to:
  /// **'My Library'**
  String get tabLibrary;

  /// No description provided for @tabSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get tabSettings;

  /// No description provided for @freeDrawBadge.
  ///
  /// In en, this message translates to:
  /// **'FREE DRAW'**
  String get freeDrawBadge;

  /// No description provided for @heroTitle.
  ///
  /// In en, this message translates to:
  /// **'Draw a Singing Cat!'**
  String get heroTitle;

  /// No description provided for @heroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'20 cat voices • 11 scales • Beats & multi-frames'**
  String get heroSubtitle;

  /// No description provided for @startDrawing.
  ///
  /// In en, this message translates to:
  /// **'Start Drawing'**
  String get startDrawing;

  /// No description provided for @catTemplates.
  ///
  /// In en, this message translates to:
  /// **'Cat Templates ({count})'**
  String catTemplates(int count);

  /// No description provided for @tapToPlayRemix.
  ///
  /// In en, this message translates to:
  /// **'Tap to play & remix'**
  String get tapToPlayRemix;

  /// No description provided for @searchTemplatesHint.
  ///
  /// In en, this message translates to:
  /// **'Search cat templates (e.g. pizza, yarn, sleepy)...'**
  String get searchTemplatesHint;

  /// No description provided for @myCatLibrary.
  ///
  /// In en, this message translates to:
  /// **'My Cat Library'**
  String get myCatLibrary;

  /// No description provided for @newSong.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get newSong;

  /// No description provided for @noSavedSongsTitle.
  ///
  /// In en, this message translates to:
  /// **'No saved cat songs yet!'**
  String get noSavedSongsTitle;

  /// No description provided for @noSavedSongsBody.
  ///
  /// In en, this message translates to:
  /// **'Draw a cat or remix any template and tap the bookmark icon to save it here.'**
  String get noSavedSongsBody;

  /// No description provided for @createFirstSong.
  ///
  /// In en, this message translates to:
  /// **'Create First Cat Song'**
  String get createFirstSong;

  /// No description provided for @play.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get play;

  /// No description provided for @stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stop;

  /// No description provided for @beats.
  ///
  /// In en, this message translates to:
  /// **'Beats'**
  String get beats;

  /// No description provided for @brush.
  ///
  /// In en, this message translates to:
  /// **'Brush'**
  String get brush;

  /// No description provided for @line.
  ///
  /// In en, this message translates to:
  /// **'Line'**
  String get line;

  /// No description provided for @eraser.
  ///
  /// In en, this message translates to:
  /// **'Eraser'**
  String get eraser;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @saveCatSong.
  ///
  /// In en, this message translates to:
  /// **'Save Cat Song'**
  String get saveCatSong;

  /// No description provided for @songTitle.
  ///
  /// In en, this message translates to:
  /// **'Song Title'**
  String get songTitle;

  /// No description provided for @savedToLibrary.
  ///
  /// In en, this message translates to:
  /// **'Saved \"{title}\" to My Library!'**
  String savedToLibrary(String title);

  /// No description provided for @canvasHintTitle.
  ///
  /// In en, this message translates to:
  /// **'Draw a cat to make music!'**
  String get canvasHintTitle;

  /// No description provided for @canvasHintSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Higher lines = higher meow pitch'**
  String get canvasHintSubtitle;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @systemDefault.
  ///
  /// In en, this message translates to:
  /// **'System Default'**
  String get systemDefault;

  /// No description provided for @useRealCatSamples.
  ///
  /// In en, this message translates to:
  /// **'Use Real Cat Sound Samples'**
  String get useRealCatSamples;

  /// No description provided for @useRealCatSamplesDesc.
  ///
  /// In en, this message translates to:
  /// **'Play pitch-shifted WAV cat & OIIA samples instead of melodic synth'**
  String get useRealCatSamplesDesc;

  /// No description provided for @showCanvasGrid.
  ///
  /// In en, this message translates to:
  /// **'Show Canvas Grid'**
  String get showCanvasGrid;

  /// No description provided for @showCanvasGridDesc.
  ///
  /// In en, this message translates to:
  /// **'Display notebook pitch & beat grid lines'**
  String get showCanvasGridDesc;

  /// No description provided for @hapticFeedback.
  ///
  /// In en, this message translates to:
  /// **'Haptic Feedback'**
  String get hapticFeedback;

  /// No description provided for @hapticFeedbackDesc.
  ///
  /// In en, this message translates to:
  /// **'Tactile clicks when picking cats and tools'**
  String get hapticFeedbackDesc;

  /// No description provided for @defaultPlayheadCat.
  ///
  /// In en, this message translates to:
  /// **'Default Playhead Cat Sticker'**
  String get defaultPlayheadCat;

  /// No description provided for @howToPlayTutorial.
  ///
  /// In en, this message translates to:
  /// **'How to Play Tutorial'**
  String get howToPlayTutorial;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it!'**
  String get gotIt;

  /// No description provided for @rateUsTitle.
  ///
  /// In en, this message translates to:
  /// **'Enjoying Draw Cat Sound?'**
  String get rateUsTitle;

  /// No description provided for @rateUsBody.
  ///
  /// In en, this message translates to:
  /// **'If you love making cat music, would you mind taking a moment to rate us on the App Store?'**
  String get rateUsBody;

  /// No description provided for @rateUsButton.
  ///
  /// In en, this message translates to:
  /// **'Rate on App Store'**
  String get rateUsButton;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not Now'**
  String get notNow;

  /// No description provided for @rateAppSetting.
  ///
  /// In en, this message translates to:
  /// **'Rate Draw Cat Sound'**
  String get rateAppSetting;

  /// No description provided for @rateAppSettingDesc.
  ///
  /// In en, this message translates to:
  /// **'Support us with a review on the App Store'**
  String get rateAppSettingDesc;

  /// No description provided for @vipTitle.
  ///
  /// In en, this message translates to:
  /// **'VIP Meow Pass'**
  String get vipTitle;

  /// No description provided for @vipBadge.
  ///
  /// In en, this message translates to:
  /// **'VIP'**
  String get vipBadge;

  /// No description provided for @vipActive.
  ///
  /// In en, this message translates to:
  /// **'VIP Active — Ads Removed'**
  String get vipActive;

  /// No description provided for @vipUpgradeBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Go VIP — Remove All Ads!'**
  String get vipUpgradeBannerTitle;

  /// No description provided for @vipUpgradeBannerDesc.
  ///
  /// In en, this message translates to:
  /// **'Unlock ad-free studio, all cats & unlimited creativity'**
  String get vipUpgradeBannerDesc;

  /// No description provided for @vipHeadline.
  ///
  /// In en, this message translates to:
  /// **'Unlock Ad-Free Meow Studio'**
  String get vipHeadline;

  /// No description provided for @vipSubheadline.
  ///
  /// In en, this message translates to:
  /// **'Create, remix, and jam with every cat voice without interruptions.'**
  String get vipSubheadline;

  /// No description provided for @vipFeatureNoAds.
  ///
  /// In en, this message translates to:
  /// **'100% Ad-Free Experience (No Banners, Popups, or App Open Ads)'**
  String get vipFeatureNoAds;

  /// No description provided for @vipFeatureAllCats.
  ///
  /// In en, this message translates to:
  /// **'All 20 Singing Cat Voices & Real Meow Samples'**
  String get vipFeatureAllCats;

  /// No description provided for @vipFeatureAllTemplates.
  ///
  /// In en, this message translates to:
  /// **'All 37 Cat Templates, 15 Backgrounds & 10 Playhead Cats'**
  String get vipFeatureAllTemplates;

  /// No description provided for @vipFeatureUnlimited.
  ///
  /// In en, this message translates to:
  /// **'Unlimited Multi-Frame Songs & Accompaniment Beats'**
  String get vipFeatureUnlimited;

  /// No description provided for @vipWeeklyPlan.
  ///
  /// In en, this message translates to:
  /// **'Weekly VIP Subscription'**
  String get vipWeeklyPlan;

  /// No description provided for @vipWeeklyPrice.
  ///
  /// In en, this message translates to:
  /// **'{price} / week'**
  String vipWeeklyPrice(String price);

  /// No description provided for @vipSubscribeButton.
  ///
  /// In en, this message translates to:
  /// **'Continue — {price}/week'**
  String vipSubscribeButton(String price);

  /// No description provided for @vipRestorePurchases.
  ///
  /// In en, this message translates to:
  /// **'Restore Purchases'**
  String get vipRestorePurchases;

  /// No description provided for @vipLegalNote.
  ///
  /// In en, this message translates to:
  /// **'Payment will be charged to your Apple ID account at confirmation of purchase. Subscription automatically renews unless canceled at least 24 hours before the end of the current period. Manage or cancel anytime in Account Settings.'**
  String get vipLegalNote;

  /// No description provided for @termsOfUse.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get termsOfUse;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @watchAdToUnlock.
  ///
  /// In en, this message translates to:
  /// **'Watch Short Ad'**
  String get watchAdToUnlock;

  /// No description provided for @rewardEarned.
  ///
  /// In en, this message translates to:
  /// **'Meow! Reward unlocked for this session!'**
  String get rewardEarned;

  /// No description provided for @purchaseRestored.
  ///
  /// In en, this message translates to:
  /// **'VIP purchases restored! Ads are now removed.'**
  String get purchaseRestored;

  /// No description provided for @purchaseSuccess.
  ///
  /// In en, this message translates to:
  /// **'Welcome to VIP! All ads have been removed.'**
  String get purchaseSuccess;

  /// No description provided for @purchaseFailed.
  ///
  /// In en, this message translates to:
  /// **'Purchase could not be completed. Please try again.'**
  String get purchaseFailed;

  /// No description provided for @attPrompt.
  ///
  /// In en, this message translates to:
  /// **'This identifier will be used to deliver personalized ads to you.'**
  String get attPrompt;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'de',
    'en',
    'es',
    'fil',
    'fr',
    'hi',
    'id',
    'it',
    'ja',
    'ko',
    'ms',
    'pt',
    'ru',
    'th',
    'tr',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fil':
      return AppLocalizationsFil();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'ms':
      return AppLocalizationsMs();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}

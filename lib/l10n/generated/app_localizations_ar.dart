// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Draw Cat Sound: Music Meow';

  @override
  String get studioSubtitle => 'استوديو موسيقى المواء';

  @override
  String get tabDrawCat => 'ارسم قطة';

  @override
  String get tabLibrary => 'مكتبتي';

  @override
  String get tabSettings => 'الإعدادات';

  @override
  String get freeDrawBadge => 'رسم حر';

  @override
  String get heroTitle => 'ارسم قطة مغنية!';

  @override
  String get heroSubtitle => '20 صوت قطة • 11 سلم موسيقي • إيقاعات';

  @override
  String get startDrawing => 'ابدأ الرسم';

  @override
  String catTemplates(int count) {
    return 'قوالب القطط ($count)';
  }

  @override
  String get tapToPlayRemix => 'اضغط للتشغيل والتعديل';

  @override
  String get searchTemplatesHint => 'ابحث في قوالب القطط...';

  @override
  String get myCatLibrary => 'مكتبة أغاني القطط';

  @override
  String get newSong => 'جديد';

  @override
  String get noSavedSongsTitle => 'لا توجد أغانٍ محفوظة بعد!';

  @override
  String get noSavedSongsBody => 'ارسم قطة أو عدّل أي قالب واضغط حفظ.';

  @override
  String get createFirstSong => 'أنشئ أول أغنية';

  @override
  String get play => 'تشغيل';

  @override
  String get stop => 'إيقاف';

  @override
  String get beats => 'إيقاعات';

  @override
  String get brush => 'فرشاة';

  @override
  String get line => 'خط';

  @override
  String get eraser => 'ممحاة';

  @override
  String get save => 'حفظ';

  @override
  String get cancel => 'إلغاء';

  @override
  String get saveCatSong => 'حفظ أغنية القطة';

  @override
  String get songTitle => 'عنوان الأغنية';

  @override
  String savedToLibrary(String title) {
    return 'تم حفظ \"$title\" في مكتبتي!';
  }

  @override
  String get canvasHintTitle => 'ارسم قطة لتصنع موسيقى!';

  @override
  String get canvasHintSubtitle => 'الخطوط الأعلى = نغمة مواء أعلى';

  @override
  String get settings => 'الإعدادات';

  @override
  String get language => 'اللغة';

  @override
  String get systemDefault => 'لغة النظام';

  @override
  String get useRealCatSamples => 'استخدام أصوات قطط حقيقية';

  @override
  String get useRealCatSamplesDesc => 'تشغيل عينات WAV حقيقية للقطط و OIIA';

  @override
  String get showCanvasGrid => 'إظهار الشبكة';

  @override
  String get showCanvasGridDesc => 'عرض خطوط النغمات والإيقاع';

  @override
  String get hapticFeedback => 'الاهتزاز التفاعلي';

  @override
  String get hapticFeedbackDesc => 'نقرات لمسية عند اختيار القطط والأدوات';

  @override
  String get defaultPlayheadCat => 'ملصق القطة الافتراضي';

  @override
  String get howToPlayTutorial => 'دليل اللعب';

  @override
  String get gotIt => 'حسناً!';

  @override
  String get rateUsTitle => 'هل تستمتع بـ Draw Cat Sound؟';

  @override
  String get rateUsBody =>
      'إذا كنت تحب صنع موسيقى القطط، يرجى تقييمنا على App Store!';

  @override
  String get rateUsButton => 'تقييم على App Store';

  @override
  String get notNow => 'ليس الآن';

  @override
  String get rateAppSetting => 'تقييم التطبيق';

  @override
  String get rateAppSettingDesc => 'ادعمنا بتقييم على App Store';

  @override
  String get vipTitle => 'عضوية VIP مياو';

  @override
  String get vipBadge => 'VIP';

  @override
  String get vipActive => 'VIP نشط — بدون إعلانات';

  @override
  String get vipUpgradeBannerTitle => 'اشترك في VIP — أزل كل الإعلانات!';

  @override
  String get vipUpgradeBannerDesc => 'استوديو بلا إعلانات وكل أصوات القطط';

  @override
  String get vipHeadline => 'افتح استوديو المواء بدون إعلانات';

  @override
  String get vipSubheadline => 'ارسم واعزف بكل أصوات القطط دون أي انقطاع.';

  @override
  String get vipFeatureNoAds => 'تجربة خالية من الإعلانات 100%';

  @override
  String get vipFeatureAllCats => 'جميع أصوات القطط الـ 20 والعينات الحقيقية';

  @override
  String get vipFeatureAllTemplates => '37 قالباً و15 خلفية و10 ملصقات قطط';

  @override
  String get vipFeatureUnlimited => 'أغانٍ متعددة الإطارات وإيقاعات غير محدودة';

  @override
  String get vipWeeklyPlan => 'اشتراك VIP أسبوعي';

  @override
  String vipWeeklyPrice(String price) {
    return '$price / أسبوع';
  }

  @override
  String vipSubscribeButton(String price) {
    return 'متابعة — $price/أسبوع';
  }

  @override
  String get vipRestorePurchases => 'استعادة المشتريات';

  @override
  String get vipLegalNote =>
      'سيتم خصم المبلغ من حساب Apple ID عند التأكيد. يتجدد الاشتراك تلقائياً ما لم يتم إلغاؤه قبل 24 ساعة من نهاية الفترة.';

  @override
  String get termsOfUse => 'شروط الاستخدام';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get watchAdToUnlock => 'شاهد إعلاناً قصيراً';

  @override
  String get rewardEarned => 'مياو! تم فتح المكافأة لهذه الجلسة!';

  @override
  String get purchaseRestored => 'تمت استعادة VIP وإزالة الإعلانات!';

  @override
  String get purchaseSuccess => 'مرحباً بك في VIP! تمت إزالة جميع الإعلانات.';

  @override
  String get purchaseFailed => 'تعذر إتمام الشراء. حاول مرة أخرى.';

  @override
  String get attPrompt => 'سيتم استخدام هذا المعرّف لتقديم إعلانات مخصصة لك.';
}

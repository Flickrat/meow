// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Draw Cat Sound: Music Meow';

  @override
  String get studioSubtitle => 'Miyav Müzik Stüdyosu';

  @override
  String get tabDrawCat => 'Kedi Çiz';

  @override
  String get tabLibrary => 'Kitaplığım';

  @override
  String get tabSettings => 'Ayarlar';

  @override
  String get freeDrawBadge => 'SERBEST ÇİZİM';

  @override
  String get heroTitle => 'Şarkı Söyleyen Kedi Çiz!';

  @override
  String get heroSubtitle => '20 kedi sesi • 11 gam • Ritimler ve kareler';

  @override
  String get startDrawing => 'Çizmeye Başla';

  @override
  String catTemplates(int count) {
    return 'Kedi Şablonları ($count)';
  }

  @override
  String get tapToPlayRemix => 'Çalmak ve düzenlemek için dokun';

  @override
  String get searchTemplatesHint => 'Kedi şablonu ara...';

  @override
  String get myCatLibrary => 'Kedi Müzik Kitaplığım';

  @override
  String get newSong => 'Yeni';

  @override
  String get noSavedSongsTitle => 'Henüz kayıtlı şarkı yok!';

  @override
  String get noSavedSongsBody => 'Bir kedi çiz veya şablonu düzenleyip kaydet.';

  @override
  String get createFirstSong => 'İlk Şarkını Oluştur';

  @override
  String get play => 'Çal';

  @override
  String get stop => 'Durdur';

  @override
  String get beats => 'Ritim';

  @override
  String get brush => 'Fırça';

  @override
  String get line => 'Çizgi';

  @override
  String get eraser => 'Silgi';

  @override
  String get save => 'Kaydet';

  @override
  String get cancel => 'İptal';

  @override
  String get saveCatSong => 'Kedi Şarkısını Kaydet';

  @override
  String get songTitle => 'Şarkı Adı';

  @override
  String savedToLibrary(String title) {
    return '\"$title\" kitaplığa kaydedildi!';
  }

  @override
  String get canvasHintTitle => 'Müzik yapmak için kedi çiz!';

  @override
  String get canvasHintSubtitle => 'Yukarıdaki çizgiler = daha ince miyav';

  @override
  String get settings => 'Ayarlar';

  @override
  String get language => 'Dil';

  @override
  String get systemDefault => 'Sistem Varsayılanı';

  @override
  String get useRealCatSamples => 'Gerçek Kedi Sesleri Kullan';

  @override
  String get useRealCatSamplesDesc => 'Gerçek WAV kedi ve OIIA seslerini çal';

  @override
  String get showCanvasGrid => 'Izgarayı Göster';

  @override
  String get showCanvasGridDesc => 'Nota ve ritim kılavuz çizgilerini göster';

  @override
  String get hapticFeedback => 'Dokunsal Geri Bildirim';

  @override
  String get hapticFeedbackDesc => 'Kedi ve araç seçerken hafif titreşim';

  @override
  String get defaultPlayheadCat => 'Varsayılan Çalma Kedisi';

  @override
  String get howToPlayTutorial => 'Nasıl Oynanır?';

  @override
  String get gotIt => 'Anladım!';

  @override
  String get rateUsTitle => 'Draw Cat Sound hoşuna gitti mi?';

  @override
  String get rateUsBody =>
      'Kedi müziği yapmayı seviyorsan App Store\'da bizi değerlendirir misin?';

  @override
  String get rateUsButton => 'App Store\'da Puanla';

  @override
  String get notNow => 'Şimdi Değil';

  @override
  String get rateAppSetting => 'Uygulamayı Değerlendir';

  @override
  String get rateAppSettingDesc => 'App Store yorumunla bize destek ol';

  @override
  String get vipTitle => 'VIP Miyav Pass';

  @override
  String get vipBadge => 'VIP';

  @override
  String get vipActive => 'VIP Aktif — Reklamsız';

  @override
  String get vipUpgradeBannerTitle => 'VIP Ol — Reklamları Kaldır!';

  @override
  String get vipUpgradeBannerDesc => 'Reklamsız stüdyo ve tüm kedi sesleri';

  @override
  String get vipHeadline => 'Reklamsız Miyav Stüdyosunu Aç';

  @override
  String get vipSubheadline => 'Tüm kedi sesleriyle kesintisiz müzik üret.';

  @override
  String get vipFeatureNoAds => '%100 Reklamsız Deneyim';

  @override
  String get vipFeatureAllCats => 'Tüm 20 Kedi Sesi ve Gerçek Örnekler';

  @override
  String get vipFeatureAllTemplates => '37 Şablon, 15 Arka Plan ve 10 Çıkartma';

  @override
  String get vipFeatureUnlimited => 'Sınırsız Çoklu Kare ve Ritimler';

  @override
  String get vipWeeklyPlan => 'Haftalık VIP Abonelik';

  @override
  String vipWeeklyPrice(String price) {
    return '$price / hafta';
  }

  @override
  String vipSubscribeButton(String price) {
    return 'Devam Et — $price/hafta';
  }

  @override
  String get vipRestorePurchases => 'Satın Alımları Geri Yükle';

  @override
  String get vipLegalNote =>
      'Ödeme onaylandığında Apple ID hesabınızdan tahsil edilir. Dönem bitiminden 24 saat önce iptal edilmezse otomatik yenilenir.';

  @override
  String get termsOfUse => 'Kullanım Koşulları';

  @override
  String get privacyPolicy => 'Gizlilik Politikası';

  @override
  String get watchAdToUnlock => 'Kısa Reklam İzle';

  @override
  String get rewardEarned => 'Miyav! Ödül bu oturum için açıldı!';

  @override
  String get purchaseRestored => 'VIP geri yüklendi! Reklamlar kaldırıldı.';

  @override
  String get purchaseSuccess => 'VIP\'ye hoş geldin! Tüm reklamlar kaldırıldı.';

  @override
  String get purchaseFailed => 'Satın alma tamamlanamadı. Lütfen tekrar dene.';

  @override
  String get attPrompt =>
      'Bu tanımlayıcı size kişiselleştirilmiş reklamlar sunmak için kullanılacaktır.';
}

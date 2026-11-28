// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Draw Cat Sound: Music Meow';

  @override
  String get studioSubtitle => 'Studio Musik Meong';

  @override
  String get tabDrawCat => 'Gambar Kucing';

  @override
  String get tabLibrary => 'Pustaka Saya';

  @override
  String get tabSettings => 'Pengaturan';

  @override
  String get freeDrawBadge => 'GAMBAR BEBAS';

  @override
  String get heroTitle => 'Gambar Kucing Bernyanyi!';

  @override
  String get heroSubtitle =>
      '20 suara kucing • 11 tangga nada • Beat & multi-frame';

  @override
  String get startDrawing => 'Mulai Menggambar';

  @override
  String catTemplates(int count) {
    return 'Templat Kucing ($count)';
  }

  @override
  String get tapToPlayRemix => 'Ketuk untuk main & remix';

  @override
  String get searchTemplatesHint => 'Cari templat kucing...';

  @override
  String get myCatLibrary => 'Pustaka Lagu Kucing';

  @override
  String get newSong => 'Baru';

  @override
  String get noSavedSongsTitle => 'Belum ada lagu tersimpan!';

  @override
  String get noSavedSongsBody =>
      'Gambar kucing atau remix templat lalu simpan di sini.';

  @override
  String get createFirstSong => 'Buat Lagu Pertama';

  @override
  String get play => 'Putar';

  @override
  String get stop => 'Berhenti';

  @override
  String get beats => 'Beat';

  @override
  String get brush => 'Kuas';

  @override
  String get line => 'Garis';

  @override
  String get eraser => 'Penghapus';

  @override
  String get save => 'Simpan';

  @override
  String get cancel => 'Batal';

  @override
  String get saveCatSong => 'Simpan Lagu Kucing';

  @override
  String get songTitle => 'Judul Lagu';

  @override
  String savedToLibrary(String title) {
    return '\"$title\" disimpan ke Pustaka!';
  }

  @override
  String get canvasHintTitle => 'Gambar kucing untuk membuat musik!';

  @override
  String get canvasHintSubtitle =>
      'Garis lebih tinggi = nada meong lebih tinggi';

  @override
  String get settings => 'Pengaturan';

  @override
  String get language => 'Bahasa';

  @override
  String get systemDefault => 'Default Sistem';

  @override
  String get useRealCatSamples => 'Gunakan Suara Kucing Asli';

  @override
  String get useRealCatSamplesDesc => 'Putar sampel WAV kucing & OIIA asli';

  @override
  String get showCanvasGrid => 'Tampilkan Grid Kanvas';

  @override
  String get showCanvasGridDesc => 'Tampilkan garis panduan nada & ketukan';

  @override
  String get hapticFeedback => 'Getaran Haptik';

  @override
  String get hapticFeedbackDesc => 'Sensasi klik saat memilih kucing & alat';

  @override
  String get defaultPlayheadCat => 'Stiker Kucing Playhead';

  @override
  String get howToPlayTutorial => 'Tutorial Cara Bermain';

  @override
  String get gotIt => 'Mengerti!';

  @override
  String get rateUsTitle => 'Suka Draw Cat Sound?';

  @override
  String get rateUsBody =>
      'Jika kamu suka membuat musik kucing, beri kami rating di App Store ya!';

  @override
  String get rateUsButton => 'Beri Rating di App Store';

  @override
  String get notNow => 'Nanti Saja';

  @override
  String get rateAppSetting => 'Beri Rating Draw Cat Sound';

  @override
  String get rateAppSettingDesc => 'Dukung kami dengan ulasan di App Store';

  @override
  String get vipTitle => 'VIP Meow Pass';

  @override
  String get vipBadge => 'VIP';

  @override
  String get vipActive => 'VIP Aktif — Bebas Iklan';

  @override
  String get vipUpgradeBannerTitle => 'Jadi VIP — Hapus Semua Iklan!';

  @override
  String get vipUpgradeBannerDesc => 'Studio bebas iklan & semua suara kucing';

  @override
  String get vipHeadline => 'Buka Studio Meong Bebas Iklan';

  @override
  String get vipSubheadline =>
      'Gambar dan mainkan semua suara kucing tanpa gangguan.';

  @override
  String get vipFeatureNoAds => '100% Bebas Iklan';

  @override
  String get vipFeatureAllCats => 'Semua 20 Suara Kucing & Sampel Asli';

  @override
  String get vipFeatureAllTemplates =>
      '37 Templat, 15 Latar & 10 Stiker Kucing';

  @override
  String get vipFeatureUnlimited => 'Lagu Multi-Frame & Beat Tanpa Batas';

  @override
  String get vipWeeklyPlan => 'Langganan VIP Mingguan';

  @override
  String vipWeeklyPrice(String price) {
    return '$price / minggu';
  }

  @override
  String vipSubscribeButton(String price) {
    return 'Lanjutkan — $price/minggu';
  }

  @override
  String get vipRestorePurchases => 'Pulihkan Pembelian';

  @override
  String get vipLegalNote =>
      'Pembayaran ditagih ke akun Apple ID Anda saat konfirmasi. Diperpanjang otomatis kecuali dibatalkan 24 jam sebelum akhir periode.';

  @override
  String get termsOfUse => 'Ketentuan Penggunaan';

  @override
  String get privacyPolicy => 'Kebijakan Privasi';

  @override
  String get watchAdToUnlock => 'Tonton Iklan Singkat';

  @override
  String get rewardEarned => 'Meong! Hadiah terbuka untuk sesi ini!';

  @override
  String get purchaseRestored => 'VIP dipulihkan! Semua iklan dihapus.';

  @override
  String get purchaseSuccess =>
      'Selamat datang VIP! Semua iklan telah dihapus.';

  @override
  String get purchaseFailed => 'Pembelian gagal. Silakan coba lagi.';

  @override
  String get attPrompt =>
      'Pengenal ini akan digunakan untuk menampilkan iklan yang dipersonalisasi.';
}

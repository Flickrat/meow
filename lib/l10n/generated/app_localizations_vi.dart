// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Draw Cat Sound: Music Meow';

  @override
  String get studioSubtitle => 'Phòng Nhạc Mèo Meo';

  @override
  String get tabDrawCat => 'Vẽ Mèo';

  @override
  String get tabLibrary => 'Thư Viện';

  @override
  String get tabSettings => 'Cài Đặt';

  @override
  String get freeDrawBadge => 'VẼ TỰ DO';

  @override
  String get heroTitle => 'Vẽ Mèo Hát Nhạc!';

  @override
  String get heroSubtitle =>
      '20 giọng mèo • 11 âm giai • Nhịp điệu & nhiều khung';

  @override
  String get startDrawing => 'Bắt Đầu Vẽ';

  @override
  String catTemplates(int count) {
    return 'Mẫu Mèo ($count)';
  }

  @override
  String get tapToPlayRemix => 'Chạm để phát & phối lại';

  @override
  String get searchTemplatesHint => 'Tìm mẫu mèo (vd: pizza, len, ngủ)...';

  @override
  String get myCatLibrary => 'Thư Viện Nhạc Mèo';

  @override
  String get newSong => 'Mới';

  @override
  String get noSavedSongsTitle => 'Chưa có bài nhạc mèo nào!';

  @override
  String get noSavedSongsBody =>
      'Hãy vẽ mèo hoặc phối lại mẫu rồi bấm lưu tại đây.';

  @override
  String get createFirstSong => 'Tạo Bài Nhạc Đầu Tiên';

  @override
  String get play => 'Phát';

  @override
  String get stop => 'Dừng';

  @override
  String get beats => 'Nhịp';

  @override
  String get brush => 'Cọ';

  @override
  String get line => 'Đường';

  @override
  String get eraser => 'Tẩy';

  @override
  String get save => 'Lưu';

  @override
  String get cancel => 'Hủy';

  @override
  String get saveCatSong => 'Lưu Bài Nhạc Mèo';

  @override
  String get songTitle => 'Tên Bài Nhạc';

  @override
  String savedToLibrary(String title) {
    return 'Đã lưu \"$title\" vào Thư Viện!';
  }

  @override
  String get canvasHintTitle => 'Vẽ mèo để tạo giai điệu!';

  @override
  String get canvasHintSubtitle => 'Nét càng cao = tiếng meo càng cao';

  @override
  String get settings => 'Cài Đặt';

  @override
  String get language => 'Ngôn Ngữ';

  @override
  String get systemDefault => 'Mặc định hệ thống';

  @override
  String get useRealCatSamples => 'Dùng Tiếng Mèo Thật';

  @override
  String get useRealCatSamplesDesc => 'Phát âm thanh WAV mèo & OIIA thật';

  @override
  String get showCanvasGrid => 'Hiện Lưới Vẽ';

  @override
  String get showCanvasGridDesc => 'Hiển thị ô cao độ và nhịp';

  @override
  String get hapticFeedback => 'Phản Hồi Rung';

  @override
  String get hapticFeedbackDesc => 'Rung nhẹ khi chọn mèo và công cụ';

  @override
  String get defaultPlayheadCat => 'Mèo Thanh Phát Mặc Định';

  @override
  String get howToPlayTutorial => 'Hướng Dẫn Chơi';

  @override
  String get gotIt => 'Đã hiểu!';

  @override
  String get rateUsTitle => 'Bạn thích Draw Cat Sound chứ?';

  @override
  String get rateUsBody =>
      'Nếu bạn yêu thích nhạc mèo, hãy dành chút thời gian đánh giá trên App Store nhé!';

  @override
  String get rateUsButton => 'Đánh Giá Trên App Store';

  @override
  String get notNow => 'Để Sau';

  @override
  String get rateAppSetting => 'Đánh Giá Draw Cat Sound';

  @override
  String get rateAppSettingDesc =>
      'Ủng hộ chúng tôi bằng đánh giá trên App Store';

  @override
  String get vipTitle => 'Gói VIP Meow';

  @override
  String get vipBadge => 'VIP';

  @override
  String get vipActive => 'VIP Đang Hoạt Động — Không Quảng Cáo';

  @override
  String get vipUpgradeBannerTitle => 'Lên VIP — Xóa Mọi Quảng Cáo!';

  @override
  String get vipUpgradeBannerDesc =>
      'Sáng tác không quảng cáo, mở khóa toàn bộ giọng mèo';

  @override
  String get vipHeadline => 'Mở Khóa Studio Mèo Không Quảng Cáo';

  @override
  String get vipSubheadline =>
      'Vẽ, phối nhạc và tận hưởng 20 giọng mèo mượt mà không gián đoạn.';

  @override
  String get vipFeatureNoAds =>
      '100% Không Quảng Cáo (Banner, Toàn Màn Hình, Mở App)';

  @override
  String get vipFeatureAllCats => 'Đủ 20 Giọng Mèo Hát & Âm Thanh Thật';

  @override
  String get vipFeatureAllTemplates =>
      '37 Mẫu Mèo, 15 Hình Nền & 10 Mèo Thanh Phát';

  @override
  String get vipFeatureUnlimited => 'Không Giới Hạn Khung Hình & Nhạc Nền';

  @override
  String get vipWeeklyPlan => 'Gói VIP Theo Tuần';

  @override
  String vipWeeklyPrice(String price) {
    return '$price / tuần';
  }

  @override
  String vipSubscribeButton(String price) {
    return 'Tiếp Tục — $price/tuần';
  }

  @override
  String get vipRestorePurchases => 'Khôi Phục Giao Dịch';

  @override
  String get vipLegalNote =>
      'Thanh toán sẽ được tính vào tài khoản Apple ID khi xác nhận. Gói tự động gia hạn trừ khi hủy trước 24 giờ.';

  @override
  String get termsOfUse => 'Điều Khoản Sử Dụng';

  @override
  String get privacyPolicy => 'Chính Sách Bảo Mật';

  @override
  String get watchAdToUnlock => 'Xem Quảng Cáo Ngắn';

  @override
  String get rewardEarned => 'Meo! Đã mở khóa phần thưởng phiên này!';

  @override
  String get purchaseRestored => 'Đã khôi phục VIP! Quảng cáo đã được tắt.';

  @override
  String get purchaseSuccess => 'Chào mừng VIP! Toàn bộ quảng cáo đã bị xóa.';

  @override
  String get purchaseFailed =>
      'Không thể hoàn tất giao dịch. Vui lòng thử lại.';

  @override
  String get attPrompt =>
      'Mã định danh này sẽ được dùng để hiển thị quảng cáo phù hợp hơn.';
}

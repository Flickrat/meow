// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appTitle => 'Draw Cat Sound: Music Meow';

  @override
  String get studioSubtitle => 'สตูดิโอดนตรีเหมียว';

  @override
  String get tabDrawCat => 'วาดแมว';

  @override
  String get tabLibrary => 'คลังเพลง';

  @override
  String get tabSettings => 'ตั้งค่า';

  @override
  String get freeDrawBadge => 'วาดอิสระ';

  @override
  String get heroTitle => 'วาดแมวร้องเพลง!';

  @override
  String get heroSubtitle => '20 เสียงแมว • 11 สเกล • บีทและหลายเฟรม';

  @override
  String get startDrawing => 'เริ่มวาดเลย';

  @override
  String catTemplates(int count) {
    return 'เทมเพลตแมว ($count)';
  }

  @override
  String get tapToPlayRemix => 'แตะเพื่อเล่นและรีมิกซ์';

  @override
  String get searchTemplatesHint => 'ค้นหาเทมเพลตแมว...';

  @override
  String get myCatLibrary => 'คลังเพลงแมวของฉัน';

  @override
  String get newSong => 'ใหม่';

  @override
  String get noSavedSongsTitle => 'ยังไม่มีเพลงที่บันทึกไว้!';

  @override
  String get noSavedSongsBody => 'วาดแมวหรือรีมิกซ์เทมเพลตแล้วแตะบันทึกที่นี่';

  @override
  String get createFirstSong => 'สร้างเพลงแรก';

  @override
  String get play => 'เล่น';

  @override
  String get stop => 'หยุด';

  @override
  String get beats => 'บีท';

  @override
  String get brush => 'พู่กัน';

  @override
  String get line => 'เส้น';

  @override
  String get eraser => 'ยางลบ';

  @override
  String get save => 'บันทึก';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get saveCatSong => 'บันทึกเพลงแมว';

  @override
  String get songTitle => 'ชื่อเพลง';

  @override
  String savedToLibrary(String title) {
    return 'บันทึก \"$title\" ลงในคลังแล้ว!';
  }

  @override
  String get canvasHintTitle => 'วาดแมวเพื่อสร้างเสียงดนตรี!';

  @override
  String get canvasHintSubtitle => 'เส้นยิ่งสูง = เสียงเหมียวยิ่งสูง';

  @override
  String get settings => 'ตั้งค่า';

  @override
  String get language => 'ภาษา';

  @override
  String get systemDefault => 'ตามระบบ';

  @override
  String get useRealCatSamples => 'ใช้เสียงแมวจริง';

  @override
  String get useRealCatSamplesDesc => 'เล่นเสียง WAV แมวและ OIIA จริง';

  @override
  String get showCanvasGrid => 'แสดงตาราง';

  @override
  String get showCanvasGridDesc => 'แสดงเส้นระดับเสียงและจังหวะ';

  @override
  String get hapticFeedback => 'การสั่นตอบสนอง';

  @override
  String get hapticFeedbackDesc => 'สั่นเบาๆ เมื่อเลือกแมวและเครื่องมือ';

  @override
  String get defaultPlayheadCat => 'สติกเกอร์แมวเริ่มต้น';

  @override
  String get howToPlayTutorial => 'วิธีเล่น';

  @override
  String get gotIt => 'เข้าใจแล้ว!';

  @override
  String get rateUsTitle => 'ชอบ Draw Cat Sound ไหม?';

  @override
  String get rateUsBody =>
      'ถ้าคุณสนุกกับการทำเพลงแมว ช่วยให้คะแนนเราบน App Store หน่อยนะ!';

  @override
  String get rateUsButton => 'ให้คะแนนบน App Store';

  @override
  String get notNow => 'ไว้ทีหลัง';

  @override
  String get rateAppSetting => 'ให้คะแนนแอป';

  @override
  String get rateAppSettingDesc => 'สนับสนุนเราด้วยการรีวิวบน App Store';

  @override
  String get vipTitle => 'บัตรผ่าน VIP เหมียว';

  @override
  String get vipBadge => 'VIP';

  @override
  String get vipActive => 'VIP เปิดใช้งาน — ไม่มีโฆษณา';

  @override
  String get vipUpgradeBannerTitle => 'สมัคร VIP — ลบโฆษณาทั้งหมด!';

  @override
  String get vipUpgradeBannerDesc => 'สร้างเพลงไร้โฆษณาและเสียงแมวครบทุกตัว';

  @override
  String get vipHeadline => 'ปลดล็อกสตูดิโอเหมียวไร้โฆษณา';

  @override
  String get vipSubheadline => 'วาดและเล่นเสียงแมวทุกแบบได้อย่างต่อเนื่อง';

  @override
  String get vipFeatureNoAds => 'ไร้โฆษณา 100%';

  @override
  String get vipFeatureAllCats => 'ครบ 20 เสียงแมวและเสียงจริง';

  @override
  String get vipFeatureAllTemplates =>
      '37 เทมเพลต 15 พื้นหลัง และ 10 สติกเกอร์';

  @override
  String get vipFeatureUnlimited => 'เพลงหลายเฟรมและบีทไม่จำกัด';

  @override
  String get vipWeeklyPlan => 'สมัครสมาชิก VIP รายสัปดาห์';

  @override
  String vipWeeklyPrice(String price) {
    return '$price / สัปดาห์';
  }

  @override
  String vipSubscribeButton(String price) {
    return 'ดำเนินการต่อ — $price/สัปดาห์';
  }

  @override
  String get vipRestorePurchases => 'กู้คืนการซื้อ';

  @override
  String get vipLegalNote =>
      'ระบบจะเรียกเก็บเงินจากบัญชี Apple ID เมื่อยืนยัน และต่ออายุอัตโนมัติหากไม่ยกเลิกก่อนหมดรอบ 24 ชั่วโมง';

  @override
  String get termsOfUse => 'ข้อกำหนดการใช้งาน';

  @override
  String get privacyPolicy => 'นโยบายความเป็นส่วนตัว';

  @override
  String get watchAdToUnlock => 'ดูโฆษณาสั้นๆ';

  @override
  String get rewardEarned => 'เหมียว! ปลดล็อกรางวัลแล้ว!';

  @override
  String get purchaseRestored => 'กู้คืน VIP สำเร็จ! ลบโฆษณาแล้ว';

  @override
  String get purchaseSuccess => 'ยินดีต้อนรับ VIP! ลบโฆษณาทั้งหมดแล้ว';

  @override
  String get purchaseFailed => 'ไม่สามารถทำรายการได้ กรุณาลองใหม่';

  @override
  String get attPrompt => 'ตัวระบุนี้จะใช้เพื่อแสดงโฆษณาที่เหมาะกับคุณ';
}

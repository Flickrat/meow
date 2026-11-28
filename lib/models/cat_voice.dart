import 'package:flutter/material.dart';

enum CatTimbre {
  meowSoft,
  meowBright,
  kittenHigh,
  oiiaMeme,
  purrBass,
  bellMeow,
  chirpPluck,
  synthMeow,
}

class CatVoice {
  final int index;
  final String name;
  final Color color;
  final String instrumentId;
  final String faceAsset;
  final String? wavAsset;
  final String? oggAsset;
  final CatTimbre timbre;
  final int octaveShift;

  const CatVoice({
    required this.index,
    required this.name,
    required this.color,
    required this.instrumentId,
    required this.faceAsset,
    this.wavAsset,
    this.oggAsset,
    required this.timbre,
    this.octaveShift = 0,
  });

  /// 20 bundled cat voices — indices 0..12 match assets/data/cat_color_map.json
  /// and indices 13..19 cover the additional cat voices used in the 37 sample templates.
  static const List<CatVoice> all = [
    CatVoice(
      index: 0,
      name: 'Mướp',
      color: Color(0xFFE89E09),
      instrumentId: 'SF_MARIMBA',
      faceAsset: 'assets/cat_faces/img_cat_face_01.png',
      wavAsset: 'assets/sounds/draw_cat_oiia_01.wav',
      oggAsset: 'assets/sounds/draw_cat_kitten_1_a.ogg',
      timbre: CatTimbre.meowBright,
    ),
    CatVoice(
      index: 1,
      name: 'Mun',
      color: Color(0xFF33312B),
      instrumentId: 'SF_BASS',
      faceAsset: 'assets/cat_faces/img_cat_face_02.png',
      wavAsset: 'assets/sounds/draw_cat_chair_a.wav',
      oggAsset: 'assets/sounds/draw_cat_voice_1_a.ogg',
      timbre: CatTimbre.purrBass,
      octaveShift: -1,
    ),
    CatVoice(
      index: 2,
      name: 'Mimi',
      color: Color(0xFF56B8B0),
      instrumentId: 'SF_BANK_0_PROGRAM_56',
      faceAsset: 'assets/cat_faces/img_cat_face_03.png',
      wavAsset: 'assets/sounds/draw_cat_oiia_02.wav',
      oggAsset: 'assets/sounds/draw_cat_kitten_2_a.ogg',
      timbre: CatTimbre.kittenHigh,
    ),
    CatVoice(
      index: 3,
      name: 'Xám',
      color: Color(0xFF4CD9E8),
      instrumentId: 'SF_BANK_0_PROGRAM_22',
      faceAsset: 'assets/cat_faces/img_cat_face_04.png',
      wavAsset: 'assets/sounds/draw_cat_oiia_03.wav',
      oggAsset: 'assets/sounds/draw_cat_kitten_3_a.ogg',
      timbre: CatTimbre.meowSoft,
    ),
    CatVoice(
      index: 4,
      name: 'Axel',
      color: Color(0xFF00939F),
      instrumentId: 'SF_BANK_0_PROGRAM_16',
      faceAsset: 'assets/cat_faces/img_cat_face_05.png',
      wavAsset: 'assets/sounds/draw_cat_chair_b.wav',
      oggAsset: 'assets/sounds/draw_cat_voice_2_a.ogg',
      timbre: CatTimbre.synthMeow,
    ),
    CatVoice(
      index: 5,
      name: 'Bông',
      color: Color(0xFF8277DB),
      instrumentId: 'SF_SOFT_KEY',
      faceAsset: 'assets/cat_faces/img_cat_face_06.png',
      wavAsset: 'assets/sounds/draw_cat_oiia_04.wav',
      oggAsset: 'assets/sounds/draw_cat_kitten_4_a.ogg',
      timbre: CatTimbre.bellMeow,
    ),
    CatVoice(
      index: 6,
      name: 'Mochi',
      color: Color(0xFF9B4D44),
      instrumentId: 'SF_BANK_0_PROGRAM_13',
      faceAsset: 'assets/cat_faces/img_cat_face_07.png',
      wavAsset: 'assets/sounds/draw_cat_chair_c.wav',
      oggAsset: 'assets/sounds/draw_cat_kitten_5_a.ogg',
      timbre: CatTimbre.chirpPluck,
    ),
    CatVoice(
      index: 7,
      name: 'Miu',
      color: Color(0xFF67BDBD),
      instrumentId: 'SF_BANK_0_PROGRAM_21',
      faceAsset: 'assets/cat_faces/img_cat_face_08.png',
      wavAsset: 'assets/sounds/draw_cat_oiia_05.wav',
      oggAsset: 'assets/sounds/draw_cat_kitten_6_a.ogg',
      timbre: CatTimbre.meowSoft,
    ),
    CatVoice(
      index: 8,
      name: 'Gừng',
      color: Color(0xFFF4BE82),
      instrumentId: 'SF_EIGHT_BIT',
      faceAsset: 'assets/cat_faces/img_cat_face_09.png',
      wavAsset: 'assets/sounds/draw_cat_oiia_06.wav',
      oggAsset: 'assets/sounds/draw_cat_kitten_7_a.ogg',
      timbre: CatTimbre.synthMeow,
    ),
    CatVoice(
      index: 9,
      name: 'Kem',
      color: Color(0xFF8BC34A),
      instrumentId: 'SF_PLUCK',
      faceAsset: 'assets/cat_faces/img_cat_face_10.png',
      wavAsset: 'assets/sounds/draw_cat_chair_d.wav',
      oggAsset: 'assets/sounds/draw_cat_kitten_8_a.ogg',
      timbre: CatTimbre.chirpPluck,
    ),
    CatVoice(
      index: 10,
      name: 'Tôm',
      color: Color(0xFFFFA94D),
      instrumentId: 'SF_BANK_0_PROGRAM_9',
      faceAsset: 'assets/cat_faces/img_cat_face_11.png',
      wavAsset: 'assets/sounds/draw_cat_oiia_07.wav',
      oggAsset: 'assets/sounds/draw_cat_kitten_9_a.ogg',
      timbre: CatTimbre.bellMeow,
    ),
    CatVoice(
      index: 11,
      name: 'Sữa',
      color: Color(0xFF85BEE8),
      instrumentId: 'SF_CHIME',
      faceAsset: 'assets/cat_faces/img_cat_face_12.png',
      wavAsset: 'assets/sounds/draw_cat_oiia_08.wav',
      oggAsset: 'assets/sounds/draw_cat_kitten_10_a.ogg',
      timbre: CatTimbre.bellMeow,
    ),
    CatVoice(
      index: 12,
      name: 'Mây',
      color: Color(0xFF6CD4A0),
      instrumentId: 'SF_BANK_0_PROGRAM_81',
      faceAsset: 'assets/cat_faces/img_cat_face_13.png',
      wavAsset: 'assets/sounds/draw_cat_oiia_09.wav',
      oggAsset: 'assets/sounds/draw_cat_kitten_11_a.ogg',
      timbre: CatTimbre.synthMeow,
    ),
    CatVoice(
      index: 13,
      name: 'Bơ',
      color: Color(0xFFE06D94),
      instrumentId: 'SF_MARIMBA',
      faceAsset: 'assets/cat_faces/img_cat_face_14.png',
      wavAsset: 'assets/sounds/draw_cat_oiia_10.wav',
      oggAsset: 'assets/sounds/draw_cat_kitten_12_a.ogg',
      timbre: CatTimbre.kittenHigh,
    ),
    CatVoice(
      index: 14,
      name: 'Na',
      color: Color(0xFFFF8C69),
      instrumentId: 'SF_MARIMBA',
      faceAsset: 'assets/cat_faces/img_cat_face_15.png',
      wavAsset: 'assets/sounds/draw_cat_chair_e.wav',
      oggAsset: 'assets/sounds/draw_cat_kitten_13_a.ogg',
      timbre: CatTimbre.meowBright,
    ),
    CatVoice(
      index: 15,
      name: 'Cà Phê',
      color: Color(0xFF8D6E63),
      instrumentId: 'SF_MARIMBA',
      faceAsset: 'assets/cat_faces/img_cat_face_16.png',
      wavAsset: 'assets/sounds/draw_cat_chair_f.wav',
      oggAsset: 'assets/sounds/draw_cat_kitten_14_a.ogg',
      timbre: CatTimbre.purrBass,
    ),
    CatVoice(
      index: 16,
      name: 'Chanh',
      color: Color(0xFFE6C229),
      instrumentId: 'SF_MARIMBA',
      faceAsset: 'assets/cat_faces/img_cat_face_17.png',
      wavAsset: 'assets/sounds/draw_cat_oiia_11.wav',
      oggAsset: 'assets/sounds/draw_cat_kitten_15_a.ogg',
      timbre: CatTimbre.meowBright,
    ),
    CatVoice(
      index: 17,
      name: 'Khoai',
      color: Color(0xFFD97757),
      instrumentId: 'SF_MARIMBA',
      faceAsset: 'assets/cat_faces/img_cat_face_18.png',
      wavAsset: 'assets/sounds/draw_cat_chair_g.wav',
      oggAsset: 'assets/sounds/draw_cat_kitten_16_a.ogg',
      timbre: CatTimbre.meowSoft,
    ),
    CatVoice(
      index: 18,
      name: 'Bánh',
      color: Color(0xFFF29E4C),
      instrumentId: 'SF_MARIMBA',
      faceAsset: 'assets/cat_faces/img_cat_face_19.png',
      wavAsset: 'assets/sounds/draw_cat_oiia_12.wav',
      oggAsset: 'assets/sounds/draw_cat_kitten_17_a.ogg',
      timbre: CatTimbre.oiiaMeme,
    ),
    CatVoice(
      index: 19,
      name: 'Táo',
      color: Color(0xFFE85D75),
      instrumentId: 'SF_MARIMBA',
      faceAsset: 'assets/cat_faces/img_cat_face_20.png',
      wavAsset: 'assets/sounds/draw_cat_chair_h.wav',
      oggAsset: 'assets/sounds/draw_cat_kitten_18_a.ogg',
      timbre: CatTimbre.kittenHigh,
    ),
  ];

  static CatVoice byIndex(int index) {
    if (index >= 0 && index < all.length) {
      return all[index];
    }
    return all[index.abs() % all.length];
  }

  static CatVoice byInstrumentId(String? instrumentId, {int? fallbackVoice}) {
    if (fallbackVoice != null && fallbackVoice >= 0 && fallbackVoice < all.length) {
      return all[fallbackVoice];
    }
    if (instrumentId != null) {
      for (final v in all) {
        if (v.instrumentId == instrumentId) return v;
      }
    }
    return all.first;
  }
}

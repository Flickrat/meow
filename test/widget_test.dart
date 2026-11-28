import 'dart:convert';
import 'dart:io';

import 'package:draw_cat_melody/l10n/generated/app_localizations.dart';
import 'package:draw_cat_melody/main.dart';
import 'package:draw_cat_melody/models/draw_project.dart';
import 'package:draw_cat_melody/models/musical_scale.dart';
import 'package:draw_cat_melody/services/ad_service.dart';
import 'package:draw_cat_melody/services/rate_service.dart';
import 'package:draw_cat_melody/services/vip_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('App metadata, AdMob IDs, StoreKit product, and Rate ID match config', () {
    expect(AdService.appId, 'ca-app-pub-6687779687898901~6585536638');
    expect(AdService.appOpenUnitId, 'ca-app-pub-6687779687898901/2348722817');
    expect(AdService.bannerUnitId, 'ca-app-pub-6687779687898901/6208076779');
    expect(AdService.interstitialUnitId, 'ca-app-pub-6687779687898901/8119924249');
    expect(AdService.nativeUnitId, 'ca-app-pub-6687779687898901/2706322178');
    expect(AdService.rewardedUnitId, 'ca-app-pub-6687779687898901/9818204632');
    expect(RateService.iosAppStoreId, '6840382063');
    expect(VipService.weeklyProductId, 'catmeow.melody.vip.weekly');
    expect(VipService.fallbackWeeklyPrice, '\$9.99');
    expect(AppLocalizations.supportedLocales.length, greaterThanOrEqualTo(18));
  });

  test('MusicalScale maps higher canvas rows to higher quantized MIDI notes', () {
    final topMidi = MusicalScale.pentatonic.rowToMidi(
      row: 0,
      totalRows: 32,
      rootMidi: 48,
    );
    final bottomMidi = MusicalScale.pentatonic.rowToMidi(
      row: 31,
      totalRows: 32,
      rootMidi: 48,
    );
    expect(topMidi, greaterThan(bottomMidi));
    expect(bottomMidi, 48);
    expect(MusicalScale.pentatonic.intervals.contains((topMidi - 48) % 12), isTrue);
  });

  test('DrawProject parses bundled APK template JSON and builds step grid', () {
    final raw = File(
      'assets/sample_projects/cat_template_01_sleepy_cat_paper_bag.json',
    ).readAsStringSync();
    final project = DrawProject.fromJson(
      jsonDecode(raw) as Map<String, dynamic>,
      isTemplate: true,
    );

    expect(project.title, 'Sleepy cat paper bag');
    expect(project.steps, 24);
    expect(project.rows, 32);
    expect(project.firstFrameStrokes.length, 34);

    final grid = project.buildStepGrid(0);
    expect(grid.isNotEmpty, isTrue);
    for (final notes in grid.values) {
      expect(notes.length, lessThanOrEqualTo(4));
    }
  });

  testWidgets('DrawCatMelodyApp renders localized Home screen with VIP and tabs', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const DrawCatMelodyApp());
    await tester.pump(const Duration(milliseconds: 250));

    expect(find.text('Draw Cat Sound: Music Meow'), findsOneWidget);
    expect(find.text('Start Drawing'), findsOneWidget);
    expect(find.text('VIP'), findsOneWidget);
    expect(find.text('My Library'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  });
}

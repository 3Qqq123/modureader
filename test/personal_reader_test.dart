import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:modu_reader/config/shared_preference_provider.dart';
import 'package:modu_reader/enums/translation_mode.dart';
import 'package:modu_reader/l10n/generated/L10n.dart';
import 'package:modu_reader/models/selection_toolbar.dart';
import 'package:modu_reader/service/plugins/plugin_host_api.dart';
import 'package:modu_reader/service/plugins/plugin_script_runtime.dart';
import 'package:modu_reader/widgets/home_navigation_shell.dart';
import 'package:modu_reader/widgets/reading_page/reader_top_actions.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget _page(String identifier, ScrollController? controller) =>
    Text('page-$identifier');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'bottomNavigatorShowAI': true,
      'bottomNavigatorShowNote': true,
      'bottomNavigatorShowStatistics': true,
      'vectorModelEnabled': true,
      'autoVectorizeOnImport': true,
      'autoMarkSelection': true,
      'autoTranslateSelection': true,
      'autoSummaryPreviousContent': true,
      'wereadEnabled': true,
      'syncAiSettingsToWebdav': true,
      'translationMode': 'translationOnly',
      'bookTranslationModes': '{"1":"translationOnly"}',
    });
    await Prefs().initPrefs();
  });

  test('upgrading a configured library cannot restore removed services', () {
    final prefs = Prefs();
    expect(prefs.vectorModelEnabled, isFalse);
    expect(prefs.autoMarkSelection, isFalse);
    expect(prefs.autoTranslateSelection, isFalse);
    expect(prefs.autoSummaryPreviousContent, isFalse);
    expect(prefs.wereadEnabled, isFalse);
    expect(prefs.syncAiSettingsToWebdav, isFalse);
    expect(prefs.translationMode, TranslationModeEnum.off);
    expect(prefs.getBookTranslationMode(1), TranslationModeEnum.off);
    // Existing stored data is preserved rather than silently overwritten.
    expect(prefs.prefs.getBool('wereadEnabled'), isTrue);
  });

  testWidgets('legacy navigation settings keep only library and settings tabs',
      (tester) async {
    tester.view.physicalSize = const Size(1200, 850);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('en'),
      supportedLocales: L10n.supportedLocales,
      localizationsDelegates: L10n.localizationsDelegates,
      home: const HomeNavigationShell(pageBuilder: _page),
    ));
    await tester.pumpAndSettle();
    final rail = tester.widget<NavigationRail>(find.byType(NavigationRail));
    expect(rail.destinations, hasLength(3));
    expect(find.byIcon(Icons.auto_awesome), findsNothing);
    expect(find.byIcon(Icons.history), findsNothing);
    expect(find.byIcon(Icons.note), findsNothing);
    expect(find.text('page-bookshelf'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.cloud_download_outlined));
    await tester.pumpAndSettle();
    expect(find.text('page-remoteLibrary'), findsOneWidget);
  });

  test('legacy toolbar restores copy, share and search without removed actions',
      () {
    final saved = SelectionToolbarConfig(items: [
      for (final item in SelectionToolbarConfig.initialItems)
        item.copyWith(enabled: true),
    ]);
    expect(saved.availableItems().map((item) => item.action).toSet(),
        {'copy', 'share', 'search'});
    final top = ReaderTopActionsConfig.parse(
        '{"order":["ai","quickMark","translation","classical","bookmark"],"hidden":[]}');
    expect(top.visible(ReaderTopAction.values).toSet(), {
      ReaderTopAction.search,
      ReaderTopAction.bookmark,
      ReaderTopAction.copy,
      ReaderTopAction.details,
    });
  });

  test('plugins cannot call removed services while clipboard still works',
      () async {
    final copied = <String>[];
    final api = PluginHostApi(
      pluginId: 'com.example.cleanup',
      services: PluginHostServices(
          copyToClipboard: (text) async => copied.add(text)),
    );
    for (final method in [
      'ai.complete', 'knowledge.search', 'dictionary.lookup', 'translate.text',
      'tts.speak', 'notes.list', 'notes.save', 'reading.stats', 'reading.history',
    ]) {
      await expectLater(api.call(method, {}),
          throwsA(isA<PluginScriptFailure>().having(
              (failure) => failure.code, 'code', 'unavailable')));
    }
    await api.call('clipboard.write', {'text': 'cleaned text'});
    expect(copied, ['cleaned text']);
  });
}

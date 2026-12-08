import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:wordbucket/app.dart';
import 'package:wordbucket/providers/theme_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wordbucket/core/theme.dart';
import 'package:wordbucket/data/database/database.dart';
import 'package:wordbucket/data/database/word_dao.dart';
import 'package:wordbucket/data/models/word_model.dart';
import 'package:wordbucket/data/services/dictionary_service.dart';
import 'package:wordbucket/data/services/home_widget_service.dart';
import 'package:wordbucket/providers/word_provider.dart';
import 'package:wordbucket/ui/screens/bucket_screen.dart';
import 'package:wordbucket/ui/screens/today_screen.dart';
import 'package:wordbucket/ui/widgets/definition_sheet.dart';

class _Dictionary extends DictionaryService {
  @override
  Future<WordModel> define(String word) async => WordModel(
    word: word,
    partOfSpeech: 'noun',
    definition: 'Firm determination.',
    exampleSentence: 'Her resolve faltered.',
    savedAt: DateTime.now(),
  );
}

class _WidgetSync extends HomeWidgetService {
  @override
  Future<void> syncFromDatabase(
    AppDatabase database, {
    String? preferredWord,
  }) async {}
}

Future<void> flush(WidgetTester tester) async {
  await tester.runAsync(
    () async => Future<void>.delayed(const Duration(milliseconds: 80)),
  );
  await tester.pumpAndSettle();
}

void main() {
  late AppDatabase database;
  setUp(() => database = AppDatabase(NativeDatabase.memory()));
  Widget app(Widget screen, {bool large = false}) => ProviderScope(
    overrides: [
      databaseProvider.overrideWithValue(database),
      dictionaryServiceProvider.overrideWithValue(_Dictionary()),
      homeWidgetServiceProvider.overrideWithValue(_WidgetSync()),
    ],
    child: MaterialApp(
      theme: buildWordBucketTheme(),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(
          textScaler: TextScaler.linear(large ? 2 : 1),
          disableAnimations: true,
        ),
        child: child!,
      ),
      home: screen,
    ),
  );

  testWidgets(
    'Bucketify overlay returns a saved word through the existing Android channel',
    (tester) async {
      String? nativeSavedWord;
      const channel = MethodChannel('wordbucket/intent');
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
            if (call.method == 'getInitialWord') return 'resolve';
            if (call.method == 'finishBucketify') {
              nativeSavedWord = call.arguments as String?;
            }
            return null;
          });
      addTearDown(
        () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, null),
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            databaseProvider.overrideWithValue(database),
            dictionaryServiceProvider.overrideWithValue(_Dictionary()),
            homeWidgetServiceProvider.overrideWithValue(_WidgetSync()),
            themeModeProvider.overrideWith(
              (ref) =>
                  ThemeModeNotifier(initialMode: ThemeMode.light, load: false),
            ),
            themePaletteProvider.overrideWith(
              (ref) => ThemePaletteNotifier(load: false),
            ),
          ],
          child: const WordBucketApp(bucketifyMode: true),
        ),
      );
      await flush(tester);
      expect(find.text('Firm determination.'), findsOneWidget);
      await tester.tap(find.text('Save to Bucket'));
      await flush(tester);
      expect(nativeSavedWord, 'resolve');
      expect(find.byType(DefinitionSheet), findsNothing);
      final saved = await tester.runAsync(() => database.watchAllWords().first);
      expect(saved!.single.word, 'resolve');
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 1));
      await tester.runAsync(database.close);
    },
  );

  testWidgets(
    'lookup saves once and the shared sheet recognizes the saved meaning',
    (tester) async {
      await tester.pumpWidget(
        app(const BucketScreen(lookupOnly: true, initialWord: 'resolve')),
      );
      await flush(tester);
      expect(find.text('Firm determination.'), findsOneWidget);
      await tester.tap(find.text('Save to Bucket'));
      await flush(tester);
      final words = await tester.runAsync(() => database.watchAllWords().first);
      expect(words!.single.word, 'resolve');
      // Mount a fresh route, as a subsequent lookup from another capture entry point would.
      await tester.pumpWidget(const SizedBox());
      await tester.pumpWidget(
        app(const BucketScreen(lookupOnly: true, initialWord: 'resolve')),
      );
      await flush(tester);
      expect(find.textContaining('Already saved ·'), findsOneWidget);
      expect(find.text('Save to Bucket'), findsNothing);
      final meanings = await tester.runAsync(
        () => database.getMeanings('resolve'),
      );
      expect(meanings, hasLength(1));
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 1));
      await tester.runAsync(database.close);
    },
  );

  testWidgets(
    'bucket filters saved definitions without deleting nonmatching words',
    (tester) async {
      await tester.runAsync(() async {
        await database.saveWord(
          WordModel(
            word: 'resolve',
            partOfSpeech: 'noun',
            definition: 'Firm determination.',
            savedAt: DateTime.now(),
          ),
        );
        await database.saveWord(
          WordModel(
            word: 'luminous',
            partOfSpeech: 'adjective',
            definition: 'Giving off light.',
            savedAt: DateTime.now(),
          ),
        );
      });
      await tester.pumpWidget(app(const BucketScreen()));
      await flush(tester);
      await tester.enterText(find.byType(TextField), 'determination');
      await tester.pump();
      expect(find.text('resolve'), findsOneWidget);
      expect(find.text('luminous'), findsNothing);
      await tester.enterText(find.byType(TextField), '');
      await tester.pump();
      expect(find.text('luminous'), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 1));
      await tester.runAsync(database.close);
    },
  );

  testWidgets(
    'Today and definition actions fit a compact phone at 200 percent text',
    (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        app(
          TodayScreen(onOpenBucket: () {}, onOpenSettings: () {}),
          large: true,
        ),
      );
      await flush(tester);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pumpWidget(
        app(
          const BucketScreen(lookupOnly: true, initialWord: 'resolve'),
          large: true,
        ),
      );
      await flush(tester);
      expect(find.byType(DefinitionSheet), findsOneWidget);
      expect(tester.takeException(), isNull);
      expect(find.text('Save to Bucket').hitTestable(), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 1));
      await tester.runAsync(database.close);
    },
  );
}

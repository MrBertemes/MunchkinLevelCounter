import 'package:counter/main.dart';
import 'package:counter/widgets/theme_toggle.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Logical sizes: iPhone SE (smallest current), standard iPhone, Pro Max.
const screens = [Size(375, 667), Size(390, 844), Size(440, 956)];

Future<void> openGame(
  WidgetTester tester,
  Size size,
  int players, {
  ThemeMode mode = ThemeMode.light,
}) async {
  tester.view.physicalSize = size * 3;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  tester.platformDispatcher.platformBrightnessTestValue = mode == ThemeMode.dark
      ? Brightness.dark
      : Brightness.light;
  addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
  themeMode.value = ThemeMode.system;
  await tester.pumpWidget(const MunchkinApp());
  await tester.tap(find.text('$players'));
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  for (final size in screens) {
    for (final mode in [ThemeMode.light, ThemeMode.dark]) {
      testWidgets('6 players fit without overflow on $size ($mode)', (
        tester,
      ) async {
        await openGame(tester, size, 6, mode: mode);
        // Large gold value is the widest content.
        for (var i = 0; i < 120; i++) {
          await tester.tap(find.byTooltip('Increase Gold').last);
        }
        await tester.pump();
        expect(tester.takeException(), isNull);
        for (var p = 1; p <= 6; p++) {
          expect(find.text('Player $p').hitTestable(), findsOneWidget);
        }
      });
    }
  }

  testWidgets('level is capped at 10 and rename works', (tester) async {
    await openGame(tester, screens[1], 3);
    final plus = find.byTooltip('Increase Level').first;
    for (var i = 0; i < 12; i++) {
      await tester.tap(plus);
      await tester.pump();
    }
    expect(find.text('10'), findsOneWidget);
    expect(find.byIcon(Icons.emoji_events), findsOneWidget);

    await tester.tap(find.text('Player 2'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Ana');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Ana'), findsOneWidget);
  });

  testWidgets('theme toggle switches between light and dark', (tester) async {
    await openGame(tester, screens[1], 3);
    Brightness brightness() =>
        Theme.of(tester.element(find.text('Player 1'))).brightness;
    expect(brightness(), Brightness.light);
    await tester.tap(find.byTooltip('Switch to dark mode'));
    await tester.pumpAndSettle();
    expect(brightness(), Brightness.dark);
    await tester.tap(find.byTooltip('Switch to light mode'));
    await tester.pumpAndSettle();
    expect(brightness(), Brightness.light);
  });

  test('theme choice is saved and loaded', () async {
    await setThemeMode(ThemeMode.dark);
    themeMode.value = ThemeMode.system;
    await loadThemeMode();
    expect(themeMode.value, ThemeMode.dark);

    SharedPreferences.setMockInitialValues({'themeMode': 'bogus'});
    await loadThemeMode();
    expect(themeMode.value, ThemeMode.system);
  });
}

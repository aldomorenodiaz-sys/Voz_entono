import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voz_en_tono/app.dart';
import 'package:voz_en_tono/core/music/notes.dart';
import 'package:voz_en_tono/core/router/routes.dart';
import 'package:voz_en_tono/core/widgets/app_logo.dart';

void main() {
  testWidgets('Splash muestra el nombre y luego abre Inicio', (tester) async {
    await tester.pumpWidget(const VozEnTonoApp());
    expect(find.byType(AppLogoMark), findsOneWidget);
    expect(find.byType(AppWordmark), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.text('Todo lo que puedes hacer'), findsOneWidget);
  });

  for (final (name, size) in [
    ('móvil', const Size(390, 844)),
    ('tablet', const Size(820, 1180)),
    ('escritorio', const Size(1440, 900)),
  ]) {
    testWidgets('Todas las pantallas cargan sin desbordes en $name', (
      tester,
    ) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      for (final route in [
        Routes.home,
        Routes.tuner,
        Routes.practice,
        Routes.scale,
        Routes.harmony,
        Routes.warmup,
        Routes.myVoice,
        Routes.voiceTest,
        Routes.songFit,
        Routes.settings,
      ]) {
        await tester.pumpWidget(
          VozEnTonoApp(key: UniqueKey(), initialLocation: route),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: route);
      }
    });
  }

  test('Cálculo de notas y armonía', () {
    final r = NoteReading(440);
    expect(noteName(r.pitchClass), 'La');
    expect(r.octave, 4);
    expect(r.cents.abs() < 0.01, isTrue);
    final doMayor = scaleNotes(0, ScaleType.major);
    expect(doMayor.map(noteName).toList(), [
      'Do',
      'Re',
      'Mi',
      'Fa',
      'Sol',
      'La',
      'Si',
    ]);
    expect(
      harmonyFor(doMayor, HarmonyInterval.thirdUp).map(noteName).first,
      'Mi',
    );
    expect(
      harmonyFor(doMayor, HarmonyInterval.thirdDown).map(noteName).first,
      'La',
    );
  });
}

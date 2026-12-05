import 'dart:math' as math;

/// Notación: Do-Re-Mi (latina) o C-D-E (americana).
enum Notation { latin, english }

const _latin = [
  'Do',
  'Do#',
  'Re',
  'Re#',
  'Mi',
  'Fa',
  'Fa#',
  'Sol',
  'Sol#',
  'La',
  'La#',
  'Si',
];
const _english = [
  'C',
  'C#',
  'D',
  'D#',
  'E',
  'F',
  'F#',
  'G',
  'G#',
  'A',
  'A#',
  'B',
];

String noteName(int pitchClass, [Notation n = Notation.latin]) =>
    (n == Notation.latin ? _latin : _english)[pitchClass % 12];

/// Nota detectada: número MIDI más cercano y desviación en cents.
class NoteReading {
  NoteReading(this.frequency, {this.a4 = 440});

  final double frequency;
  final double a4;

  double get _midiExact => 69 + 12 * math.log(frequency / a4) / math.ln2;
  int get midi => _midiExact.round();
  double get cents => (_midiExact - midi) * 100;
  int get pitchClass => midi % 12;
  int get octave => midi ~/ 12 - 1;
}

/// Frecuencia de un número MIDI.
double midiToHz(num midi, {double a4 = 440}) =>
    a4 * math.pow(2, (midi - 69) / 12).toDouble();

/// Tipo de escala.
enum ScaleType {
  major('mayor', [0, 2, 4, 5, 7, 9, 11]),
  minor('menor', [0, 2, 3, 5, 7, 8, 10]);

  const ScaleType(this.label, this.steps);
  final String label;
  final List<int> steps;
}

/// Notas (pitch class) de una escala.
List<int> scaleNotes(int tonic, ScaleType type) => [
  for (final s in type.steps) (tonic + s) % 12,
];

/// Intervalos diatónicos para la segunda voz, en grados de la escala.
enum HarmonyInterval {
  thirdUp('3ª arriba', 2),
  thirdDown('3ª abajo', -2),
  sixthDown('6ª abajo', -5),
  fifthUp('5ª arriba', 4);

  const HarmonyInterval(this.label, this.degrees);
  final String label;
  final int degrees;
}

/// Nota de la segunda voz para cada grado de la escala.
List<int> harmonyFor(List<int> scale, HarmonyInterval interval) => [
  for (var i = 0; i < scale.length; i++)
    scale[((i + interval.degrees) % scale.length + scale.length) %
        scale.length],
];

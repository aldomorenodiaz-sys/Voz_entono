import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../../core/layout/breakpoints.dart';
import '../../core/layout/responsive.dart';
import '../../core/music/notes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/common.dart';
import 'cents_gauge.dart';

class TunerScreen extends StatefulWidget {
  const TunerScreen({super.key});

  @override
  State<TunerScreen> createState() => _TunerScreenState();
}

class _TunerScreenState extends State<TunerScreen>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker;
  bool _listening = false;
  NoteReading? _reading;
  double _a4 = 440;
  Notation _notation = Notation.latin;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_onTick);
  }

  // Demostración: simula una voz cantando La4 con ligeras variaciones.
  void _onTick(Duration t) {
    final s = t.inMilliseconds / 1000;
    final cents =
        22 * math.sin(s * 0.9) * math.exp(-s * 0.12) + 3 * math.sin(s * 5.3);
    final midi = 69 + (s ~/ 6) % 3 * 2; // La, Si, Do#
    setState(
      () => _reading = NoteReading(
        midiToHz(midi + cents / 100, a4: _a4),
        a4: _a4,
      ),
    );
  }

  void _toggle() {
    setState(() {
      _listening = !_listening;
      if (_listening) {
        _ticker.start();
      } else {
        _ticker.stop();
        _reading = null;
      }
    });
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final main = _TunerReadout(
      reading: _reading,
      notation: _notation,
      listening: _listening,
      onToggle: _toggle,
    );
    final panel = _TunerSettings(
      a4: _a4,
      notation: _notation,
      onA4: (v) => setState(() => _a4 = v),
      onNotation: (n) => setState(() => _notation = n),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Afinador de voz')),
      body: SingleChildScrollView(
        child: ResponsiveContent(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const PreviewBanner(
                text:
                    'Modo demostración: la aguja simula una voz. El micrófono real se conecta en la siguiente etapa.',
              ),
              const SizedBox(height: 20),
              AdaptiveLayout(
                compact: (_) =>
                    Column(children: [main, const SizedBox(height: 24), panel]),
                expanded: (_) => Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 3, child: main),
                    const SizedBox(width: 24),
                    Expanded(flex: 2, child: panel),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TunerReadout extends StatelessWidget {
  const _TunerReadout({
    required this.reading,
    required this.notation,
    required this.listening,
    required this.onToggle,
  });

  final NoteReading? reading;
  final Notation notation;
  final bool listening;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final r = reading;
    final cents = r?.cents;
    final color = centsColor(cents);
    final status = r == null
        ? (listening ? 'Escuchando…' : 'Toca el micrófono y canta una nota')
        : cents!.abs() <= 5
        ? '¡Afinado!'
        : cents > 0
        ? 'Vas alto · baja un poco'
        : 'Vas bajo · sube un poco';
    final big = context.windowSize.isCompact ? 96.0 : 120.0;

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (r == null)
                  SizedBox(
                    height: big,
                    child: Icon(
                      Icons.graphic_eq_rounded,
                      size: big * 0.8,
                      color: theme.colorScheme.onSurfaceVariant.withValues(
                        alpha: 0.4,
                      ),
                    ),
                  )
                else
                  Text(
                    noteName(r.pitchClass, notation),
                    style: theme.textTheme.displayLarge?.copyWith(
                      fontSize: big,
                      height: 1,
                      color: color,
                    ),
                  ),
                if (r != null)
                  Padding(
                    padding: const EdgeInsets.only(left: 4, bottom: 12),
                    child: Text(
                      '${r.octave}',
                      style: theme.textTheme.headlineMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              r == null
                  ? '— Hz'
                  : '${r.frequency.toStringAsFixed(1)} Hz · ${cents! >= 0 ? '+' : ''}${cents.toStringAsFixed(0)} cents',
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 24),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: CentsGauge(cents: cents),
            ),
            const SizedBox(height: 16),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Text(
                status,
                key: ValueKey(status),
                style: theme.textTheme.titleLarge?.copyWith(
                  color: r == null ? theme.colorScheme.onSurface : color,
                ),
              ),
            ),
            const SizedBox(height: 28),
            _MicButton(listening: listening, onTap: onToggle),
          ],
        ),
      ),
    );
  }
}

class _MicButton extends StatelessWidget {
  const _MicButton({required this.listening, required this.onTap});
  final bool listening;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: listening ? 'Detener' : 'Empezar a escuchar',
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          width: 84,
          height: 84,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: listening ? null : AppColors.brandGradient,
            color: listening ? AppColors.coral : null,
            boxShadow: [
              BoxShadow(
                color: (listening ? AppColors.coral : AppColors.violet)
                    .withValues(alpha: 0.45),
                blurRadius: 28,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Icon(
            listening ? Icons.stop_rounded : Icons.mic_rounded,
            color: Colors.white,
            size: 38,
          ),
        ),
      ),
    );
  }
}

class _TunerSettings extends StatelessWidget {
  const _TunerSettings({
    required this.a4,
    required this.notation,
    required this.onA4,
    required this.onNotation,
  });

  final double a4;
  final Notation notation;
  final ValueChanged<double> onA4;
  final ValueChanged<Notation> onNotation;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Ajustes rápidos', style: theme.textTheme.titleMedium),
            const SizedBox(height: 20),
            Text('Notación', style: theme.textTheme.labelLarge),
            const SizedBox(height: 8),
            SegmentedButton<Notation>(
              segments: const [
                ButtonSegment(value: Notation.latin, label: Text('Do Re Mi')),
                ButtonSegment(value: Notation.english, label: Text('C D E')),
              ],
              selected: {notation},
              onSelectionChanged: (s) => onNotation(s.first),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Referencia La4',
                    style: theme.textTheme.labelLarge,
                  ),
                ),
                Text('${a4.round()} Hz', style: theme.textTheme.titleSmall),
              ],
            ),
            Slider(
              value: a4,
              min: 430,
              max: 450,
              divisions: 20,
              label: '${a4.round()} Hz',
              onChanged: onA4,
            ),
            const Divider(height: 32),
            _Legend(color: AppColors.mint, text: 'Afinado (±5 cents)'),
            _Legend(color: AppColors.amber, text: 'Casi (±20 cents)'),
            _Legend(color: AppColors.coral, text: 'Desafinado'),
          ],
        ),
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.color, required this.text});
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 10),
        Text(text, style: Theme.of(context).textTheme.bodyMedium),
      ],
    ),
  );
}

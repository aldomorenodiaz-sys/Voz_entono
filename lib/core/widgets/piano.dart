import 'package:material_ui/material_ui.dart';

import '../music/notes.dart';

/// Teclado de piano de una o más octavas con notas resaltadas.
class PianoKeyboard extends StatelessWidget {
  const PianoKeyboard({
    super.key,
    required this.highlighted,
    this.accent,
    this.tonic,
    this.octaves = 2,
    this.notation = Notation.latin,
    this.height = 140,
  });

  final Set<int> highlighted;
  final int? tonic;
  final Color? accent;
  final int octaves;
  final Notation notation;
  final double height;

  static const _whites = [0, 2, 4, 5, 7, 9, 11];
  static const _blacks = {
    1: 0,
    3: 1,
    6: 3,
    8: 4,
    10: 5,
  }; // pc → blanca a su izq.

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = accent ?? scheme.primary;
    return SizedBox(
      height: height,
      child: LayoutBuilder(
        builder: (context, c) {
          final whiteCount = 7 * octaves;
          final w = c.maxWidth / whiteCount;
          final children = <Widget>[];
          for (var o = 0; o < octaves; o++) {
            for (var i = 0; i < 7; i++) {
              final pc = _whites[i];
              final on = highlighted.contains(pc);
              final isTonic = pc == tonic;
              children.add(
                Positioned(
                  left: (o * 7 + i) * w,
                  top: 0,
                  bottom: 0,
                  width: w,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 1),
                    decoration: BoxDecoration(
                      color: on
                          ? Color.alphaBlend(
                              color.withValues(alpha: isTonic ? 0.9 : 0.35),
                              Colors.white,
                            )
                          : Colors.white,
                      borderRadius: const BorderRadius.vertical(
                        bottom: Radius.circular(8),
                      ),
                    ),
                    alignment: Alignment.bottomCenter,
                    padding: const EdgeInsets.only(bottom: 8),
                    child: w > 26
                        ? Text(
                            noteName(pc, notation),
                            style: TextStyle(
                              fontSize: (w * 0.3).clamp(9, 13),
                              fontWeight: FontWeight.w700,
                              color: isTonic
                                  ? Colors.white
                                  : const Color(0xFF2A2650),
                            ),
                          )
                        : null,
                  ),
                ),
              );
            }
          }
          for (var o = 0; o < octaves; o++) {
            for (final e in _blacks.entries) {
              final on = highlighted.contains(e.key);
              final isTonic = e.key == tonic;
              children.add(
                Positioned(
                  left: (o * 7 + e.value + 1) * w - w * 0.32,
                  top: 0,
                  width: w * 0.64,
                  height: height * 0.6,
                  child: Container(
                    decoration: BoxDecoration(
                      color: on
                          ? Color.alphaBlend(
                              color.withValues(alpha: isTonic ? 1 : 0.7),
                              const Color(0xFF15122B),
                            )
                          : const Color(0xFF15122B),
                      borderRadius: const BorderRadius.vertical(
                        bottom: Radius.circular(6),
                      ),
                    ),
                  ),
                ),
              );
            }
          }
          return ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: ColoredBox(
              color: scheme.outline,
              child: Stack(children: children),
            ),
          );
        },
      ),
    );
  }
}

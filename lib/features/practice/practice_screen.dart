import 'package:material_ui/material_ui.dart';

import '../../core/layout/responsive.dart';
import '../../core/widgets/common.dart';
import '../feature_catalog.dart';

/// Menú de práctica: escala, primera y segunda voz, calentamiento.
class PracticeScreen extends StatelessWidget {
  const PracticeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Practicar',
      subtitle: 'Entrena tu oído y tu voz con guía en tiempo real.',
      children: [
        ResponsiveGrid(
          minItemWidth: 280,
          maxColumns: 3,
          children: [for (final f in Features.practice) FeatureCard(f)],
        ),
      ],
    );
  }
}

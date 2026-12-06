import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/feature_catalog.dart';
import '../layout/responsive.dart';

/// Página estándar: barra superior + contenido centrado y desplazable.
class AppPage extends StatelessWidget {
  const AppPage({
    super.key,
    required this.title,
    required this.children,
    this.subtitle,
    this.actions,
    this.maxWidth = 1200,
    this.bottom,
  });

  final String title;
  final String? subtitle;
  final List<Widget> children;
  final List<Widget>? actions;
  final double maxWidth;
  final Widget? bottom;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [...?actions, const SizedBox(width: 8)],
      ),
      bottomNavigationBar: bottom,
      body: SingleChildScrollView(
        child: ResponsiveContent(
          maxWidth: maxWidth,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (subtitle != null) ...[
                Text(
                  subtitle!,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 24),
              ],
              ...children,
            ],
          ),
        ),
      ),
    );
  }
}

/// Título de sección con acción opcional.
class SectionHeader extends StatelessWidget {
  const SectionHeader(this.title, {super.key, this.action});

  final String title;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 12),
      child: Row(
        children: [
          Expanded(
            child: Text(title, style: Theme.of(context).textTheme.titleLarge),
          ),
          ?action,
        ],
      ),
    );
  }
}

/// Icono dentro de un cuadro redondeado con el color de la función.
class FeatureIcon extends StatelessWidget {
  const FeatureIcon(this.icon, this.color, {super.key, this.size = 48});

  final IconData icon;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(size * 0.3),
      ),
      child: Icon(icon, color: color, size: size * 0.52),
    );
  }
}

/// Tarjeta de acceso a una función.
class FeatureCard extends StatelessWidget {
  const FeatureCard(this.feature, {super.key, this.dense = false});

  final AppFeature feature;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.go(feature.route),
        child: Padding(
          padding: EdgeInsets.all(dense ? 16 : 20),
          child: dense
              ? Row(
                  children: [
                    FeatureIcon(feature.icon, feature.color, size: 44),
                    const SizedBox(width: 16),
                    Expanded(child: _texts(theme)),
                    Icon(
                      Icons.chevron_right_rounded,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        FeatureIcon(feature.icon, feature.color),
                        const Spacer(),
                        Icon(
                          Icons.arrow_outward_rounded,
                          size: 20,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    _texts(theme),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _texts(ThemeData theme) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(feature.title, style: theme.textTheme.titleMedium),
      const SizedBox(height: 4),
      Text(
        feature.subtitle,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    ],
  );
}

/// Aviso de que la función aún no está conectada al motor de audio.
class PreviewBanner extends StatelessWidget {
  const PreviewBanner({super.key, this.text});

  final String? text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: scheme.primary.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: scheme.primary.withValues(alpha: 0.25)),
      ),
      child: Row(
        children: [
          Icon(Icons.auto_awesome_rounded, size: 18, color: scheme.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text ??
                  'Vista previa del diseño. El motor de audio se conecta en la siguiente etapa.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}

void showComingSoon(BuildContext context, [String? what]) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(
          '${what ?? 'Esta función'} se activa cuando conectemos el micrófono y el motor de audio.',
        ),
      ),
    );
}

/// Chips de selección única desplazables.
class ChoiceChips extends StatelessWidget {
  const ChoiceChips({
    super.key,
    required this.options,
    required this.selected,
    required this.onSelected,
  });

  final List<String> options;
  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (var i = 0; i < options.length; i++)
          ChoiceChip(
            label: Text(options[i]),
            selected: i == selected,
            onSelected: (_) => onSelected(i),
          ),
      ],
    );
  }
}

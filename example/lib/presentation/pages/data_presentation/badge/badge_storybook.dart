import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';

const _badgeBuildersAll = <String>['', 'secondary', 'destructive', 'outline'];
const _badgeBuilderDefaultOnly = <String>[''];

/// Contextos reais de apresentação do [TrBadge] no preview interativo.
enum BadgePresentationContext {
  orderStatus(
    label: 'Status de pedido',
    caption:
        'Comunica o estado de um pedido (pago, em análise, recusado) em uma lista.',
  ),
  tags(
    label: 'Categorias',
    caption:
        'Rotula categorias e atributos de um item em um catálogo ou ficha.',
  ),
  notifications(
    label: 'Notificações',
    caption:
        'Exibe contadores e indicadores de pendência junto de um título.',
  ),
  standalone(
    label: 'Isolado',
    caption:
        'Visualização focada da pílula sobre superfície neutra para inspeção.',
  );

  const BadgePresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _BadgeQuickPreset {
  const _BadgeQuickPreset({
    required this.title,
    required this.constructorName,
    required this.variant,
    required this.label,
    required this.showLeading,
    required this.showTrailing,
    required this.semanticsLabel,
    required this.context,
  });

  final String title;
  final String constructorName;
  final TrBadgeVariant variant;
  final String label;
  final bool showLeading;
  final bool showTrailing;
  final String? semanticsLabel;
  final BadgePresentationContext context;
}

const _quickPresets = <_BadgeQuickPreset>[
  _BadgeQuickPreset(
    title: 'Destaque',
    constructorName: '',
    variant: TrBadgeVariant.primary,
    label: 'Novo',
    showLeading: true,
    showTrailing: false,
    semanticsLabel: null,
    context: BadgePresentationContext.tags,
  ),
  _BadgeQuickPreset(
    title: 'Em análise',
    constructorName: 'secondary',
    variant: TrBadgeVariant.secondary,
    label: 'Em análise',
    showLeading: false,
    showTrailing: false,
    semanticsLabel: null,
    context: BadgePresentationContext.orderStatus,
  ),
  _BadgeQuickPreset(
    title: 'Crítico',
    constructorName: 'destructive',
    variant: TrBadgeVariant.destructive,
    label: 'Recusado',
    showLeading: true,
    showTrailing: false,
    semanticsLabel: 'Pagamento recusado',
    context: BadgePresentationContext.orderStatus,
  ),
  _BadgeQuickPreset(
    title: 'Rascunho',
    constructorName: 'outline',
    variant: TrBadgeVariant.outline,
    label: 'Rascunho',
    showLeading: false,
    showTrailing: false,
    semanticsLabel: null,
    context: BadgePresentationContext.tags,
  ),
  _BadgeQuickPreset(
    title: 'Contador',
    constructorName: '',
    variant: TrBadgeVariant.primary,
    label: '3',
    showLeading: false,
    showTrailing: false,
    semanticsLabel: '3 notificações não lidas',
    context: BadgePresentationContext.notifications,
  ),
];

List<AttributeModel> _buildBadgeAttributes() {
  return <AttributeModel>[
    AttributeModel.enumType(
      name: 'variant',
      description: 'Variante semântica do construtor padrão.',
      selectedValue: TrBadgeVariant.primary,
      values: TrBadgeVariant.values,
      builders: _badgeBuilderDefaultOnly,
    ),
    AttributeModel.string(
      name: 'label',
      description: 'Texto curto exibido dentro do badge.',
      selectedValue: 'Novo',
      builders: _badgeBuildersAll,
    ),
    AttributeModel(
      name: 'showLeading',
      type: 'bool',
      description: 'Exibe ícone à esquerda do rótulo.',
      selectedValue: VariableOption(value: true),
      builders: _badgeBuildersAll,
    ),
    AttributeModel(
      name: 'showTrailing',
      type: 'bool',
      description: 'Exibe ícone à direita do rótulo.',
      selectedValue: VariableOption(value: false),
      builders: _badgeBuildersAll,
    ),
    AttributeModel.string(
      name: 'semanticsLabel',
      description: 'Rótulo acessível explícito (vazio/nulo = usa o texto).',
      selectedValue: null,
      canBeNull: true,
      builders: _badgeBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrBadge].
class BadgeStorybookPage extends StatefulWidget {
  /// Cria uma [BadgeStorybookPage].
  const BadgeStorybookPage({super.key});

  @override
  Storybook<BadgeStorybookPage> createState() => _BadgeStorybookPageState();
}

class _BadgeStorybookPageState extends Storybook<BadgeStorybookPage>
    with TrStorybookThemeMixin<BadgeStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<BadgePresentationContext> _presentationContext =
      ValueNotifier<BadgePresentationContext>(
        BadgePresentationContext.orderStatus,
      );

  @override
  void initState() {
    super.initState();
    multipleThemeSettings = MultipleThemeSettings(
      selectableThemes: <ThemeSettings>[
        ThemeSettings(
          title: 'Trama UI (claro / escuro)',
          light: TrTheme.light(),
          dark: TrTheme.dark(),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _presentationContext.dispose();
    super.dispose();
  }

  T? _knob<T>(String name) => getWhereAttribut(name) as T?;

  @override
  late final List<AttributeModel> attributes = _buildBadgeAttributes();

  @override
  String get title => 'TrBadge';

  @override
  String get description =>
      'Pílula compacta de status e categorização com 4 variantes semânticas '
      '(primary, secondary, destructive e outline) derivadas de TrTheme.';

  @override
  String get nameObjectInDisplay => 'TrBadge';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() {
      _previewTheme = multipleThemeSettings.selectedThemes.currentTheme();
    });
  }

  void _setAttribute(String name, dynamic value) {
    final attr = attributes.firstWhere((item) => item.name == name);
    if (value == null) {
      attr.selectedValue = VariableOption(value: null);
    } else if (value is Enum) {
      attr.selectedValue = VariableOption(
        value: value,
        textInDisplay: '$value',
        textInSelectedOptions: value.name,
      );
    } else {
      attr.selectedValue = VariableOption(value: value);
    }
  }

  void _applyQuickPreset(_BadgeQuickPreset preset) {
    selectedConstructor = preset.constructorName;
    _setAttribute('variant', preset.variant);
    _setAttribute('label', preset.label);
    _setAttribute('showLeading', preset.showLeading);
    _setAttribute('showTrailing', preset.showTrailing);
    _setAttribute('semanticsLabel', preset.semanticsLabel);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    final ds = TrTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          'Cenários prontos',
          style: ds.typography.titleSmall.copyWith(
            color: ds.colors.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: ds.spacing.xxs),
        Text(
          'Aplica variantes, rótulos e ícones reais de produto.',
          style: ds.typography.bodySmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
        SizedBox(height: ds.spacing.xs),
        Wrap(
          spacing: ds.spacing.xs,
          runSpacing: ds.spacing.xs,
          children: <Widget>[
            for (final preset in _quickPresets)
              _StoryOptionChip(
                label: preset.title,
                onTap: () => _applyQuickPreset(preset),
              ),
          ],
        ),
      ],
    );
  }

  TrBadge _buildActiveBadge(TrTheme ds) {
    final rawLabel = _knob<String>('label');
    final label = (rawLabel != null && rawLabel.isNotEmpty) ? rawLabel : '—';
    final showLeading = _knob<bool>('showLeading') ?? false;
    final showTrailing = _knob<bool>('showTrailing') ?? false;
    final rawSemantics = _knob<String>('semanticsLabel');
    final semanticsLabel = (rawSemantics != null && rawSemantics.isNotEmpty)
        ? rawSemantics
        : null;

    final variant =
        _knob<TrBadgeVariant>('variant') ?? TrBadgeVariant.primary;

    final Widget? leading = showLeading
        ? TrIcon(
            variant == TrBadgeVariant.destructive
                ? TrIcons.error
                : TrIcons.tag,
          )
        : null;
    final Widget? trailing = showTrailing
        ? TrIcon(TrIcons.checkCircle)
        : null;

    final child = Text(label);

    return switch (selectedConstructor) {
      'secondary' => TrBadge.secondary(
        leading: leading,
        trailing: trailing,
        semanticsLabel: semanticsLabel,
        child: child,
      ),
      'destructive' => TrBadge.destructive(
        leading: leading,
        trailing: trailing,
        semanticsLabel: semanticsLabel,
        child: child,
      ),
      'outline' => TrBadge.outline(
        leading: leading,
        trailing: trailing,
        semanticsLabel: semanticsLabel,
        child: child,
      ),
      _ => TrBadge(
        variant: variant,
        leading: leading,
        trailing: trailing,
        semanticsLabel: semanticsLabel,
        child: child,
      ),
    };
  }

  Widget _buildFrame({
    required TrTheme ds,
    required BadgePresentationContext context,
    required TrBadge badge,
  }) {
    if (context == BadgePresentationContext.standalone) {
      return _buildSurfaceCard(ds, child: Center(child: badge));
    }

    final Widget body = switch (context) {
      BadgePresentationContext.orderStatus => Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  'Pedido #4821',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: ds.typography.titleSmall.copyWith(
                    color: ds.colors.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: ds.spacing.xxs),
                Text(
                  'Cartão final 4821 • R\$ 240,00',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: ds.typography.bodySmall.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: ds.spacing.sm),
          badge,
        ],
      ),
      BadgePresentationContext.tags => Wrap(
        spacing: ds.spacing.xs,
        runSpacing: ds.spacing.xs,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: <Widget>[
          Text(
            'Fone Bluetooth X2',
            style: ds.typography.bodyMedium.copyWith(
              color: ds.colors.onSurface,
            ),
          ),
          badge,
        ],
      ),
      BadgePresentationContext.notifications => Row(
        children: <Widget>[
          TrIcon(TrIcons.notifications, color: ds.colors.onSurfaceVariant),
          SizedBox(width: ds.spacing.xs),
          Expanded(
            child: Text(
              'Notificações não lidas',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: ds.typography.bodyMedium.copyWith(
                color: ds.colors.onSurface,
              ),
            ),
          ),
          SizedBox(width: ds.spacing.sm),
          badge,
        ],
      ),
      BadgePresentationContext.standalone => badge,
    };

    return _buildSurfaceCard(ds, child: body);
  }

  Widget _buildSurfaceCard(TrTheme ds, {required Widget child}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surface,
        borderRadius: ds.borderRadius.md,
        border: Border.all(color: ds.colors.outlineVariant),
      ),
      child: child,
    );
  }

  Widget _buildContextSelector(
    TrTheme ds,
    BadgePresentationContext activeContext,
  ) {
    return Wrap(
      spacing: ds.spacing.xs,
      runSpacing: ds.spacing.xs,
      children: <Widget>[
        for (final scenario in BadgePresentationContext.values)
          GestureDetector(
            onTap: () => _presentationContext.value = scenario,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              padding: EdgeInsets.symmetric(
                horizontal: ds.spacing.sm,
                vertical: ds.spacing.xxs + 2,
              ),
              decoration: BoxDecoration(
                color: activeContext == scenario
                    ? ds.colors.primaryContainer
                    : ds.colors.surface,
                borderRadius: ds.borderRadius.sm,
                border: Border.all(
                  color: activeContext == scenario
                      ? ds.colors.primary
                      : ds.colors.outlineVariant,
                ),
              ),
              child: Text(
                scenario.label,
                style: ds.typography.labelSmall.copyWith(
                  color: activeContext == scenario
                      ? ds.colors.onPrimaryContainer
                      : ds.colors.onSurfaceVariant,
                  fontWeight: activeContext == scenario
                      ? FontWeight.w600
                      : FontWeight.w500,
                ),
              ),
            ),
          ),
      ],
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    final effectiveTheme = _previewTheme ?? Theme.of(context);

    return Theme(
      data: effectiveTheme,
      child: Builder(
        builder: (previewContext) {
          final ds = TrTheme.of(previewContext);

          return Scaffold(
            backgroundColor: ds.colors.background,
            body: ValueListenableBuilder<BadgePresentationContext>(
              valueListenable: _presentationContext,
              builder: (context, scenario, _) {
                final badge = _buildActiveBadge(ds);

                return Center(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(ds.spacing.md),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 440),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          _buildContextSelector(ds, scenario),
                          SizedBox(height: ds.spacing.sm),
                          _buildFrame(ds: ds, context: scenario, badge: badge),
                          SizedBox(height: ds.spacing.xs),
                          Text(
                            scenario.caption,
                            style: ds.typography.bodySmall.copyWith(
                              color: ds.colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  @override
  String updatePreviewCode(
    List<AttributeModel> attributes, {
    int level = 1,
    String? newNameClass,
    required String selectedConstructor,
  }) {
    super.updatePreviewCode(
      attributes,
      level: level,
      newNameClass: newNameClass,
      selectedConstructor: selectedConstructor,
    );
    final label = _knob<String>('label') ?? 'Novo';
    final showLeading = _knob<bool>('showLeading') ?? false;
    final showTrailing = _knob<bool>('showTrailing') ?? false;
    final semantics = _knob<String>('semanticsLabel');
    final variant =
        _knob<TrBadgeVariant>('variant') ?? TrBadgeVariant.primary;

    final suffix = selectedConstructor.isEmpty ? '' : '.$selectedConstructor';
    final lines = <String>[
      'TrBadge$suffix(',
      if (selectedConstructor.isEmpty)
        '  variant: TrBadgeVariant.${variant.name},',
      if (showLeading) '  leading: const Icon(Icons.tag),',
      if (showTrailing) '  trailing: const Icon(Icons.check_circle),',
      if (semantics != null && semantics.isNotEmpty)
        "  semanticsLabel: '$semantics',",
      "  child: const Text('$label'),",
      ')',
    ];
    return lines.join('\n');
  }
}

class _StoryOptionChip extends StatelessWidget {
  const _StoryOptionChip({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = StorybookThemeScope.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: theme.chipUnselectedBackgroundColor,
          borderRadius: theme.chipBorderRadius,
          border: Border.all(
            color: theme.chipBorderColor,
            width: theme.chipBorderWidth,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: theme.chipUnselectedTextColor,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

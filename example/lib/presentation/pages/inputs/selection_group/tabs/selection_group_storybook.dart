// ignore_for_file: deprecated_member_use

import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _selectionGroupBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrSelectionGroup`.
final class SelectionGroupStorybook
    extends ComponentStorybookTab<TrSelectionGroup<String>> {
  /// Cria uma [SelectionGroupStorybook].
  const SelectionGroupStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrSelectionGroup<String>>> get contexts =>
      [
        DocumentationStorybookContext<TrSelectionGroup<String>>(
          id: 'dashboard',
          label: 'Dashboard',
          caption: 'Filtro de período no cabeçalho de um painel financeiro.',
          contextBuilder: (context, component) {
            final ds = TrTheme.of(context);
            return StorybookSurfaceCard(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Receita do período',
                    style: ds.typography.titleSmall.copyWith(
                      color: ds.colors.onSurface,
                    ),
                  ),
                  SizedBox(height: ds.spacing.sm),
                  component,
                ],
              ),
            );
          },
        ),
        DocumentationStorybookContext<TrSelectionGroup<String>>(
          id: 'billing',
          label: 'Assinatura',
          caption: 'Alternância de frequência de pagamento na tela de planos.',
          contextBuilder: (context, component) {
            final ds = TrTheme.of(context);
            return StorybookSurfaceCard(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Plano Profissional',
                    style: ds.typography.titleSmall.copyWith(
                      color: ds.colors.onSurface,
                    ),
                  ),
                  SizedBox(height: ds.spacing.sm),
                  component,
                ],
              ),
            );
          },
        ),
        DocumentationStorybookContext<TrSelectionGroup<String>>(
          id: 'checkout',
          label: 'Checkout',
          caption: 'Escolha rápida entre entrega e retirada na finalização.',
          contextBuilder: (context, component) {
            final ds = TrTheme.of(context);
            return StorybookSurfaceCard(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Recebimento do pedido',
                    style: ds.typography.titleSmall.copyWith(
                      color: ds.colors.onSurface,
                    ),
                  ),
                  SizedBox(height: ds.spacing.sm),
                  component,
                ],
              ),
            );
          },
        ),
      ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: '7 dias',
      description: 'Primeiro segmento ativo.',
    ),
    DocumentationStorybookScenario(
      name: '30 dias',
      description: 'Segmento central ativo.',
    ),
    DocumentationStorybookScenario(
      name: '90 dias',
      description: 'Último segmento ativo.',
    ),
    DocumentationStorybookScenario(
      name: 'Sem seleção',
      description: 'Estado neutro sem item selecionado.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrSelectionGroup<String>> spec,
  ) {
    return _SelectionGroupStorybookView(spec: spec);
  }
}

class _SelectionGroupStorybookView extends StatefulWidget {
  const _SelectionGroupStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrSelectionGroup<String>> spec;

  @override
  Storybook<_SelectionGroupStorybookView> createState() =>
      _SelectionGroupStorybookViewState();
}

class _SelectionGroupStorybookViewState
    extends Storybook<_SelectionGroupStorybookView>
    with TrStorybookThemeMixin<_SelectionGroupStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<
    DocumentationStorybookContext<TrSelectionGroup<String>>
  >
  _presentationContext = ValueNotifier(widget.spec.contexts.first);

  @override
  void initState() {
    super.initState();
    multipleThemeSettings = MultipleThemeSettings(
      selectableThemes: <ThemeSettings>[
        ThemeSettings(
          title: 'Trama UI (claro / escuro)',
          light: trStorybookFmTheme(TrTheme.light()),
          dark: trStorybookFmTheme(TrTheme.dark()),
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
  late final List<AttributeModel> attributes = <AttributeModel>[
    AttributeModel(
      name: 'selectedValue',
      type: 'String?',
      description: 'Valor selecionado no grupo.',
      selectedValue: VariableOption(value: '30d', textInDisplay: "'30d'"),
      builders: _selectionGroupBuildersAll,
    ),
  ];

  @override
  String get title => 'TrSelectionGroup';

  @override
  String get description =>
      'Controle segmentado horizontal para seleção única entre poucas opções.';

  @override
  String get nameObjectInDisplay => 'TrSelectionGroup';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() => _previewTheme = null);
  }

  void _setSelected(String? value) {
    final attr = attributes.firstWhere((item) => item.name == 'selectedValue');
    attr.selectedValue = VariableOption(
      value: value,
      textInDisplay: value == null ? 'null' : "'$value'",
    );
  }

  void _applyScenario(int index) {
    switch (index) {
      case 0:
        _setSelected('7d');
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setSelected('30d');
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setSelected('90d');
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setSelected(null);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrSelectionGroup.',
      presets: <StorybookQuickPreset>[
        for (var i = 0; i < widget.spec.scenarios.length; i++)
          StorybookQuickPreset(
            label: widget.spec.scenarios[i].name,
            onTap: () => _applyScenario(i),
          ),
      ],
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    final selectedValue = _knob<String?>('selectedValue');

    return StorybookPreviewScaffold<
      DocumentationStorybookContext<TrSelectionGroup<String>>
    >(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrSelectionGroup<String>(
          items: [
            TrSelectionItem<String>(value: '7d', label: '7 dias'),
            TrSelectionItem<String>(value: '30d', label: '30 dias'),
            TrSelectionItem<String>(value: '90d', label: '90 dias'),
          ],
          selectedValue: selectedValue,
          onChanged: (value) {
            _setSelected(value);
            onUpdateAttributes(attributes);
            setState(() {});
          },
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}

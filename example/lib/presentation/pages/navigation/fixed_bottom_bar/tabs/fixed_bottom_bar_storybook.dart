import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _fixedBottomBarBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrFixedBottomBar`.
final class FixedBottomBarStorybook
    extends ComponentStorybookTab<TrFixedBottomBar> {
  /// Cria uma [FixedBottomBarStorybook].
  const FixedBottomBarStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrFixedBottomBar>> get contexts => [
    DocumentationStorybookContext<TrFixedBottomBar>(
      id: 'form_footer',
      label: 'Rodapé de Formulário',
      caption: 'Barra fixa abaixo de campos de cadastro.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: ds.colors.outlineVariant),
              borderRadius: ds.borderRadius.md,
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: EdgeInsets.all(ds.spacing.md),
                  child: Text(
                    'Campos do formulário acima do rodapé fixo',
                    style: ds.typography.bodySmall.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                ),
                component,
              ],
            ),
          ),
        );
      },
    ),
    DocumentationStorybookContext<TrFixedBottomBar>(
      id: 'checkout',
      label: 'Checkout / Confirmação',
      caption: 'Resumo de pedido com ação de confirmação.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: ds.colors.outlineVariant),
              borderRadius: ds.borderRadius.md,
            ),
            clipBehavior: Clip.antiAlias,
            child: component,
          ),
        );
      },
    ),
    DocumentationStorybookContext<TrFixedBottomBar>(
      id: 'mobile_sheet',
      label: 'Folha Mobile',
      caption: 'Largura compacta simulando tela mobile.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Center(
            child: Container(
              width: 340,
              decoration: BoxDecoration(
                border: Border.all(color: ds.colors.outlineVariant),
                borderRadius: ds.borderRadius.md,
              ),
              clipBehavior: Clip.antiAlias,
              child: component,
            ),
          ),
        );
      },
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Row padrão',
      description: 'Ações lado a lado para salvar ou cancelar.',
    ),
    DocumentationStorybookScenario(
      name: 'Column com texto',
      description: 'Botões empilhados com legenda informativa.',
    ),
    DocumentationStorybookScenario(
      name: 'Loading positivo',
      description: 'Simula envio em andamento.',
    ),
    DocumentationStorybookScenario(
      name: 'Isolado',
      description: 'Inspeção direta do componente.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrFixedBottomBar> spec,
  ) {
    return _FixedBottomBarStorybookView(spec: spec);
  }
}

class _FixedBottomBarStorybookView extends StatefulWidget {
  const _FixedBottomBarStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrFixedBottomBar> spec;

  @override
  Storybook<_FixedBottomBarStorybookView> createState() =>
      _FixedBottomBarStorybookViewState();
}

class _FixedBottomBarStorybookViewState
    extends Storybook<_FixedBottomBarStorybookView>
    with TrStorybookThemeMixin<_FixedBottomBarStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrFixedBottomBar>>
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
      name: 'isColumn',
      type: 'bool',
      description: 'Alterna entre row (false) e column (true).',
      selectedValue: VariableOption(value: false),
      builders: _fixedBottomBarBuildersAll,
    ),
    AttributeModel(
      name: 'isLoadingPositive',
      type: 'bool',
      description: 'Ativa spinner de carregamento no botão positivo.',
      selectedValue: VariableOption(value: false),
      builders: _fixedBottomBarBuildersAll,
    ),
    AttributeModel(
      name: 'showInfoText',
      type: 'bool',
      description: 'Exibe legenda informativa acima dos botões.',
      selectedValue: VariableOption(value: false),
      builders: _fixedBottomBarBuildersAll,
    ),
  ];

  @override
  String get title => 'TrFixedBottomBar';

  @override
  String get description =>
      'Barra de ações fixa no rodapé com suporte a linha, coluna e loading.';

  @override
  String get nameObjectInDisplay => 'TrFixedBottomBar';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() => _previewTheme = null);
  }

  void _setAttribute(String name, dynamic value) {
    final attr = attributes.firstWhere((item) => item.name == name);
    attr.selectedValue = VariableOption(value: value);
  }

  void _applyScenario(int index) {
    switch (index) {
      case 0:
        _setAttribute('isColumn', false);
        _setAttribute('isLoadingPositive', false);
        _setAttribute('showInfoText', false);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('isColumn', true);
        _setAttribute('isLoadingPositive', false);
        _setAttribute('showInfoText', true);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('isColumn', false);
        _setAttribute('isLoadingPositive', true);
        _setAttribute('showInfoText', false);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('isColumn', false);
        _setAttribute('isLoadingPositive', false);
        _setAttribute('showInfoText', false);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrFixedBottomBar.',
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
    final isColumn = _knob<bool>('isColumn') ?? false;
    final isLoadingPositive = _knob<bool>('isLoadingPositive') ?? false;
    final showInfoText = _knob<bool>('showInfoText') ?? false;

    return StorybookPreviewScaffold<
      DocumentationStorybookContext<TrFixedBottomBar>
    >(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrFixedBottomBar(
          style: isColumn
              ? TrFixedBottomBarStyle.column
              : TrFixedBottomBarStyle.row,
          text: showInfoText ? 'Confirme os dados antes de continuar.' : null,
          textNegative: 'Cancelar',
          onPressedNegative: () {},
          textPositive: isLoadingPositive ? 'Salvando...' : 'Salvar',
          onPressedPositive: () {},
          isLoadingPositive: isLoadingPositive,
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}

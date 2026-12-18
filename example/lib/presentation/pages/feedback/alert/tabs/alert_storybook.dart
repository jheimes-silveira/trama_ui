import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _alertBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrAlert`.
final class AlertStorybook extends ComponentStorybookTab<TrAlert> {
  /// Cria uma [AlertStorybook].
  const AlertStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrAlert>> get contexts => [
    DocumentationStorybookContext<TrAlert>(
      id: 'checkout',
      label: 'Formulário de Checkout',
      caption: 'Banner exibido acima dos campos de pagamento.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Finalizar pagamento',
                style: ds.typography.titleMedium.copyWith(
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
    DocumentationStorybookContext<TrAlert>(
      id: 'settings',
      label: 'Configurações Fiscais',
      caption: 'Aviso contextual no topo da seção de certificados.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Certificado Digital A1',
                style: ds.typography.titleMedium.copyWith(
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
    DocumentationStorybookContext<TrAlert>(
      id: 'import',
      label: 'Resumo de Importação',
      caption: 'Feedback inline após processamento de planilha.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Importar catálogo (.csv)',
                style: ds.typography.titleMedium.copyWith(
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
      name: 'Informativo',
      description: 'Variante default_ com título e subtítulo.',
    ),
    DocumentationStorybookScenario(
      name: 'Sucesso',
      description: 'Variante success após importação concluída.',
    ),
    DocumentationStorybookScenario(
      name: 'Aviso',
      description: 'Variante warning para certificado próximo do vencimento.',
    ),
    DocumentationStorybookScenario(
      name: 'Destrutivo',
      description: 'Variante destructive para falha de pagamento.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrAlert> spec,
  ) {
    return _AlertStorybookView(spec: spec);
  }
}

class _AlertStorybookView extends StatefulWidget {
  const _AlertStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrAlert> spec;

  @override
  Storybook<_AlertStorybookView> createState() => _AlertStorybookViewState();
}

class _AlertStorybookViewState extends Storybook<_AlertStorybookView>
    with TrStorybookThemeMixin<_AlertStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrAlert>>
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
      name: 'title',
      type: 'String',
      description: 'Texto principal exibido no alerta.',
      selectedValue: VariableOption(value: 'Sincronização em andamento'),
      builders: _alertBuildersAll,
    ),
    AttributeModel(
      name: 'subtitle',
      type: 'String',
      description: 'Texto complementar exibido abaixo do título.',
      selectedValue: VariableOption(
        value: 'Os registros estão sendo atualizados em segundo plano.',
      ),
      builders: _alertBuildersAll,
    ),
    AttributeModel(
      name: 'showSubtitle',
      type: 'bool',
      description: 'Controla a exibição do subtítulo.',
      selectedValue: VariableOption(value: true),
      builders: _alertBuildersAll,
    ),
    AttributeModel(
      name: 'variantIndex',
      type: 'int',
      description: '0=default_, 1=destructive, 2=warning, 3=success.',
      selectedValue: VariableOption(value: 0),
      builders: _alertBuildersAll,
    ),
  ];

  @override
  String get title => 'TrAlert';

  @override
  String get description =>
      'Banner de feedback contextual com variantes semânticas.';

  @override
  String get nameObjectInDisplay => 'TrAlert';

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
        _setAttribute('variantIndex', 0);
        _setAttribute('title', 'Sincronização em andamento');
        _setAttribute(
          'subtitle',
          'Os registros estão sendo atualizados em segundo plano.',
        );
        _setAttribute('showSubtitle', true);
        _presentationContext.value = widget.spec.contexts.last;
      case 1:
        _setAttribute('variantIndex', 3);
        _setAttribute('title', '148 produtos importados');
        _setAttribute('subtitle', 'Catálogo atualizado nos pontos de venda.');
        _setAttribute('showSubtitle', true);
        _presentationContext.value = widget.spec.contexts[2];
      case 2:
        _setAttribute('variantIndex', 2);
        _setAttribute('title', 'Certificado expira em 5 dias');
        _setAttribute(
          'subtitle',
          'Envie o novo arquivo A1 para evitar falhas.',
        );
        _setAttribute('showSubtitle', true);
        _presentationContext.value = widget.spec.contexts[1];
      default:
        _setAttribute('variantIndex', 1);
        _setAttribute('title', 'Pagamento não autorizado');
        _setAttribute(
          'subtitle',
          'Revise os dados do cartão ou tente outro meio.',
        );
        _setAttribute('showSubtitle', true);
        _presentationContext.value = widget.spec.contexts[0];
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrAlert.',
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
    final titleText = _knob<String>('title') ?? 'Sincronização em andamento';
    final subtitleText = _knob<String>('subtitle') ?? '';
    final showSubtitle = _knob<bool>('showSubtitle') ?? true;
    final variantIdx = (_knob<int>('variantIndex') ?? 0).clamp(
      0,
      TrAlertVariant.values.length - 1,
    );
    final variant = TrAlertVariant.values[variantIdx];

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrAlert>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrAlert(
          title: Text(titleText),
          subtitle: showSubtitle && subtitleText.isNotEmpty
              ? Text(subtitleText)
              : null,
          variant: variant,
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _inputBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrTextField` (Input).
final class InputStorybook extends ComponentStorybookTab<TrTextField> {
  /// Cria uma [InputStorybook].
  const InputStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrTextField>> get contexts => [
    DocumentationStorybookContext<TrTextField>(
      id: 'signup',
      label: 'Cadastro',
      caption: 'Campo de identificação em formulário de criação de conta.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Criar conta',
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
    DocumentationStorybookContext<TrTextField>(
      id: 'checkout',
      label: 'Checkout',
      caption: 'Entrada de dados de contato na finalização do pedido.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Dados de entrega',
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
    DocumentationStorybookContext<TrTextField>(
      id: 'settings',
      label: 'Configurações',
      caption: 'Edição de informação cadastral nas preferências do usuário.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Preferências da conta',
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
      name: 'Padrão',
      description: 'Campo editável com botão de limpar.',
    ),
    DocumentationStorybookScenario(
      name: 'Com erro',
      description: 'Exibe borda e mensagem de validação.',
    ),
    DocumentationStorybookScenario(
      name: 'Somente leitura',
      description: 'Texto selecionável sem permissão de edição.',
    ),
    DocumentationStorybookScenario(
      name: 'Desabilitado',
      description: 'Campo bloqueado para interação.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrTextField> spec,
  ) {
    return _InputStorybookView(spec: spec);
  }
}

class _InputStorybookView extends StatefulWidget {
  const _InputStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrTextField> spec;

  @override
  Storybook<_InputStorybookView> createState() => _InputStorybookViewState();
}

class _InputStorybookViewState extends Storybook<_InputStorybookView>
    with TrStorybookThemeMixin<_InputStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrTextField>>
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
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita o campo.',
      selectedValue: VariableOption(value: true),
      builders: _inputBuildersAll,
    ),
    AttributeModel(
      name: 'readOnly',
      type: 'bool',
      description: 'Define o campo como somente leitura.',
      selectedValue: VariableOption(value: false),
      builders: _inputBuildersAll,
    ),
    AttributeModel(
      name: 'clearable',
      type: 'bool',
      description: 'Exibe botão de limpar quando há texto.',
      selectedValue: VariableOption(value: true),
      builders: _inputBuildersAll,
    ),
    AttributeModel(
      name: 'hasError',
      type: 'bool',
      description: 'Simula estado de erro de validação.',
      selectedValue: VariableOption(value: false),
      builders: _inputBuildersAll,
    ),
  ];

  @override
  String get title => 'TrTextField';

  @override
  String get description =>
      'Campo de entrada de texto com TrLabel integrado, estados de validação e '
      'limpeza rápida.';

  @override
  String get nameObjectInDisplay => 'TrTextField';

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
        _setAttribute('enabled', true);
        _setAttribute('readOnly', false);
        _setAttribute('clearable', true);
        _setAttribute('hasError', false);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('enabled', true);
        _setAttribute('readOnly', false);
        _setAttribute('clearable', true);
        _setAttribute('hasError', true);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('enabled', true);
        _setAttribute('readOnly', true);
        _setAttribute('clearable', false);
        _setAttribute('hasError', false);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('enabled', false);
        _setAttribute('readOnly', false);
        _setAttribute('clearable', false);
        _setAttribute('hasError', false);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar estados do TrTextField.',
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
    final enabled = _knob<bool>('enabled') ?? true;
    final readOnly = _knob<bool>('readOnly') ?? false;
    final clearable = _knob<bool>('clearable') ?? true;
    final hasError = _knob<bool>('hasError') ?? false;

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrTextField>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrTextField(
          label: const Text('E-mail corporativo'),
          hint: 'nome@empresa.com.br',
          initialValue: 'contato@trama.dev',
          description: const Text('Usado para notificações da conta.'),
          error: hasError ? const Text('Informe um e-mail válido.') : null,
          enabled: enabled,
          readOnly: readOnly,
          clearable: clearable,
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

/// Construtores disponíveis em [TrSelectGroup].
const _selectGroupBuildersAll = <String>['', 'radio', 'checkbox'];

/// Contextos reais de apresentação do [TrSelectGroup] no preview interativo.
enum SelectGroupPresentationContext {
  plan(
    label: 'Plano',
    caption: 'Seleção exclusiva de plano de assinatura (modo rádio).',
  ),
  channels(
    label: 'Canais',
    caption: 'Múltipla escolha de canais de notificação (modo checkbox).',
  ),
  permissions(
    label: 'Permissões',
    caption: 'Conjunto de permissões de um perfil, com item restrito.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do grupo sobre superfície neutra.',
  );

  const SelectGroupPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _SelectGroupQuickPreset {
  const _SelectGroupQuickPreset({
    required this.title,
    required this.constructorName,
    required this.enabled,
    required this.showLabel,
    required this.showDescription,
    required this.showError,
    required this.disabledItem,
    required this.semanticsLabel,
    required this.context,
  });

  final String title;
  final String constructorName;
  final bool enabled;
  final bool showLabel;
  final bool showDescription;
  final bool showError;
  final bool disabledItem;
  final String? semanticsLabel;
  final SelectGroupPresentationContext context;
}

const _quickPresets = <_SelectGroupQuickPreset>[
  _SelectGroupQuickPreset(
    title: 'Plano (rádio)',
    constructorName: 'radio',
    enabled: true,
    showLabel: true,
    showDescription: true,
    showError: false,
    disabledItem: false,
    semanticsLabel: null,
    context: SelectGroupPresentationContext.plan,
  ),
  _SelectGroupQuickPreset(
    title: 'Canais (checkbox)',
    constructorName: 'checkbox',
    enabled: true,
    showLabel: true,
    showDescription: true,
    showError: false,
    disabledItem: false,
    semanticsLabel: null,
    context: SelectGroupPresentationContext.channels,
  ),
  _SelectGroupQuickPreset(
    title: 'Permissões',
    constructorName: 'checkbox',
    enabled: true,
    showLabel: true,
    showDescription: true,
    showError: false,
    disabledItem: true,
    semanticsLabel: 'Permissões do perfil selecionado',
    context: SelectGroupPresentationContext.permissions,
  ),
  _SelectGroupQuickPreset(
    title: 'Erro de validação',
    constructorName: 'checkbox',
    enabled: true,
    showLabel: true,
    showDescription: true,
    showError: true,
    disabledItem: false,
    semanticsLabel: null,
    context: SelectGroupPresentationContext.channels,
  ),
  _SelectGroupQuickPreset(
    title: 'Desabilitado',
    constructorName: 'radio',
    enabled: false,
    showLabel: true,
    showDescription: true,
    showError: false,
    disabledItem: false,
    semanticsLabel: null,
    context: SelectGroupPresentationContext.plan,
  ),
  _SelectGroupQuickPreset(
    title: 'Isolado compacto',
    constructorName: 'checkbox',
    enabled: true,
    showLabel: true,
    showDescription: false,
    showError: false,
    disabledItem: false,
    semanticsLabel: null,
    context: SelectGroupPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildSelectGroupAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita a interação de todo o grupo.',
      selectedValue: VariableOption(value: true),
      builders: _selectGroupBuildersAll,
    ),
    AttributeModel(
      name: 'showLabel',
      type: 'bool',
      description: 'Exibe o rótulo principal do grupo.',
      selectedValue: VariableOption(value: true),
      builders: _selectGroupBuildersAll,
    ),
    AttributeModel(
      name: 'showDescription',
      type: 'bool',
      description: 'Exibe a descrição auxiliar do grupo e dos itens.',
      selectedValue: VariableOption(value: true),
      builders: _selectGroupBuildersAll,
    ),
    AttributeModel(
      name: 'showError',
      type: 'bool',
      description: 'Simula um erro de validação no grupo.',
      selectedValue: VariableOption(value: false),
      builders: _selectGroupBuildersAll,
    ),
    AttributeModel(
      name: 'disabledItem',
      type: 'bool',
      description: 'Marca o último item como indisponível (enabled: false).',
      selectedValue: VariableOption(value: false),
      builders: _selectGroupBuildersAll,
    ),
    AttributeModel.string(
      name: 'semanticsLabel',
      description: 'Rótulo acessível do grupo (vazio/nulo = apenas o visual).',
      selectedValue: null,
      canBeNull: true,
      builders: _selectGroupBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrSelectGroup].
class SelectGroupStorybookPage extends StatefulWidget {
  /// Cria uma [SelectGroupStorybookPage].
  const SelectGroupStorybookPage({super.key});

  @override
  Storybook<SelectGroupStorybookPage> createState() =>
      _SelectGroupStorybookPageState();
}

class _SelectGroupStorybookPageState extends Storybook<SelectGroupStorybookPage>
    with TrStorybookThemeMixin<SelectGroupStorybookPage> {
  ThemeData? _previewTheme;

  final TrSelectGroupController<String> _radio =
      TrSelectGroupController<String>.radio(value: 'mensal');
  final TrSelectGroupController<String> _checkbox =
      TrSelectGroupController<String>.checkbox();

  final ValueNotifier<SelectGroupPresentationContext> _presentationContext =
      ValueNotifier<SelectGroupPresentationContext>(
        SelectGroupPresentationContext.plan,
      );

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
    _radio.dispose();
    _checkbox.dispose();
    _presentationContext.dispose();
    super.dispose();
  }

  T? _knob<T>(String name) => getWhereAttribut(name) as T?;

  @override
  late final List<AttributeModel> attributes = _buildSelectGroupAttributes();

  @override
  String get title => 'TrSelectGroup';

  @override
  String get description =>
      'Grupo de seleção com modos rádio (exclusivo) e checkbox (múltiplo), '
      'integrado à validação de Form. Alterne construtores, estados e contextos reais.';

  @override
  String get nameObjectInDisplay => 'TrSelectGroup';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() {
      _previewTheme = null;
    });
  }

  void _setAttribute(String name, dynamic value) {
    final attr = attributes.firstWhere((item) => item.name == name);
    attr.selectedValue = VariableOption(value: value);
  }

  void _applyQuickPreset(_SelectGroupQuickPreset preset) {
    selectedConstructor = preset.constructorName;
    _setAttribute('enabled', preset.enabled);
    _setAttribute('showLabel', preset.showLabel);
    _setAttribute('showDescription', preset.showDescription);
    _setAttribute('showError', preset.showError);
    _setAttribute('disabledItem', preset.disabledItem);
    _setAttribute('semanticsLabel', preset.semanticsLabel);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica modo, estado e contexto real em um toque.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  String? get _effectiveSemanticsLabel {
    final raw = _knob<String>('semanticsLabel');
    if (raw == null || raw.trim().isEmpty) {
      return null;
    }
    return raw;
  }

  bool _isRadioMode(SelectGroupPresentationContext context) {
    if (selectedConstructor == 'radio') return true;
    if (selectedConstructor == 'checkbox') return false;
    return context == SelectGroupPresentationContext.plan ||
        context == SelectGroupPresentationContext.standalone;
  }

  Widget _buildStage(TrTheme ds, SelectGroupPresentationContext context) {
    final enabled = _knob<bool>('enabled') ?? true;
    final showLabel = _knob<bool>('showLabel') ?? true;
    final showDescription = _knob<bool>('showDescription') ?? true;
    final showError = _knob<bool>('showError') ?? false;
    final disabledItem = _knob<bool>('disabledItem') ?? false;
    final semantics = _effectiveSemanticsLabel;
    final isRadio = _isRadioMode(context);

    final String label;
    final List<TrSelectGroupItem<String>> items;
    switch (context) {
      case SelectGroupPresentationContext.plan:
        label = 'Plano de assinatura';
        items = <TrSelectGroupItem<String>>[
          TrSelectGroupItem<String>(
            value: 'mensal',
            label: const Text('Mensal'),
            description: showDescription
                ? const Text('Cobrança todo mês.')
                : null,
          ),
          TrSelectGroupItem<String>(
            value: 'anual',
            label: const Text('Anual'),
            description: showDescription
                ? const Text('20% de desconto.')
                : null,
          ),
        ];
      case SelectGroupPresentationContext.channels:
        label = 'Canais de notificação';
        items = <TrSelectGroupItem<String>>[
          TrSelectGroupItem<String>(
            value: 'Email',
            label: const Text('E-mail'),
            description: showDescription
                ? const Text('Resumo diário no inbox.')
                : null,
          ),
          TrSelectGroupItem<String>(
            value: 'Push',
            label: const Text('Push'),
            description: showDescription ? const Text('Alertas no app.') : null,
          ),
          TrSelectGroupItem<String>(
            value: 'SMS',
            label: const Text('SMS'),
            enabled: !disabledItem,
            description: showDescription
                ? const Text('Apenas alertas críticos.')
                : null,
          ),
        ];
      case SelectGroupPresentationContext.permissions:
        label = 'Permissões do perfil';
        items = <TrSelectGroupItem<String>>[
          TrSelectGroupItem<String>(
            value: 'view',
            label: const Text('Visualizar'),
            description: showDescription
                ? const Text('Acesso de leitura.')
                : null,
          ),
          TrSelectGroupItem<String>(
            value: 'edit',
            label: const Text('Editar'),
            description: showDescription
                ? const Text('Alterar configurações.')
                : null,
          ),
          TrSelectGroupItem<String>(
            value: 'billing',
            label: const Text('Cobrança'),
            enabled: !disabledItem,
            description: showDescription
                ? const Text('Somente administradores.')
                : null,
          ),
        ];
      case SelectGroupPresentationContext.standalone:
        label = 'Preferências';
        items = <TrSelectGroupItem<String>>[
          TrSelectGroupItem<String>(
            value: 'a',
            label: const Text('Opção A'),
            enabled: !disabledItem,
          ),
          TrSelectGroupItem<String>(value: 'b', label: const Text('Opção B')),
        ];
    }

    final Widget? resolvedLabel = showLabel ? Text(label) : null;
    final Widget? resolvedDescription = showDescription
        ? const Text('Selecione as opções que se aplicam.')
        : null;
    final Widget? resolvedError = showError
        ? const Text('Selecione ao menos uma opção')
        : null;

    final Widget group = isRadio
        ? TrSelectGroup<String>.radio(
            controller: _radio,
            enabled: enabled,
            label: resolvedLabel,
            description: resolvedDescription,
            error: resolvedError,
            semanticsLabel: semantics,
            items: items,
          )
        : TrSelectGroup<String>.checkbox(
            controller: _checkbox,
            enabled: enabled,
            label: resolvedLabel,
            description: resolvedDescription,
            error: resolvedError,
            semanticsLabel: semantics,
            items: items,
          );

    return StorybookSurfaceCard(child: group);
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<SelectGroupPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: SelectGroupPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), scenario),
    );
  }
}

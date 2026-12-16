import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';

const _jsonViewBuildersAll = <String>[''];

/// Vista editável no Storybook do [TrJsonView].
enum JsonViewStoryMode { tree, text }

/// Contextos reais de apresentação do [TrJsonView] no preview interativo.
enum JsonViewPresentationContext {
  backoffice(
    label: 'Backoffice',
    caption: 'Configuração editável de recursos e limites do painel admin.',
    json:
        '{\n'
        '  "tema": "escuro",\n'
        '  "recursos": { "exportacao": true, "limiteItens": 250 },\n'
        '  "tags": ["admin", "suporte"]\n'
        '}',
  ),
  apiPayload(
    label: 'Payload de API',
    caption: 'Inspeção somente-leitura de uma resposta de pedido.',
    json:
        '{\n'
        '  "id": "ped_1042",\n'
        '  "status": "confirmado",\n'
        '  "itens": [{ "sku": "CAM-01", "qtd": 2 }],\n'
        '  "cupom": null\n'
        '}',
  ),
  settings(
    label: 'Configurações',
    caption: 'Editor de configurações da loja na vista de texto.',
    json:
        '{\n'
        '  "nomeLoja": "Trama Store",\n'
        '  "notificacoes": { "email": true, "push": false }\n'
        '}',
  );

  const JsonViewPresentationContext({
    required this.label,
    required this.caption,
    required this.json,
  });

  final String label;
  final String caption;
  final String json;
}

class _JsonViewQuickPreset {
  const _JsonViewQuickPreset({
    required this.title,
    required this.mode,
    required this.readOnly,
    required this.showToolbar,
    required this.context,
  });

  final String title;
  final JsonViewStoryMode mode;
  final bool readOnly;
  final bool showToolbar;
  final JsonViewPresentationContext context;
}

const _quickPresets = <_JsonViewQuickPreset>[
  _JsonViewQuickPreset(
    title: 'Backoffice em árvore',
    mode: JsonViewStoryMode.tree,
    readOnly: false,
    showToolbar: true,
    context: JsonViewPresentationContext.backoffice,
  ),
  _JsonViewQuickPreset(
    title: 'Configurações em texto',
    mode: JsonViewStoryMode.text,
    readOnly: false,
    showToolbar: true,
    context: JsonViewPresentationContext.settings,
  ),
  _JsonViewQuickPreset(
    title: 'Payload somente leitura',
    mode: JsonViewStoryMode.tree,
    readOnly: true,
    showToolbar: true,
    context: JsonViewPresentationContext.apiPayload,
  ),
  _JsonViewQuickPreset(
    title: 'Embutido sem toolbar',
    mode: JsonViewStoryMode.tree,
    readOnly: false,
    showToolbar: false,
    context: JsonViewPresentationContext.backoffice,
  ),
];

List<AttributeModel> _buildJsonViewAttributes() {
  return <AttributeModel>[
    AttributeModel.enumType(
      name: 'mode',
      description: 'Vista do editor (árvore ou texto).',
      selectedValue: JsonViewStoryMode.tree,
      values: JsonViewStoryMode.values,
      builders: _jsonViewBuildersAll,
    ),
    AttributeModel(
      name: 'readOnly',
      type: 'bool',
      description: 'Trava edição mantendo busca e navegação.',
      selectedValue: VariableOption(value: false),
      builders: _jsonViewBuildersAll,
    ),
    AttributeModel(
      name: 'showToolbar',
      type: 'bool',
      description: 'Exibe a barra de ferramentas do editor.',
      selectedValue: VariableOption(value: true),
      builders: _jsonViewBuildersAll,
    ),
    AttributeModel.string(
      name: 'semanticsLabel',
      description: 'Rótulo acessível do contêiner do editor.',
      selectedValue: null,
      canBeNull: true,
      builders: _jsonViewBuildersAll,
    ),
  ];
}

TrJsonViewMode _modeFor(JsonViewStoryMode mode) {
  return mode == JsonViewStoryMode.text
      ? TrJsonViewMode.text
      : TrJsonViewMode.tree;
}

/// Aba Storybook interativa para o componente [TrJsonView].
class TrJsonViewStorybookPage extends StatefulWidget {
  /// Creates a [TrJsonViewStorybookPage].
  const TrJsonViewStorybookPage({super.key});

  @override
  Storybook<TrJsonViewStorybookPage> createState() =>
      _TrJsonViewStorybookPageState();
}

class _TrJsonViewStorybookPageState extends Storybook<TrJsonViewStorybookPage>
    with TrStorybookThemeMixin<TrJsonViewStorybookPage> {
  ThemeData? _previewTheme;

  late final TrJsonViewController _controller = TrJsonViewController(
    text: JsonViewPresentationContext.backoffice.json,
    initialExpandDepth: 2,
  );

  final ValueNotifier<JsonViewPresentationContext> _presentationContext =
      ValueNotifier<JsonViewPresentationContext>(
        JsonViewPresentationContext.backoffice,
      );

  bool _readOnly = false;
  bool _showToolbar = true;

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
    _controller.dispose();
    super.dispose();
  }

  T? _knob<T>(String name) => getWhereAttribut(name) as T?;

  @override
  late final List<AttributeModel> attributes = _buildJsonViewAttributes();

  @override
  String get title => 'TrJsonView';

  @override
  String get description =>
      'Editor JSON com árvore e texto, busca, erros precisos e tema integrado ao TrTheme.';

  @override
  String get nameObjectInDisplay => 'TrJsonView';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() {
      _previewTheme = null;
    });
  }

  @override
  void onUpdateAttributes(List<AttributeModel> attributes) {
    super.onUpdateAttributes(attributes);
    final mode = _knob<JsonViewStoryMode>('mode') ?? JsonViewStoryMode.tree;
    _controller.setMode(_modeFor(mode));
    _readOnly = _knob<bool>('readOnly') ?? false;
    _showToolbar = _knob<bool>('showToolbar') ?? true;
    setState(() {});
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

  void _applyQuickPreset(_JsonViewQuickPreset preset) {
    _setAttribute('mode', preset.mode);
    _setAttribute('readOnly', preset.readOnly);
    _setAttribute('showToolbar', preset.showToolbar);
    _controller.setMode(_modeFor(preset.mode));
    _readOnly = preset.readOnly;
    _showToolbar = preset.showToolbar;
    _presentationContext.value = preset.context;
    _controller.setText(preset.context.json);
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
          'Aplica vista, modo somente leitura e contexto real em 1 clique.',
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
              GestureDetector(
                onTap: () => _applyQuickPreset(preset),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: ds.spacing.sm,
                    vertical: ds.spacing.xxs + 2,
                  ),
                  decoration: BoxDecoration(
                    color: ds.colors.surface,
                    borderRadius: ds.borderRadius.sm,
                    border: Border.all(color: ds.colors.outlineVariant),
                  ),
                  child: Text(
                    preset.title,
                    style: ds.typography.labelSmall.copyWith(
                      color: ds.colors.onSurface,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildContextSelector(TrTheme ds, JsonViewPresentationContext active) {
    return Wrap(
      spacing: ds.spacing.xs,
      runSpacing: ds.spacing.xs,
      children: <Widget>[
        for (final scenario in JsonViewPresentationContext.values)
          GestureDetector(
            onTap: () {
              _presentationContext.value = scenario;
              _controller.setText(scenario.json);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              padding: EdgeInsets.symmetric(
                horizontal: ds.spacing.sm,
                vertical: ds.spacing.xxs + 2,
              ),
              decoration: BoxDecoration(
                color: active == scenario
                    ? ds.colors.primaryContainer
                    : ds.colors.surface,
                borderRadius: ds.borderRadius.sm,
                border: Border.all(
                  color: active == scenario
                      ? ds.colors.primary
                      : ds.colors.outlineVariant,
                ),
              ),
              child: Text(
                scenario.label,
                style: ds.typography.labelSmall.copyWith(
                  color: active == scenario
                      ? ds.colors.onPrimaryContainer
                      : ds.colors.onSurfaceVariant,
                  fontWeight: active == scenario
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
          final rawSemantics = _knob<String>('semanticsLabel');
          final semanticsLabel =
              (rawSemantics != null && rawSemantics.isNotEmpty)
              ? rawSemantics
              : null;

          return Scaffold(
            backgroundColor: ds.colors.background,
            body: ValueListenableBuilder<JsonViewPresentationContext>(
              valueListenable: _presentationContext,
              builder: (context, scenario, _) {
                final editor = TrJsonView(
                  controller: _controller,
                  readOnly: _readOnly,
                  showToolbar: _showToolbar,
                  semanticsLabel: semanticsLabel,
                );

                return Center(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(ds.spacing.md),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 640),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          _buildContextSelector(ds, scenario),
                          SizedBox(height: ds.spacing.sm),
                          Container(
                            decoration: BoxDecoration(
                              color: ds.colors.surface,
                              borderRadius: ds.borderRadius.md,
                              border: Border.all(
                                color: ds.colors.outlineVariant,
                              ),
                            ),
                            padding: EdgeInsets.all(ds.spacing.sm),
                            child: SizedBox(height: 520, child: editor),
                          ),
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
    final mode = _knob<JsonViewStoryMode>('mode') ?? JsonViewStoryMode.tree;
    final readOnly = _knob<bool>('readOnly') ?? false;
    final showToolbar = _knob<bool>('showToolbar') ?? true;
    final semantics = _knob<String>('semanticsLabel');
    final modeName = mode == JsonViewStoryMode.text
        ? 'TrJsonViewMode.text'
        : 'TrJsonViewMode.tree';

    final lines = <String>[
      'TrJsonViewController(',
      "  text: '{...}',",
      '  mode: $modeName,',
      ')',
      '',
      'TrJsonView(',
      '  controller: controller,',
      if (readOnly) '  readOnly: true,',
      if (!showToolbar) '  showToolbar: false,',
      if (semantics != null && semantics.isNotEmpty)
        "  semanticsLabel: '$semantics',",
      ')',
    ];
    return lines.join('\n');
  }
}

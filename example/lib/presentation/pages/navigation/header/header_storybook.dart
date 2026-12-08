import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _headerBuildersAll = <String>['', 'nested'];

/// Contextos reais de apresentação do [TrHeader] no preview.
enum HeaderPresentationContext {
  root(
    label: 'Raiz',
    caption: 'Cabeçalho de tela principal com título à esquerda e ações.',
  ),
  nested(
    label: 'Aninhado',
    caption: 'Cabeçalho de detalhe com voltar, título central e ações.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do cabeçalho sobre superfície neutra.',
  );

  const HeaderPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _HeaderQuickPreset {
  const _HeaderQuickPreset({
    required this.title,
    required this.constructorName,
    required this.titleText,
    required this.showBack,
    required this.showActions,
    required this.context,
  });

  final String title;
  final String constructorName;
  final String titleText;
  final bool showBack;
  final bool showActions;
  final HeaderPresentationContext context;
}

const _quickPresets = <_HeaderQuickPreset>[
  _HeaderQuickPreset(
    title: 'Tela principal',
    constructorName: '',
    titleText: 'Clientes',
    showBack: false,
    showActions: true,
    context: HeaderPresentationContext.root,
  ),
  _HeaderQuickPreset(
    title: 'Detalhe',
    constructorName: 'nested',
    titleText: 'Editar cliente',
    showBack: true,
    showActions: true,
    context: HeaderPresentationContext.nested,
  ),
  _HeaderQuickPreset(
    title: 'Somente título',
    constructorName: '',
    titleText: 'Configurações',
    showBack: false,
    showActions: false,
    context: HeaderPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildHeaderAttributes() {
  return <AttributeModel>[
    AttributeModel.string(
      name: 'title',
      description: 'Texto do título exibido no cabeçalho.',
      selectedValue: 'Clientes',
      builders: _headerBuildersAll,
    ),
    AttributeModel(
      name: 'showBack',
      type: 'bool',
      description: 'Exibe ação de voltar (apenas no construtor aninhado).',
      selectedValue: VariableOption(value: false),
      builders: _headerBuildersAll,
    ),
    AttributeModel(
      name: 'showActions',
      type: 'bool',
      description: 'Exibe ações de sufixo (buscar e mais).',
      selectedValue: VariableOption(value: true),
      builders: _headerBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrHeader].
class HeaderStorybookPage extends StatefulWidget {
  /// Cria uma [HeaderStorybookPage].
  const HeaderStorybookPage({super.key});

  @override
  Storybook<HeaderStorybookPage> createState() => _HeaderStorybookPageState();
}

class _HeaderStorybookPageState extends Storybook<HeaderStorybookPage>
    with TrStorybookThemeMixin<HeaderStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<HeaderPresentationContext> _presentationContext =
      ValueNotifier<HeaderPresentationContext>(
        HeaderPresentationContext.root,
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
  late final List<AttributeModel> attributes = _buildHeaderAttributes();

  @override
  String get title => 'TrHeader';

  @override
  String get description =>
      'Cabeçalho superior com variantes raiz e aninhada, prefixos, sufixos e '
      'semântica de header. Alterne construtores e ações.';

  @override
  String get nameObjectInDisplay => 'TrHeader';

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
    attr.selectedValue = VariableOption(value: value);
  }

  void _applyQuickPreset(_HeaderQuickPreset preset) {
    selectedConstructor = preset.constructorName;
    _setAttribute('title', preset.titleText);
    _setAttribute('showBack', preset.showBack);
    _setAttribute('showActions', preset.showActions);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica cabeçalhos raiz e aninhados reais.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  TrHeader _buildActiveHeader() {
    final rawTitle = _knob<String>('title');
    final title = (rawTitle != null && rawTitle.isNotEmpty) ? rawTitle : '—';
    final showBack = _knob<bool>('showBack') ?? false;
    final showActions = _knob<bool>('showActions') ?? true;

    final suffixes = <Widget>[
      if (showActions) ...<Widget>[
        TrHeaderAction(icon: TrIcons.search, onPress: () {}, semanticsLabel: 'Buscar'),
        TrHeaderAction(
          icon: TrIcons.moreVertical,
          onPress: () {},
          semanticsLabel: 'Mais opções',
        ),
      ],
    ];

    if (selectedConstructor == 'nested') {
      return TrHeader.nested(
        title: Text(title),
        prefixes: <Widget>[
          if (showBack)
            TrHeaderAction.back(onPress: () {}),
        ],
        suffixes: suffixes,
      );
    }

    return TrHeader(title: Text(title), suffixes: suffixes);
  }

  Widget _buildStage(TrTheme ds, HeaderPresentationContext context) {
    return StorybookSurfaceCard(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          TrHeaderContainer(child: _buildActiveHeader()),
          SizedBox(height: ds.spacing.md),
          Container(
            height: 96,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: ds.colors.surfaceVariant,
              borderRadius: ds.borderRadius.sm,
            ),
            child: Text(
              'Conteúdo da tela',
              style: ds.typography.bodyMedium.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<HeaderPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: HeaderPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) => _buildStage(TrTheme.of(context), scenario),
    );
  }
}

/// Envolve um [TrHeader] garantindo largura total e alinhamento no preview.
class TrHeaderContainer extends StatelessWidget {
  /// Cria um [TrHeaderContainer].
  const TrHeaderContainer({super.key, required this.child});

  /// Cabeçalho a ser exibido.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: double.infinity, child: child);
  }
}

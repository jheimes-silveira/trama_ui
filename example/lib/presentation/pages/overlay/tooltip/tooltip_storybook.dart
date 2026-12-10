import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _tooltipBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrTooltip] no preview interativo.
enum TooltipPresentationContext {
  toolbarIcon(
    label: 'Barra de ferramentas',
    caption: 'Dica ancorada a um botão de ícone compacto da barra superior.',
  ),
  inlineHelp(
    label: 'Ajuda inline',
    caption: 'Explicação de um campo ou métrica ao passar o mouse.',
  ),
  truncatedLabel(
    label: 'Rótulo truncado',
    caption: 'Texto completo revelado ao focar um rótulo cortado por largura.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do gatilho sobre uma superfície neutra.',
  );

  const TooltipPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _TooltipQuickPreset {
  const _TooltipQuickPreset({
    required this.title,
    required this.tipText,
    required this.enableHover,
    required this.enableLongPress,
    required this.showBelow,
    required this.semanticsTooltip,
    required this.context,
  });

  final String title;
  final String tipText;
  final bool enableHover;
  final bool enableLongPress;
  final bool showBelow;
  final String? semanticsTooltip;
  final TooltipPresentationContext context;
}

const _quickPresets = <_TooltipQuickPreset>[
  _TooltipQuickPreset(
    title: 'Atalho de teclado',
    tipText: 'Buscar (Ctrl+K)',
    enableHover: true,
    enableLongPress: true,
    showBelow: false,
    semanticsTooltip: 'Atalho Ctrl+K',
    context: TooltipPresentationContext.toolbarIcon,
  ),
  _TooltipQuickPreset(
    title: 'Ajuda inline',
    tipText: 'Valor médio das últimas 24 horas',
    enableHover: true,
    enableLongPress: false,
    showBelow: true,
    semanticsTooltip: null,
    context: TooltipPresentationContext.inlineHelp,
  ),
  _TooltipQuickPreset(
    title: 'Rótulo completo',
    tipText: 'Relatório consolidado de vendas por canal',
    enableHover: true,
    enableLongPress: true,
    showBelow: false,
    semanticsTooltip: null,
    context: TooltipPresentationContext.truncatedLabel,
  ),
  _TooltipQuickPreset(
    title: 'Somente long-press',
    tipText: 'Pressione e segure para ver a dica',
    enableHover: false,
    enableLongPress: true,
    showBelow: true,
    semanticsTooltip: 'Dica por toque longo',
    context: TooltipPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildTooltipAttributes() {
  return <AttributeModel>[
    AttributeModel.string(
      name: 'tipText',
      description: 'Conteúdo textual exibido dentro do balão.',
      selectedValue: 'Buscar (Ctrl+K)',
      builders: _tooltipBuildersAll,
    ),
    AttributeModel(
      name: 'enableHover',
      type: 'bool',
      description: 'Aciona o tooltip ao passar o ponteiro.',
      selectedValue: VariableOption(value: true),
      builders: _tooltipBuildersAll,
    ),
    AttributeModel(
      name: 'enableLongPress',
      type: 'bool',
      description: 'Aciona o tooltip por pressão longa (toque).',
      selectedValue: VariableOption(value: true),
      builders: _tooltipBuildersAll,
    ),
    AttributeModel(
      name: 'showBelow',
      type: 'bool',
      description: 'Posiciona o balão abaixo do alvo em vez de acima.',
      selectedValue: VariableOption(value: false),
      builders: _tooltipBuildersAll,
    ),
    AttributeModel.string(
      name: 'semanticsTooltip',
      description: 'Mensagem semântica do tooltip (vazio/nulo = decorativo).',
      selectedValue: null,
      canBeNull: true,
      builders: _tooltipBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrTooltip].
class TooltipStorybookPage extends StatefulWidget {
  /// Cria uma [TooltipStorybookPage].
  const TooltipStorybookPage({super.key});

  @override
  Storybook<TooltipStorybookPage> createState() => _TooltipStorybookPageState();
}

class _TooltipStorybookPageState extends Storybook<TooltipStorybookPage>
    with TrStorybookThemeMixin<TooltipStorybookPage> {
  ThemeData? _previewTheme;

  final TrTooltipController _controller = TrTooltipController();

  final ValueNotifier<TooltipPresentationContext> _presentationContext =
      ValueNotifier<TooltipPresentationContext>(
        TooltipPresentationContext.toolbarIcon,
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
    _controller.dispose();
    _presentationContext.dispose();
    super.dispose();
  }

  T? _knob<T>(String name) => getWhereAttribut(name) as T?;

  @override
  late final List<AttributeModel> attributes = _buildTooltipAttributes();

  @override
  String get title => 'TrTooltip';

  @override
  String get description =>
      'Dica flutuante ancorada via TrPortal, disparada por hover e long-press, '
      'com cancelamento de timers no dispose() e Semantics(tooltip: ...).';

  @override
  String get nameObjectInDisplay => 'TrTooltip';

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

  void _applyQuickPreset(_TooltipQuickPreset preset) {
    _setAttribute('tipText', preset.tipText);
    _setAttribute('enableHover', preset.enableHover);
    _setAttribute('enableLongPress', preset.enableLongPress);
    _setAttribute('showBelow', preset.showBelow);
    _setAttribute('semanticsTooltip', preset.semanticsTooltip);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica textos, gatilhos e posicionamento reais de produto.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildTrigger(TooltipPresentationContext context) {
    switch (context) {
      case TooltipPresentationContext.toolbarIcon:
        return TrButton.icon(
          onPressed: _controller.toggle,
          child: const TrIcon(TrIcons.search),
        );
      case TooltipPresentationContext.inlineHelp:
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            TrButton(
              label: 'Ticket médio',
              variant: TrButtonVariant.outline,
              onPressed: _controller.toggle,
            ),
            SizedBox(width: 8),
            const TrIcon(TrIcons.info),
          ],
        );
      case TooltipPresentationContext.truncatedLabel:
        return SizedBox(
          width: 180,
          child: TrButton(
            label: 'Relatório consolidado de vendas',
            variant: TrButtonVariant.ghost,
            onPressed: _controller.toggle,
          ),
        );
      case TooltipPresentationContext.standalone:
        return TrButton(
          label: 'Pressione e segure',
          onPressed: _controller.toggle,
        );
    }
  }

  Widget _buildStage(TrTheme ds, TooltipPresentationContext context) {
    final rawTip = _knob<String>('tipText');
    final tipText = (rawTip != null && rawTip.isNotEmpty) ? rawTip : 'Dica';
    final enableHover = _knob<bool>('enableHover') ?? true;
    final enableLongPress = _knob<bool>('enableLongPress') ?? true;
    final showBelow = _knob<bool>('showBelow') ?? false;
    final rawSemantics = _knob<String>('semanticsTooltip');
    final semantics = (rawSemantics != null && rawSemantics.isNotEmpty)
        ? rawSemantics
        : null;

    final tooltip = TrTooltip(
      controller: _controller,
      tip: Text(tipText),
      enableHover: enableHover,
      enableLongPress: enableLongPress,
      semanticsTooltip: semantics,
      targetAnchor: showBelow
          ? AlignmentDirectional.bottomCenter
          : AlignmentDirectional.topCenter,
      followerAnchor: showBelow
          ? AlignmentDirectional.topCenter
          : AlignmentDirectional.bottomCenter,
      child: _buildTrigger(context),
    );

    return StorybookSurfaceCard(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: ds.spacing.lg),
        child: Center(child: tooltip),
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<TooltipPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: TooltipPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), scenario),
    );
  }
}

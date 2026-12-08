import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';

const _accordionBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrAccordion] no preview interativo.
enum AccordionPresentationContext {
  faq(
    label: 'FAQ',
    caption:
        'Reúne perguntas frequentes e respostas longas em um único bloco de ajuda.',
  ),
  settings(
    label: 'Configurações',
    caption:
        'Agrupa seções de preferências da conta que podem ser recolhidas individualmente.',
  ),
  productDetails(
    label: 'Detalhes do produto',
    caption:
        'Expõe especificações técnicas e políticas de compra sob demanda em uma ficha.',
  ),
  standalone(
    label: 'Isolado',
    caption:
        'Visualização focada do acordeão sobre superfície neutra para inspeção.',
  );

  const AccordionPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _AccordionQuickPreset {
  const _AccordionQuickPreset({
    required this.title,
    required this.showDividers,
    required this.disabledItem,
    required this.semanticsLabel,
    required this.context,
  });

  final String title;
  final bool showDividers;
  final bool disabledItem;
  final String? semanticsLabel;
  final AccordionPresentationContext context;
}

const _quickPresets = <_AccordionQuickPreset>[
  _AccordionQuickPreset(
    title: 'FAQ padrão',
    showDividers: true,
    disabledItem: false,
    semanticsLabel: null,
    context: AccordionPresentationContext.faq,
  ),
  _AccordionQuickPreset(
    title: 'Configurações',
    showDividers: true,
    disabledItem: false,
    semanticsLabel: 'Seções de preferências da conta',
    context: AccordionPresentationContext.settings,
  ),
  _AccordionQuickPreset(
    title: 'Sem divisores',
    showDividers: false,
    disabledItem: false,
    semanticsLabel: null,
    context: AccordionPresentationContext.settings,
  ),
  _AccordionQuickPreset(
    title: 'Item bloqueado',
    showDividers: true,
    disabledItem: true,
    semanticsLabel: null,
    context: AccordionPresentationContext.productDetails,
  ),
  _AccordionQuickPreset(
    title: 'Ficha do produto',
    showDividers: true,
    disabledItem: false,
    semanticsLabel: 'Detalhes do produto',
    context: AccordionPresentationContext.productDetails,
  ),
];

List<AttributeModel> _buildAccordionAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'showDividers',
      type: 'bool',
      description: 'Renderiza divisores entre seções adjacentes.',
      selectedValue: VariableOption(value: true),
      builders: _accordionBuildersAll,
    ),
    AttributeModel(
      name: 'disabledItem',
      type: 'bool',
      description: 'Desabilita a última seção do acordeão (enabled: false).',
      selectedValue: VariableOption(value: false),
      builders: _accordionBuildersAll,
    ),
    AttributeModel.string(
      name: 'semanticsLabel',
      description:
          'Rótulo acessível do grupo (vazio/nulo = sem rótulo explícito).',
      selectedValue: null,
      canBeNull: true,
      builders: _accordionBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrAccordion].
class AccordionStorybookPage extends StatefulWidget {
  /// Cria uma [AccordionStorybookPage].
  const AccordionStorybookPage({super.key});

  @override
  Storybook<AccordionStorybookPage> createState() =>
      _AccordionStorybookPageState();
}

class _AccordionStorybookPageState
    extends Storybook<AccordionStorybookPage>
    with TrStorybookThemeMixin<AccordionStorybookPage> {
  ThemeData? _previewTheme;
  TrAccordionController? _controller;

  final ValueNotifier<AccordionPresentationContext> _presentationContext =
      ValueNotifier<AccordionPresentationContext>(
        AccordionPresentationContext.faq,
      );

  @override
  void initState() {
    super.initState();
    _controller = TrAccordionController(initialExpanded: const <int>{0});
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
    _controller?.dispose();
    super.dispose();
  }

  T? _knob<T>(String name) => getWhereAttribut(name) as T?;

  @override
  late final List<AttributeModel> attributes = _buildAccordionAttributes();

  @override
  String get title => 'TrAccordion';

  @override
  String get description =>
      'Acordeão de seções expansíveis composto por TrCollapsible, TrTappable e '
      'TrDivider. Alterne cenários reais e inspecione divisores, acessibilidade '
      'e estados desabilitados.';

  @override
  String get nameObjectInDisplay => 'TrAccordion';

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
    } else {
      attr.selectedValue = VariableOption(value: value);
    }
  }

  void _applyQuickPreset(_AccordionQuickPreset preset) {
    _setAttribute('showDividers', preset.showDividers);
    _setAttribute('disabledItem', preset.disabledItem);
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
          'Aplica combinações reais de divisores, acessibilidade e contexto.',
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

  List<TrAccordionItem> _buildItems(
    TrTheme ds,
    AccordionPresentationContext context,
  ) {
    final disabled = _knob<bool>('disabledItem') ?? false;

    return switch (context) {
      AccordionPresentationContext.faq => <TrAccordionItem>[
        const TrAccordionItem(
          title: Text('Como funciona a tematização no Trama UI?'),
          child: Text(
            'Cada componente resolve seus tokens via Tr<Comp>Style.inherit(TrTheme.of(context)), reagindo automaticamente a temas claro, escuro e customizados.',
          ),
        ),
        const TrAccordionItem(
          title: Text('Consigo limitar quantas seções ficam abertas?'),
          child: Text(
            'Sim. TrAccordionController(min:, max:) ou TrAccordionController.radio() restringem o número de painéis expandidos.',
          ),
        ),
        TrAccordionItem(
          title: const Text('Respeita movimento reduzido?'),
          enabled: !disabled,
          child: Text(
            disabled
                ? 'Seção indisponível neste cenário (enabled: false).'
                : 'Sim. TrCollapsible e a rotação do indicador verificam MediaQuery.disableAnimationsOf(context).',
          ),
        ),
      ],
      AccordionPresentationContext.settings => <TrAccordionItem>[
        const TrAccordionItem(
          title: Text('Notificações'),
          child: Text(
            'Resumo semanal por e-mail, alertas de segurança e novidades do produto.',
          ),
        ),
        const TrAccordionItem(
          title: Text('Privacidade'),
          child: Text(
            'Controle de visibilidade do perfil e compartilhamento de dados de uso.',
          ),
        ),
        TrAccordionItem(
          title: const Text('Segurança avançada'),
          enabled: !disabled,
          child: Text(
            disabled
                ? 'Disponível apenas no plano Enterprise.'
                : 'Verificação em duas etapas, chaves de acesso e sessões ativas.',
          ),
        ),
      ],
      AccordionPresentationContext.productDetails => <TrAccordionItem>[
        const TrAccordionItem(
          title: Text('Especificações técnicas'),
          child: Text(
            'Conexão USB-C, bateria de 18h e garantia estendida de 24 meses.',
          ),
        ),
        const TrAccordionItem(
          title: Text('Política de troca'),
          child: Text(
            'Devolução gratuita em até 30 dias corridos após o recebimento.',
          ),
        ),
        TrAccordionItem(
          title: const Text('Frete internacional'),
          enabled: !disabled,
          child: Text(
            disabled
                ? 'Frete internacional indisponível para este item.'
                : 'Envio expresso em 5 dias úteis para mais de 40 países.',
          ),
        ),
      ],
      AccordionPresentationContext.standalone => <TrAccordionItem>[
        const TrAccordionItem(
          title: Text('Primeira seção'),
          child: Text('Conteúdo da primeira seção para inspeção focada.'),
        ),
        const TrAccordionItem(
          title: Text('Segunda seção'),
          child: Text('Conteúdo da segunda seção para inspeção focada.'),
        ),
        TrAccordionItem(
          title: const Text('Seção desabilitada'),
          enabled: !disabled,
          child: Text(
            disabled
                ? 'Estado disabled (enabled: false).'
                : 'Ative o atributo "disabledItem" para inspecionar o estado.',
          ),
        ),
      ],
    };
  }

  Widget _buildFrame({
    required TrTheme ds,
    required AccordionPresentationContext context,
    required Widget accordion,
  }) {
    if (context == AccordionPresentationContext.standalone) {
      return _buildSurfaceCard(ds, child: accordion);
    }

    final String header = switch (context) {
      AccordionPresentationContext.faq => 'Perguntas frequentes',
      AccordionPresentationContext.settings => 'Preferências da conta',
      AccordionPresentationContext.productDetails => 'Ficha do produto',
      AccordionPresentationContext.standalone => 'Inspeção',
    };

    return _buildSurfaceCard(
      ds,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            header,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: ds.typography.titleSmall.copyWith(
              color: ds.colors.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: ds.spacing.xs),
          accordion,
        ],
      ),
    );
  }

  Widget _buildSurfaceCard(TrTheme ds, {required Widget child}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.sm),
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
    AccordionPresentationContext activeContext,
  ) {
    return Wrap(
      spacing: ds.spacing.xs,
      runSpacing: ds.spacing.xs,
      children: <Widget>[
        for (final scenario in AccordionPresentationContext.values)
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
          final showDividers = _knob<bool>('showDividers') ?? true;
          final rawSemantics = _knob<String>('semanticsLabel');
          final semanticsLabel = (rawSemantics != null && rawSemantics.isNotEmpty)
              ? rawSemantics
              : null;

          return Scaffold(
            backgroundColor: ds.colors.background,
            body: ValueListenableBuilder<AccordionPresentationContext>(
              valueListenable: _presentationContext,
              builder: (context, scenario, _) {
                final accordion = TrAccordion(
                  controller: _controller,
                  style: TrAccordionStyle.inherit(
                    ds,
                  ).copyWith(showDividers: showDividers),
                  semanticsLabel: semanticsLabel,
                  children: _buildItems(ds, scenario),
                );

                return Center(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(ds.spacing.md),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 480),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          _buildContextSelector(ds, scenario),
                          SizedBox(height: ds.spacing.sm),
                          _buildFrame(
                            ds: ds,
                            context: scenario,
                            accordion: accordion,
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
    final showDividers = _knob<bool>('showDividers') ?? true;
    final semantics = _knob<String>('semanticsLabel');

    final lines = <String>[
      'TrAccordion(',
      if (!showDividers) '  style: TrAccordionStyle.inherit(TrTheme.of(context)).copyWith(showDividers: false),',
      if (semantics != null && semantics.isNotEmpty)
        "  semanticsLabel: '$semantics',",
      "  children: const [",
      "    TrAccordionItem(title: Text('Pergunta 1'), child: Text('Resposta 1')),",
      "    TrAccordionItem(title: Text('Pergunta 2'), child: Text('Resposta 2')),",
      '  ],',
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

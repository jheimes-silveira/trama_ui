import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrTooltip`.
final class TooltipCode extends ComponentCodeTab<TrTooltip> {
  /// Cria uma [TooltipCode].
  const TooltipCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrTooltip(
  tip: const Text('Copiar link'),
  semanticsTooltip: 'Copiar link',
  child: TrButton(variant: TrButtonVariant.outline, 
    onPressed: _copyLink,
    child: const TrIcon(TrIcons.copy, size: 16),
  ),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Ancoragem inferior e temporização customizada',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrTooltip(
  targetAnchor: AlignmentDirectional.bottomCenter,
  followerAnchor: AlignmentDirectional.topCenter,
  offset: const Offset(0, 6),
  hoverEnterDuration: const Duration(milliseconds: 250),
  longPressHideDuration: const Duration(seconds: 2),
  semanticsTooltip: 'Atualizar dados do painel',
  tip: const Text('Atualizar painel (R)'),
  child: TrButton(variant: TrButtonVariant.ghost, 
    onPressed: _refresh,
    child: const TrIcon(TrIcons.refresh, size: 16),
  ),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrTooltip({required child, tip, tipBuilder, ...})',
      whenToUse: 'Exibir uma dica breve ancorada ao elemento alvo por hover ou toque longo.',
      requiredParameters: ['child'],
      differencesFromDefault: 'Construtor padrão (exige tip ou tipBuilder).',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'child',
      type: 'Widget',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Widget alvo ao qual o tooltip é ancorado.',
    ),
    DocumentationParameter(
      name: 'tip',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Conteúdo estático exibido dentro do balão do tooltip.',
    ),
    DocumentationParameter(
      name: 'tipBuilder',
      type: 'TrTooltipBuilder?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Builder dinâmico que recebe (context, controller).',
    ),
    DocumentationParameter(
      name: 'controller',
      type: 'TrTooltipController?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (interno)',
      description:
          'Controlador externo opcional para exibir/ocultar via código.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrTooltipStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrTooltipStyle.inherit(theme)',
      description: 'Tokens visuais do balão do tooltip.',
    ),
    DocumentationParameter(
      name: 'hoverEnterDuration',
      type: 'Duration',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'Duration(milliseconds: 500)',
      description: 'Atraso antes de exibir o tooltip ao entrar com o ponteiro.',
    ),
    DocumentationParameter(
      name: 'hoverExitDuration',
      type: 'Duration',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'Duration(milliseconds: 100)',
      description: 'Atraso antes de ocultar o tooltip ao sair com o ponteiro.',
    ),
    DocumentationParameter(
      name: 'longPressHideDuration',
      type: 'Duration?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description:
          'Duração opcional para ocultar automaticamente após toque longo.',
    ),
    DocumentationParameter(
      name: 'enableHover',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Habilita acionamento por hover do ponteiro.',
    ),
    DocumentationParameter(
      name: 'enableLongPress',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Habilita acionamento por toque longo.',
    ),
    DocumentationParameter(
      name: 'targetAnchor',
      type: 'AlignmentGeometry',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'AlignmentDirectional.topCenter',
      description: 'Ponto de ancoragem em child.',
    ),
    DocumentationParameter(
      name: 'followerAnchor',
      type: 'AlignmentGeometry',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'AlignmentDirectional.bottomCenter',
      description: 'Ponto de ancoragem no balão do tooltip.',
    ),
    DocumentationParameter(
      name: 'offset',
      type: 'Offset?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → style.offset (Offset(0, -6))',
      description: 'Deslocamento adicional entre alvo e balão.',
    ),
    DocumentationParameter(
      name: 'overflow',
      type: 'TrPortalOverflowStrategy',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'TrPortalOverflowStrategy.flipThenShift',
      description:
          'Estratégia de reposicionamento ao tocar bordas da viewport.',
    ),
    DocumentationParameter(
      name: 'viewportPadding',
      type: 'EdgeInsets',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'EdgeInsets.all(8)',
      description: 'Margem segura em relação às bordas da viewport.',
    ),
    DocumentationParameter(
      name: 'semanticsTooltip',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Mensagem semântica exposta via Semantics(tooltip: ...).',
    ),
  ];

  @override
  String get styleName => 'TrTooltipStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'backgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.inverseSurface',
      description: 'Cor de fundo do balão do tooltip.',
    ),
    DocumentationParameter(
      name: 'foregroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.onInverseSurface',
      description: 'Cor de texto e ícones do tooltip.',
    ),
    DocumentationParameter(
      name: 'textStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.bodySmall (onInverseSurface)',
      description: 'Estilo tipográfico do conteúdo do tooltip.',
    ),
    DocumentationParameter(
      name: 'maxWidth',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '240.0',
      description: 'Largura máxima do balão do tooltip (> 0.0).',
    ),
    DocumentationParameter(
      name: 'offset',
      type: 'Offset',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'Offset(0, -6)',
      description: 'Deslocamento padrão entre alvo e balão.',
    ),
  ];
}

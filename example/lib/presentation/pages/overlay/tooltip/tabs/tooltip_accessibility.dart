import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrTooltip`.
final class TooltipAccessibility extends ComponentAccessibilityTab<TrTooltip> {
  /// Cria uma [TooltipAccessibility].
  const TooltipAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '1.4.13',
      title: 'Conteúdo em Hover ou Foco',
      description:
          'Permite configurar hoverEnterDuration e hoverExitDuration para '
          'evitar acionamentos acidentais e cancela todos os timers no dispose.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Expõe Semantics(tooltip: semanticsTooltip) para que leitores de '
          'tela anunciem a dica associada ao controle alvo.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrTooltip>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrTooltip>(
      type: DoAndDontType.do_,
      title: 'Preencha semanticsTooltip em todos os botões apenas de ícone',
      description:
          'Garante que o propósito do botão seja anunciado mesmo sem hover.',
      code: '''
TrTooltip(
  tip: const Text('Excluir item'),
  semanticsTooltip: 'Excluir item',
  child: TrButton(variant: TrButtonVariant.ghost, onPressed: _delete, child: const TrIcon(TrIcons.error, size: 16)),
)''',
    ),
    DocumentationDoAndDont<TrTooltip>(
      type: DoAndDontType.do_,
      title: 'Preserve contraste elevado usando TrTooltipStyle.inherit(theme)',
      description:
          'Os tokens inverseSurface / onInverseSurface garantem contraste '
          'adequado tanto em tema claro quanto escuro.',
      code: '''
// O padrão TrTooltipStyle.inherit(theme) já aplica inverseSurface/onInverseSurface.''',
    ),
    DocumentationDoAndDont<TrTooltip>(
      type: DoAndDontType.dont_,
      title: 'Não coloque conteúdo essencial exclusivamente em hover',
      description:
          'Usuários em dispositivos touch ou que navegam por teclado não '
          'acionam hover facilmente.',
      code: '''
// Mantenha informações críticas visíveis na interface principal.''',
    ),
    DocumentationDoAndDont<TrTooltip>(
      type: DoAndDontType.dont_,
      title: 'Não desative enableLongPress em aplicativos mobile',
      description:
          'Em telas touch, o toque longo é o equivalente acessível ao hover.',
      code: '''
// Mantenha enableLongPress: true (padrão).''',
    ),
  ];
}

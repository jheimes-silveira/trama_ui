import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrFocusedOutline`.
final class FocusedOutlineAccessibility
    extends ComponentAccessibilityTab<TrFocusedOutline> {
  /// Cria uma [FocusedOutlineAccessibility].
  const FocusedOutlineAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '2.4.7',
      title: 'Foco Visível',
      description:
          'Fornece indicador de foco externo claro e de alto contraste sem '
          'causar reflow no layout do componente.',
    ),
    DocumentationWcagRule(
      criterion: '1.4.11',
      title: 'Contraste de Elementos Não Textuais',
      description:
          'Herda theme.colors.primary com espessura mínima de 2px para '
          'garantir visibilidade contra superfícies claras e escuras.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrFocusedOutline>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrFocusedOutline>(
      type: DoAndDontType.do_,
      title: 'Mantenha contraste mínimo de 3:1 entre o anel e o fundo',
      description:
          'Ao sobrescrever TrFocusedOutlineStyle.color, valide o contraste '
          'tanto no tema claro quanto no escuro.',
      code: '''
TrFocusedOutlineStyle(
  color: TrTheme.of(context).colors.primary,
  borderRadius: TrTheme.of(context).borderRadius.sm,
)''',
    ),
    DocumentationDoAndDont<TrFocusedOutline>(
      type: DoAndDontType.do_,
      title: 'Use IgnorePointer já embutido no anel sem bloquear gestos',
      description:
          'O anel desenhado por TrFocusedOutline não intercepta toques nem '
          'altera a área clicável do controle.',
      code: '''
// O anel externo já é envolvido por IgnorePointer internamente.''',
    ),
    DocumentationDoAndDont<TrFocusedOutline>(
      type: DoAndDontType.dont_,
      title: 'Não desative o anel de foco em fluxos de teclado',
      description:
          'Remover o indicador de foco impede usuários de teclado de saber '
          'qual elemento está ativo na tela.',
      code: '''
// Incorreto: focused: false fixo em widget interativo.''',
    ),
    DocumentationDoAndDont<TrFocusedOutline>(
      type: DoAndDontType.dont_,
      title: 'Não use espessura inferior a 2px em telas de alta densidade',
      description:
          'Traços muito finos (ex.: 0.5px) dificultam a percepção por '
          'usuários com baixa visão.',
      code: '''
// Prefira width >= 2.0 (padrão do TrFocusedOutlineStyle).''',
    ),
  ];
}

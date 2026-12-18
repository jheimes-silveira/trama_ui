import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrAlert`.
final class AlertAccessibility extends ComponentAccessibilityTab<TrAlert> {
  /// Cria uma [AlertAccessibility].
  const AlertAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '4.1.3',
      title: 'Mensagens de Status',
      description:
          'TrAlert envolve o conteúdo em Semantics(container: true, '
          'liveRegion: true), anunciando automaticamente novos alertas em '
          'leitores de tela sem roubar o foco.',
    ),
    DocumentationWcagRule(
      criterion: '1.4.1',
      title: 'Uso da Cor',
      description:
          'Cada variante combina cor semântica com um ícone distinto '
          '(info, checkCircle, warning, error), não dependendo apenas da cor.',
    ),
    DocumentationWcagRule(
      criterion: '1.4.3',
      title: 'Contraste (Mínimo)',
      description:
          'TrAlertStyle.inherit pareia superfícies semânticas com seus tokens '
          'on*Container correspondentes nos temas claro e escuro.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrAlert>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrAlert>(
      type: DoAndDontType.do_,
      title: 'Use semanticsLabel quando o título depender de contexto visual',
      description:
          'Permite fornecer um anúncio completo e claro para leitores de tela '
          'quando o conteúdo visual é resumido.',
      example: DocumentationExample<TrAlert>(
        title: 'Anúncio semântico explícito',
        description: 'Define semanticsLabel descritivo para o leitor de tela.',
        componentBuilder: (_) => const TrAlert.destructive(
          title: Text('CPF inválido'),
          subtitle: Text('Verifique os dígitos informados.'),
          semanticsLabel: 'Erro de validação: CPF inválido. Verifique os dígitos informados.',
        ),
      ),
    ),
    DocumentationDoAndDont<TrAlert>(
      type: DoAndDontType.do_,
      title: 'Preserve os pares de cores do TrTheme ao customizar',
      description:
          'Ao sobrescrever TrAlertStyle, mantenha contraste mínimo de 4.5:1 '
          'entre titleTextStyle, subtitleTextStyle e backgroundColor.',
      code: '''
final ds = TrTheme.of(context);
TrAlertStyle.inherit(ds, variant: TrAlertVariant.warning).copyWith(
  borderWidth: 2,
)''',
    ),
    DocumentationDoAndDont<TrAlert>(
      type: DoAndDontType.dont_,
      title: 'Não confie apenas na cor para diferenciar o tipo de alerta',
      description:
          'Remover o ícone ou usar textos genéricos como "Atenção" prejudica '
          'usuários com daltonismo ou leitores de tela.',
      code: '''
// Evite texto vago sem indicar o que aconteceu:
const TrAlert.destructive(title: Text('Erro'))''',
    ),
    DocumentationDoAndDont<TrAlert>(
      type: DoAndDontType.dont_,
      title: 'Não sobrescreva cores com baixo contraste no modo escuro',
      description:
          'Evite cores fixas (hardcoded) em TrAlertStyle; use sempre tokens '
          'de TrTheme.of(context).colors.',
      code: '''
// Evite cores fixas que quebram no tema escuro:
TrAlertStyle.inherit(ds).copyWith(backgroundColor: Colors.yellow)''',
    ),
  ];
}

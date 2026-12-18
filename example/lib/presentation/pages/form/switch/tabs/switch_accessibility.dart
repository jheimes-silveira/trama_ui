import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrSwitch`.
final class SwitchAccessibility extends ComponentAccessibilityTab<TrSwitch> {
  /// Cria uma [SwitchAccessibility].
  const SwitchAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Expõe Semantics com toggled: value, enabled e semanticsLabel para '
          'comunicar o estado ligado/desligado a tecnologias assistivas.',
    ),
    DocumentationWcagRule(
      criterion: '2.1.1',
      title: 'Teclado',
      description:
          'Navegável por Tab e alternável via Espaço/Enter através de '
          'TrTappable.',
    ),
    DocumentationWcagRule(
      criterion: '2.3.3',
      title: 'Animação de Interações',
      description:
          'Desativa animações automaticamente quando '
          'MediaQuery.maybeDisableAnimationsOf(context) é verdadeiro.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrSwitch>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrSwitch>(
      type: DoAndDontType.do_,
      title: 'Informe semanticsLabel quando renderizar TrSwitch sem label',
      description:
          'Em linhas de tabela ou cabeçalhos compactos, semanticsLabel '
          'garante que o leitor de tela anuncie qual configuração está sendo '
          'alternada.',
      code: '''
TrSwitch(
  value: _isActive,
  semanticsLabel: 'Ativar webhook de pagamentos',
  onChanged: (v) => setState(() => _isActive = v),
)''',
    ),
    DocumentationDoAndDont<TrSwitch>(
      type: DoAndDontType.do_,
      title: 'Mantenha label conectado ao switch para aumentar a área de toque',
      description:
          'Permite acionar o controle clicando no texto sem exigir precisão '
          'exclusiva na trilha.',
      example: DocumentationExample<TrSwitch>(
        title: 'Switch com rótulo clicável',
        description: 'Área interativa estendida ao rótulo.',
        componentBuilder: (context) => TrSwitch(
          value: true,
          label: const Text('Receber alertas por e-mail'),
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrSwitch>(
      type: DoAndDontType.dont_,
      title: 'Não confie apenas na cor para diferenciar ligado de desligado',
      description:
          'Mantenha trackWidth > trackHeight para que o deslocamento físico '
          'do polegar continue claramente perceptível.',
      code: '''
// Mantenha proporção padrão (trackWidth: 44, trackHeight: 24).''',
    ),
    DocumentationDoAndDont<TrSwitch>(
      type: DoAndDontType.dont_,
      title: 'Não remova o contraste entre thumbColor e activeTrackColor',
      description:
          'Polegar com cor muito próxima à trilha prejudica usuários com '
          'baixa visão.',
      code: '''
// Preserve alto contraste entre thumbColor e activeTrackColor.''',
    ),
  ];
}

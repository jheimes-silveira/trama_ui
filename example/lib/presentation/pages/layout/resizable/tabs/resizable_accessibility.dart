import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrResizable`.
final class ResizableAccessibility
    extends ComponentAccessibilityTab<TrResizable> {
  /// Cria uma [ResizableAccessibility].
  const ResizableAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '2.1.1',
      title: 'Teclado',
      description:
          'Cada alça divisória possui FocusNode dedicado e responde às teclas '
          'de seta (Esquerda/Direita ou Cima/Baixo) em passos de keyboardStep.',
    ),
    DocumentationWcagRule(
      criterion: '2.4.7',
      title: 'Foco Visível',
      description:
          'Aplica TrFocusedOutline ao redor da alça ativa quando focada por '
          'teclado, garantindo indicação clara do divisor selecionado.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Permite fornecer rótulos descritivos por alça via '
          'handleSemanticsLabelBuilder para leitores de tela.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrResizable>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrResizable>(
      type: DoAndDontType.do_,
      title: 'Forneça handleSemanticsLabelBuilder em layouts com 3+ painéis',
      description:
          'Identificar quais painéis cada alça separa permite que usuários de '
          'leitor de tela saibam exatamente qual divisória estão ajustando.',
      code: '''
TrResizable(
  handleSemanticsLabelBuilder: (i) =>
      i == 0 ? 'Divisor entre Camadas e Canvas' : 'Divisor entre Canvas e Inspetor',
  children: const [LayersPane(), CanvasPane(), InspectorPane()],
)''',
    ),
    DocumentationDoAndDont<TrResizable>(
      type: DoAndDontType.do_,
      title: 'Preserve handleHitExtent confortável para toque e mouse',
      description:
          'O padrão de 24px garante área de captura acessível mesmo quando '
          'dividerThickness é fino (2px).',
      example: DocumentationExample<TrResizable>(
        title: 'Alça com área de captura confortável',
        description: 'Hit-test de 24px mantendo linha visual limpa.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrResizable(
            minExtent: 72,
            children: [
              Container(
                color: ds.colors.surface,
                alignment: Alignment.center,
                child: Text(
                  'Painel 1',
                  style: ds.typography.labelMedium.copyWith(
                    color: ds.colors.onSurface,
                  ),
                ),
              ),
              Container(
                color: ds.colors.surface,
                alignment: Alignment.center,
                child: Text(
                  'Painel 2',
                  style: ds.typography.labelMedium.copyWith(
                    color: ds.colors.onSurface,
                  ),
                ),
              ),
            ],
          );
        },
        contextBuilder: (context, component) =>
            SizedBox(height: 100, child: component),
      ),
    ),
    DocumentationDoAndDont<TrResizable>(
      type: DoAndDontType.dont_,
      title: 'Não reduza handleHitExtent para valores minúsculos',
      description:
          'Áreas de toque abaixo de 16px dificultam o arraste para usuários '
          'com baixa destreza motora ou em telas sensíveis ao toque.',
      code: '''
// Evite reduzir demais handleHitExtent:
TrResizableStyle.inherit(ds).copyWith(handleHitExtent: 4)''',
    ),
    DocumentationDoAndDont<TrResizable>(
      type: DoAndDontType.dont_,
      title: 'Não remova o contraste do focusedOutlineStyle',
      description:
          'Usuários que navegam exclusivamente por teclado dependem do anel de '
          'foco para saber qual alça está ativa.',
      code: '''
// Mantenha TrFocusedOutlineStyle.inherit(ds) com contraste visível.''',
    ),
  ];
}

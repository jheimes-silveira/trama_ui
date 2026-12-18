// ignore_for_file: deprecated_member_use

import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrSelectionGroup`.
final class SelectionGroupAccessibility
    extends ComponentAccessibilityTab<TrSelectionGroup<String>> {
  /// Cria uma [SelectionGroupAccessibility].
  const SelectionGroupAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '1.4.1',
      title: 'Uso da Cor',
      description:
          'O item selecionado combina cor (colors.primary), peso tipográfico '
          '(FontWeight.bold) e superfície elevada (colors.surface + sombra), '
          'não dependendo apenas de cor.',
    ),
    DocumentationWcagRule(
      criterion: '1.4.3',
      title: 'Contraste Mínimo',
      description:
          'Deriva colors.primary, colors.onSurfaceVariant e colors.surface do '
          'TrTheme, preservando legibilidade nos temas claro e escuro.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrSelectionGroup<String>>>
  get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrSelectionGroup<String>>(
      type: DoAndDontType.do_,
      title: 'Envolva o grupo com título visível ou Semantics descritivo',
      description:
          'O componente não declara Semantics próprio de grupo; um rótulo '
          'contextual acima do controle ajuda leitores de tela a entender as opções.',
      code: '''
Semantics(
  label: 'Frequência de cobrança',
  child: TrSelectionGroup<String>(
    items: billingItems,
    selectedValue: selected,
    onChanged: (v) {},
  ),
)''',
    ),
    DocumentationDoAndDont<TrSelectionGroup<String>>(
      type: DoAndDontType.do_,
      title: 'Mantenha rótulos objetivos para evitar truncamento com fonte ampliada',
      description:
          'Com textScaleFactor ampliado, rótulos curtos garantem leitura '
          'confortável dentro de cada segmento Expanded.',
      example: DocumentationExample<TrSelectionGroup<String>>(
        title: 'Rótulos curtos e legíveis',
        description: 'Resistem bem ao aumento de escala de fonte.',
        componentBuilder: (_) => TrSelectionGroup<String>(
          items: [
            TrSelectionItem<String>(value: 'monthly', label: 'Mensal'),
            TrSelectionItem<String>(value: 'yearly', label: 'Anual'),
          ],
          selectedValue: 'monthly',
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrSelectionGroup<String>>(
      type: DoAndDontType.dont_,
      title: 'Não dependa de TrSelectionGroup quando navegação por teclado for crítica',
      description:
          'O componente usa GestureDetector sem FocusNode próprio; em fluxos '
          'desktop/web com navegação por Tab, prefira TrSelectGroup.',
      code: '''
// Para foco por teclado e Semantics de seleção nativo,
// migre para TrSelectGroup.''',
    ),
    DocumentationDoAndDont<TrSelectionGroup<String>>(
      type: DoAndDontType.dont_,
      title: 'Não use siglas ambíguas como único texto do segmento',
      description:
          'Rótulos como "M" ou "A" dificultam a compreensão por leitores de '
          'tela; escreva "Mensal" e "Anual".',
      code: '''
// Evite siglas ambíguas:
TrSelectionItem(value: 'm', label: 'M')''',
    ),
  ];
}

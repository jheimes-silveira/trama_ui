import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrPicker`.
final class PickerAccessibility extends ComponentAccessibilityTab<TrPicker> {
  /// Cria uma [PickerAccessibility].
  const PickerAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '2.1.1',
      title: 'Teclado',
      description:
          'Cada roda suporta foco e navegação por setas do teclado além de '
          'arraste por toque e roda do mouse.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Permite rotular tanto o contêiner (TrPicker.semanticsLabel) quanto '
          'cada coluna individualmente (TrPickerWheel.semanticsLabel).',
    ),
    DocumentationWcagRule(
      criterion: '1.4.3',
      title: 'Contraste (Mínimo)',
      description:
          'Destaca o item selecionado com selectedTextStyle (onSurface, w600) '
          'e faixa selectionOverlayColor sobre surface.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrPicker>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrPicker>(
      type: DoAndDontType.do_,
      title: 'Forneça semanticsLabel em cada TrPickerWheel quando houver múltiplas colunas',
      description:
          'Permite que usuários de leitor de tela diferenciem claramente '
          'qual coluna (ex.: "Mês" vs "Ano") estão ajustando.',
      example: DocumentationExample<TrPicker>(
        title: 'Rodas rotuladas individualmente',
        description: 'Cada coluna informa seu papel semântico.',
        componentBuilder: (context) => TrPicker(
          semanticsLabel: 'Competência',
          wheels: [
            TrPickerWheel.builder(
              itemCount: 3,
              semanticsLabel: 'Mês',
              builder: (context, i) => Text(['Jan', 'Fev', 'Mar'][i]),
            ),
            TrPickerWheel.builder(
              itemCount: 3,
              semanticsLabel: 'Ano',
              builder: (context, i) => Text(['2025', '2026', '2027'][i]),
            ),
          ],
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 260, child: component),
      ),
    ),
    DocumentationDoAndDont<TrPicker>(
      type: DoAndDontType.do_,
      title: 'Mantenha itemExtent suficiente para leitura confortável (padrão 36px)',
      description:
          'Itens muito compactos prejudicam a legibilidade e a precisão de '
          'seleção em telas sensíveis ao toque.',
      code: '''
TrPickerStyle.inherit(ds).copyWith(itemExtent: 40)''',
    ),
    DocumentationDoAndDont<TrPicker>(
      type: DoAndDontType.dont_,
      title: 'Não omita semanticsLabel em seletores com múltiplas colunas numéricas',
      description:
          'Sem rótulos por roda, leitores de tela anunciam apenas números '
          'isolados sem indicar o significado de cada coluna.',
      code: '''
// Sempre informe semanticsLabel em cada TrPickerWheel.''',
    ),
    DocumentationDoAndDont<TrPicker>(
      type: DoAndDontType.dont_,
      title: 'Não remova a faixa central de seleção (selectionOverlayColor)',
      description:
          'A faixa central orienta visualmente qual item está efetivamente '
          'selecionado no cilindro.',
      code: '''
// Preserve selectionOverlayColor e selectionBorderColor com contraste claro.''',
    ),
  ];
}

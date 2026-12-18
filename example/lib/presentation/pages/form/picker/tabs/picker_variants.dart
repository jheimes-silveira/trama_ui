import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

const _variantMonths = <String>[
  'Janeiro',
  'Fevereiro',
  'Março',
  'Abril',
  'Maio',
  'Junho',
];

const _variantYears = <String>['2025', '2026', '2027'];

/// Aba Variantes da documentação de `TrPicker`.
final class PickerVariants extends ComponentVariantsTab<TrPicker> {
  /// Cria uma [PickerVariants].
  const PickerVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrPicker>> get variants => [
    DocumentationVariant<TrPicker>(
      name: 'Roda Única (TrPicker.items)',
      description:
          'Fábrica simplificada para listas de strings em uma única coluna.',
      example: DocumentationExample<TrPicker>(
        title: 'TrPicker.items',
        description: 'Seleção de mês em roda única.',
        componentBuilder: (context) =>
            TrPicker.items(items: _variantMonths, semanticsLabel: 'Mês'),
        contextBuilder: (context, component) =>
            SizedBox(width: 260, child: component),
      ),
    ),
    DocumentationVariant<TrPicker>(
      name: 'Múltiplas Rodas (TrPicker)',
      description: 'Combina duas ou mais TrPickerWheel com proporção configurável via flex.',
      example: DocumentationExample<TrPicker>(
        title: 'Mês e Ano',
        description: 'Duas rodas com loop na primeira coluna.',
        componentBuilder: (context) => TrPicker(
          wheels: [
            TrPickerWheel.builder(
              itemCount: _variantMonths.length,
              flex: 2,
              loop: true,
              semanticsLabel: 'Mês',
              builder: (context, index) => Text(_variantMonths[index]),
            ),
            TrPickerWheel.builder(
              itemCount: _variantYears.length,
              flex: 1,
              semanticsLabel: 'Ano',
              builder: (context, index) => Text(_variantYears[index]),
            ),
          ],
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 320, child: component),
      ),
    ),
    DocumentationVariant<TrPicker>(
      name: 'Desabilitado (enabled: false)',
      description: 'Bloqueia rolagem por toque, mouse e teclado.',
      example: DocumentationExample<TrPicker>(
        title: 'Seletor desabilitado',
        description: 'Mantém a visualização do valor atual sem edição.',
        componentBuilder: (context) => TrPicker.items(
          items: _variantYears,
          enabled: false,
          semanticsLabel: 'Ano desabilitado',
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 220, child: component),
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Item centralizado',
      description: 'Destacado com selectedTextStyle, ampliação magnification e faixa selectionOverlayColor.',
    ),
    StateItem(
      name: 'Itens adjacentes',
      description: 'Renderizados com textStyle em perspectiva cilíndrica.',
    ),
    StateItem(
      name: 'Desabilitado',
      description: 'Ignora gestos de rolagem e teclas de seta.',
    ),
  ];
}

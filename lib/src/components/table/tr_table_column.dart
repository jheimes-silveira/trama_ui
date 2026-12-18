import 'package:material_ui/material_ui.dart';

/// Definição de coluna para [TrTable].
class TrTableColumn<T> {
  const TrTableColumn({
    required this.label,
    required this.cellBuilder,
    this.width,
    this.flex = 1,
    this.minWidth = 96,
    this.alignment = TrTableColumnAlignment.start,
    this.primary = false,
    this.semanticLabel,
  }) : assert(
         width == null || width > 0,
         'width must be greater than zero when specified',
       ),
       assert(flex > 0, 'flex must be greater than zero'),
       assert(minWidth > 0, 'minWidth must be greater than zero');

  /// Título de exibição para a coluna.
  final String label;

  /// Construtor de célula personalizado.
  final Widget Function(BuildContext context, T row) cellBuilder;

  /// Largura fixa. Quando informada, flex e minWidth são ignorados.
  final double? width;

  /// Peso na distribuição do espaço restante, quando width é null.
  final int flex;

  /// Largura mínima da coluna flexível antes do modo compacto.
  final double minWidth;

  /// Alinhamento do texto para células nesta coluna.
  final TrTableColumnAlignment alignment;

  /// Coluna título no modo cards. No máximo uma; sem nenhuma, vale a primeira.
  final bool primary;

  /// Rótulo acessível quando label sozinho não descreve a coluna.
  final String? semanticLabel;
}

/// Responsivo do [TrTable].
enum TrTableResponsive {
  /// Mantém header, linhas e footer alinhados na mesma largura total
  /// mínima, dentro de scroll horizontal.
  scroll,

  /// Cada linha vira um card; a coluna primary é o título e as demais
  /// viram pares rótulo e valor.
  cards,
}

/// Alinhamento da coluna no layout da tabela.
enum TrTableColumnAlignment { start, center, end }

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/divider/tr_divider_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Um separador visual horizontal ou vertical estilizado com [TrTheme].
///
/// Usa [TrDividerStyle.inherit] por padrão, derivando a cor do traço de
/// `TrColors.outlineVariant` e o espaçamento ao redor de `TrSpacing`.
class TrDivider extends StatelessWidget {
  /// Cria um [TrDivider].
  const TrDivider({
    this.axis = Axis.horizontal,
    this.style,
    this.semanticsLabel,
    super.key,
  });

  /// Cria um [TrDivider] horizontal.
  const TrDivider.horizontal({
    this.style,
    this.semanticsLabel,
    super.key,
  }) : axis = Axis.horizontal;

  /// Cria um [TrDivider] vertical.
  const TrDivider.vertical({
    this.style,
    this.semanticsLabel,
    super.key,
  }) : axis = Axis.vertical;

  /// Orientação da linha divisória.
  final Axis axis;

  /// Sobrescrita opcional de estilo. Usa [TrDividerStyle.inherit] por padrão.
  final TrDividerStyle? style;

  /// Descrição acessível opcional para leitores de tela.
  ///
  /// Quando omitida, o divisor é tratado como decorativo e excluído da
  /// semântica.
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle =
        style ?? TrDividerStyle.inherit(theme, axis: axis);

    final line = DecoratedBox(
      decoration: BoxDecoration(color: effectiveStyle.color),
    );

    final sizedLine = axis == Axis.horizontal
        ? LimitedBox(
            maxWidth: 200,
            child: SizedBox(
              width: double.infinity,
              height: effectiveStyle.width,
              child: line,
            ),
          )
        : LimitedBox(
            maxHeight: 24,
            child: SizedBox(
              width: effectiveStyle.width,
              height: double.infinity,
              child: line,
            ),
          );

    final padded = Padding(
      padding: effectiveStyle.padding,
      child: sizedLine,
    );

    if (semanticsLabel != null) {
      return Semantics(
        container: true,
        label: semanticsLabel,
        child: padded,
      );
    }

    return ExcludeSemantics(child: padded);
  }
}

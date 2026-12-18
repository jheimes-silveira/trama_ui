import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração de estilo visual para [TrTable].
@immutable
final class TrTableStyle {
  /// Cria um [TrTableStyle] com todos os campos fornecidos.
  const TrTableStyle({
    required this.tableBackgroundColor,
    required this.headerBackgroundColor,
    required this.headerTextColor,
    required this.zebraColor,
    required this.hoverColor,
    required this.borderColor,
    required this.borderRadius,
    required this.cellPadding,
    required this.cardsSpacing,
    required this.headerTextStyle,
    required this.cellTextStyle,
    required this.footerTextStyle,
    required this.captionTextStyle,
    required this.emptyStateTextStyle,
    required this.rowMinHeight,
  });

  /// Cria um [TrTableStyle] derivado de [theme].
  factory TrTableStyle.inherit(TrTheme theme) {
    return TrTableStyle(
      tableBackgroundColor: theme.colors.surface,
      headerBackgroundColor: theme.colors.surfaceContainerHighest,
      headerTextColor: theme.colors.onSurfaceVariant,
      zebraColor: theme.colors.surfaceVariant.withValues(alpha: 0.4),
      hoverColor: theme.colors.primary.withValues(alpha: 0.06),
      borderColor: theme.colors.outline,
      borderRadius: theme.borderRadius.sm,
      cellPadding: EdgeInsets.symmetric(
        horizontal: theme.spacing.md,
        vertical: theme.spacing.sm,
      ),
      cardsSpacing: theme.spacing.sm,
      headerTextStyle: theme.typography.labelMedium.copyWith(
        fontWeight: FontWeight.bold,
        color: theme.colors.onSurfaceVariant,
      ),
      cellTextStyle: theme.typography.bodyMedium.copyWith(
        color: theme.colors.onSurface,
      ),
      footerTextStyle: theme.typography.bodyMedium.copyWith(
        fontWeight: FontWeight.w600,
        color: theme.colors.onSurfaceVariant,
      ),
      captionTextStyle: theme.typography.titleMedium.copyWith(
        fontWeight: FontWeight.bold,
        color: theme.colors.onSurface,
      ),
      emptyStateTextStyle: theme.typography.bodyMedium.copyWith(
        color: theme.colors.onSurfaceVariant,
      ),
      rowMinHeight: 52.0,
    );
  }

  /// Cor de fundo da tabela.
  final Color tableBackgroundColor;

  /// Cor de fundo do cabeçalho.
  final Color headerBackgroundColor;

  /// Cor do texto do cabeçalho.
  final Color headerTextColor;

  /// Cor de fundo alternada das linhas (zebra).
  final Color zebraColor;

  /// Cor de fundo ao passar o mouse sobre uma linha.
  final Color hoverColor;

  /// Cor da borda.
  final Color borderColor;

  /// Raio de borda.
  final BorderRadiusGeometry borderRadius;

  /// Preenchimento de célula.
  final EdgeInsetsGeometry cellPadding;

  /// Espaçamento vertical entre cards no modo cards.
  final double cardsSpacing;

  /// Estilo do texto do cabeçalho.
  final TextStyle headerTextStyle;

  /// Estilo do texto das células.
  final TextStyle cellTextStyle;

  /// Estilo do texto do rodapé.
  final TextStyle footerTextStyle;

  /// Estilo do texto da legenda.
  final TextStyle captionTextStyle;

  /// Estilo do texto do estado vazio.
  final TextStyle emptyStateTextStyle;

  /// Altura mínima de cada linha (nunca altura fixa).
  final double rowMinHeight;

  /// Retorna uma cópia com os campos fornecidos substituídos.
  TrTableStyle copyWith({
    Color? tableBackgroundColor,
    Color? headerBackgroundColor,
    Color? headerTextColor,
    Color? zebraColor,
    Color? hoverColor,
    Color? borderColor,
    BorderRadiusGeometry? borderRadius,
    EdgeInsetsGeometry? cellPadding,
    double? cardsSpacing,
    TextStyle? headerTextStyle,
    TextStyle? cellTextStyle,
    TextStyle? footerTextStyle,
    TextStyle? captionTextStyle,
    TextStyle? emptyStateTextStyle,
    double? rowMinHeight,
  }) {
    return TrTableStyle(
      tableBackgroundColor: tableBackgroundColor ?? this.tableBackgroundColor,
      headerBackgroundColor:
          headerBackgroundColor ?? this.headerBackgroundColor,
      headerTextColor: headerTextColor ?? this.headerTextColor,
      zebraColor: zebraColor ?? this.zebraColor,
      hoverColor: hoverColor ?? this.hoverColor,
      borderColor: borderColor ?? this.borderColor,
      borderRadius: borderRadius ?? this.borderRadius,
      cellPadding: cellPadding ?? this.cellPadding,
      cardsSpacing: cardsSpacing ?? this.cardsSpacing,
      headerTextStyle: headerTextStyle ?? this.headerTextStyle,
      cellTextStyle: cellTextStyle ?? this.cellTextStyle,
      footerTextStyle: footerTextStyle ?? this.footerTextStyle,
      captionTextStyle: captionTextStyle ?? this.captionTextStyle,
      emptyStateTextStyle: emptyStateTextStyle ?? this.emptyStateTextStyle,
      rowMinHeight: rowMinHeight ?? this.rowMinHeight,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrTableStyle &&
            other.tableBackgroundColor == tableBackgroundColor &&
            other.headerBackgroundColor == headerBackgroundColor &&
            other.headerTextColor == headerTextColor &&
            other.zebraColor == zebraColor &&
            other.hoverColor == hoverColor &&
            other.borderColor == borderColor &&
            other.borderRadius == borderRadius &&
            other.cellPadding == cellPadding &&
            other.cardsSpacing == cardsSpacing &&
            other.headerTextStyle == headerTextStyle &&
            other.cellTextStyle == cellTextStyle &&
            other.footerTextStyle == footerTextStyle &&
            other.captionTextStyle == captionTextStyle &&
            other.emptyStateTextStyle == emptyStateTextStyle &&
            other.rowMinHeight == rowMinHeight);
  }

  @override
  int get hashCode => Object.hashAll(<Object?>[
    tableBackgroundColor,
    headerBackgroundColor,
    headerTextColor,
    zebraColor,
    hoverColor,
    borderColor,
    borderRadius,
    cellPadding,
    cardsSpacing,
    headerTextStyle,
    cellTextStyle,
    footerTextStyle,
    captionTextStyle,
    emptyStateTextStyle,
    rowMinHeight,
  ]);
}

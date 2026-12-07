import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração visual e de layout para [TrScaffold].
@immutable
final class TrScaffoldStyle {
  /// Cria um [TrScaffoldStyle].
  const TrScaffoldStyle({
    required this.backgroundColor,
    required this.sidebarBackgroundColor,
    required this.sidebarBorderColor,
    required this.childPadding,
    this.headerDecoration,
    this.footerDecoration,
  });

  /// Deriva um [TrScaffoldStyle] a partir de [theme].
  factory TrScaffoldStyle.inherit(TrTheme theme) {
    return TrScaffoldStyle(
      backgroundColor: theme.colors.background,
      sidebarBackgroundColor: theme.colors.surface,
      sidebarBorderColor: theme.colors.outlineVariant,
      childPadding: EdgeInsets.symmetric(horizontal: theme.spacing.md),
    );
  }

  /// Cor de fundo aplicada à superfície do scaffold.
  final Color backgroundColor;

  /// Cor de fundo aplicada ao slot opcional [TrScaffold.sidebar].
  final Color sidebarBackgroundColor;

  /// Cor da borda divisória entre [TrScaffold.sidebar] e o conteúdo principal.
  final Color sidebarBorderColor;

  /// Preenchimento aplicado ao redor do conteúdo principal quando `TrScaffold.childPad` é `true`.
  final EdgeInsetsGeometry childPadding;

  /// Decoração opcional aplicada atrás de [TrScaffold.header].
  final BoxDecoration? headerDecoration;

  /// Decoração opcional aplicada atrás de [TrScaffold.footer].
  final BoxDecoration? footerDecoration;

  /// Retorna uma cópia deste estilo com os campos fornecidos substituídos.
  TrScaffoldStyle copyWith({
    Color? backgroundColor,
    Color? sidebarBackgroundColor,
    Color? sidebarBorderColor,
    EdgeInsetsGeometry? childPadding,
    BoxDecoration? headerDecoration,
    BoxDecoration? footerDecoration,
  }) {
    return TrScaffoldStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      sidebarBackgroundColor:
          sidebarBackgroundColor ?? this.sidebarBackgroundColor,
      sidebarBorderColor: sidebarBorderColor ?? this.sidebarBorderColor,
      childPadding: childPadding ?? this.childPadding,
      headerDecoration: headerDecoration ?? this.headerDecoration,
      footerDecoration: footerDecoration ?? this.footerDecoration,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrScaffoldStyle].
  static TrScaffoldStyle lerp(
    TrScaffoldStyle a,
    TrScaffoldStyle b,
    double t,
  ) {
    return TrScaffoldStyle(
      backgroundColor:
          Color.lerp(a.backgroundColor, b.backgroundColor, t) ??
          a.backgroundColor,
      sidebarBackgroundColor:
          Color.lerp(a.sidebarBackgroundColor, b.sidebarBackgroundColor, t) ??
          a.sidebarBackgroundColor,
      sidebarBorderColor:
          Color.lerp(a.sidebarBorderColor, b.sidebarBorderColor, t) ??
          a.sidebarBorderColor,
      childPadding:
          EdgeInsetsGeometry.lerp(a.childPadding, b.childPadding, t) ??
          a.childPadding,
      headerDecoration: BoxDecoration.lerp(
        a.headerDecoration,
        b.headerDecoration,
        t,
      ),
      footerDecoration: BoxDecoration.lerp(
        a.footerDecoration,
        b.footerDecoration,
        t,
      ),
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrScaffoldStyle &&
            other.backgroundColor == backgroundColor &&
            other.sidebarBackgroundColor == sidebarBackgroundColor &&
            other.sidebarBorderColor == sidebarBorderColor &&
            other.childPadding == childPadding &&
            other.headerDecoration == headerDecoration &&
            other.footerDecoration == footerDecoration);
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    sidebarBackgroundColor,
    sidebarBorderColor,
    childPadding,
    headerDecoration,
    footerDecoration,
  );
}

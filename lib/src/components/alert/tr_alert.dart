import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/alert/tr_alert_style.dart';
import 'package:trama_ui/src/iconography/iconography.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Banner de feedback contextual que exibe um título, subtítulo opcional e
/// ícone semântico estilizado com [TrTheme] e anunciado via `Semantics(liveRegion: true)`.
class TrAlert extends StatelessWidget {
  /// Cria um [TrAlert].
  const TrAlert({
    required this.title,
    this.subtitle,
    this.icon,
    this.variant = TrAlertVariant.default_,
    this.style,
    this.semanticsLabel,
    super.key,
  });

  /// Cria um [TrAlert] destrutivo/de erro.
  const TrAlert.destructive({
    required this.title,
    this.subtitle,
    this.icon,
    this.style,
    this.semanticsLabel,
    super.key,
  }) : variant = TrAlertVariant.destructive;

  /// Cria um [TrAlert] de aviso.
  const TrAlert.warning({
    required this.title,
    this.subtitle,
    this.icon,
    this.style,
    this.semanticsLabel,
    super.key,
  }) : variant = TrAlertVariant.warning;

  /// Cria um [TrAlert] de sucesso.
  const TrAlert.success({
    required this.title,
    this.subtitle,
    this.icon,
    this.style,
    this.semanticsLabel,
    super.key,
  }) : variant = TrAlertVariant.success;

  /// Widget de título principal do alerta.
  final Widget title;

  /// Widget opcional de descrição complementar abaixo de [title].
  final Widget? subtitle;

  /// Sobrescrita opcional de ícone inicial. O padrão é um [TrIcon] semântico para [variant].
  final Widget? icon;

  /// Variante semântica que controla as cores de superfície, borda, ícone e texto.
  final TrAlertVariant variant;

  /// Sobrescrita opcional de estilo. O padrão é [TrAlertStyle.inherit].
  final TrAlertStyle? style;

  /// Rótulo explícito opcional para anúncio de acessibilidade.
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle =
        style ?? TrAlertStyle.inherit(theme, variant: variant);

    final defaultIconData = switch (variant) {
      TrAlertVariant.default_ => TrIcons.info,
      TrAlertVariant.destructive => TrIcons.error,
      TrAlertVariant.warning => TrIcons.warning,
      TrAlertVariant.success => TrIcons.checkCircle,
    };

    final resolvedIcon = IconTheme.merge(
      data: IconThemeData(
        color: effectiveStyle.iconColor,
        size: effectiveStyle.iconSize,
      ),
      child:
          icon ??
          TrIcon(
            defaultIconData,
            size: effectiveStyle.iconSize,
            color: effectiveStyle.iconColor,
          ),
    );

    return Semantics(
      container: true,
      liveRegion: true,
      label: semanticsLabel,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: effectiveStyle.backgroundColor,
          borderRadius: effectiveStyle.borderRadius,
          border: effectiveStyle.borderWidth > 0
              ? Border.all(
                  color: effectiveStyle.borderColor,
                  width: effectiveStyle.borderWidth,
                )
              : null,
        ),
        child: Padding(
          padding: effectiveStyle.padding,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              resolvedIcon,
              SizedBox(width: effectiveStyle.spacing),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    DefaultTextStyle.merge(
                      style: effectiveStyle.titleTextStyle,
                      child: title,
                    ),
                    if (subtitle != null) ...<Widget>[
                      SizedBox(height: effectiveStyle.titleSpacing),
                      DefaultTextStyle.merge(
                        style: effectiveStyle.subtitleTextStyle,
                        child: subtitle!,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

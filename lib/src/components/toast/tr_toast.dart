import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/components/tappable/tappable.dart';
import 'package:trama_ui/src/components/toast/tr_toast_style.dart';
import 'package:trama_ui/src/iconography/iconography.dart';
import 'package:trama_ui/src/localization/tr_localizations.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Cartão de notificação toast estilizado com [TrTheme] e anunciado para
/// tecnologias assistivas via `Semantics(liveRegion: true)`.
class TrToast extends StatelessWidget {
  /// Cria um [TrToast].
  const TrToast({
    required this.title,
    this.description,
    this.icon,
    this.suffix,
    this.variant = TrToastVariant.default_,
    this.style,
    this.onDismiss,
    this.showCloseButton = false,
    this.semanticsLabel,
    super.key,
  });

  /// Cria um [TrToast] de sucesso.
  const TrToast.success({
    required this.title,
    this.description,
    this.icon,
    this.suffix,
    this.style,
    this.onDismiss,
    this.showCloseButton = false,
    this.semanticsLabel,
    super.key,
  }) : variant = TrToastVariant.success;

  /// Cria um [TrToast] de aviso.
  const TrToast.warning({
    required this.title,
    this.description,
    this.icon,
    this.suffix,
    this.style,
    this.onDismiss,
    this.showCloseButton = false,
    this.semanticsLabel,
    super.key,
  }) : variant = TrToastVariant.warning;

  /// Cria um [TrToast] destrutivo/de erro.
  const TrToast.destructive({
    required this.title,
    this.description,
    this.icon,
    this.suffix,
    this.style,
    this.onDismiss,
    this.showCloseButton = false,
    this.semanticsLabel,
    super.key,
  }) : variant = TrToastVariant.destructive;

  /// Widget de título principal do toast.
  final Widget title;

  /// Texto de apoio opcional renderizado abaixo de [title].
  final Widget? description;

  /// Widget de ícone inicial opcional que sobrescreve o [TrIcon] semântico padrão.
  final Widget? icon;

  /// Widget de ação final opcional posicionado antes do botão de fechar opcional.
  final Widget? suffix;

  /// Variante visual semântica do toast.
  final TrToastVariant variant;

  /// Sobrescrita opcional de estilo. O padrão é [TrToastStyle.inherit].
  final TrToastStyle? style;

  /// Callback invocado quando o botão de fechar é ativado.
  final VoidCallback? onDismiss;

  /// Se deve renderizar um botão de fechar acessível quando [onDismiss] é fornecido.
  final bool showCloseButton;

  /// Rótulo explícito opcional de anúncio de acessibilidade.
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle =
        style ?? TrToastStyle.inherit(theme, variant: variant);
    final l10n = TrLocalizations.of(context);

    final defaultIconData = switch (variant) {
      TrToastVariant.default_ => TrIcons.info,
      TrToastVariant.success => TrIcons.checkCircle,
      TrToastVariant.warning => TrIcons.warning,
      TrToastVariant.destructive => TrIcons.error,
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
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: effectiveStyle.maxWidth),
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
            boxShadow: effectiveStyle.shadows,
          ),
          child: ClipRRect(
            borderRadius: effectiveStyle.borderRadius,
            child: Material(
              type: MaterialType.transparency,
              child: Padding(
                padding: effectiveStyle.padding,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    resolvedIcon,
                    SizedBox(width: effectiveStyle.iconSpacing),
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          DefaultTextStyle.merge(
                            style: effectiveStyle.titleTextStyle,
                            child: title,
                          ),
                          if (description != null) ...<Widget>[
                            SizedBox(height: effectiveStyle.titleSpacing),
                            DefaultTextStyle.merge(
                              style: effectiveStyle.descriptionTextStyle,
                              child: description!,
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (suffix != null) ...<Widget>[
                      SizedBox(width: effectiveStyle.iconSpacing),
                      suffix!,
                    ],
                    if (showCloseButton && onDismiss != null) ...<Widget>[
                      SizedBox(width: effectiveStyle.iconSpacing),
                      TrTappable(
                        semanticsLabel: l10n.closeLabel,
                        onPress: onDismiss,
                        borderRadius: theme.borderRadius.xs,
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: TrIcon(
                            TrIcons.close,
                            size: 16,
                            color: effectiveStyle.titleTextStyle.color,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

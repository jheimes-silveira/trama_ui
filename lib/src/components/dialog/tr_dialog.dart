import 'dart:ui' show SemanticsRole;

import 'package:flutter/material.dart';
import 'package:trama_ui/src/components/dialog/tr_dialog_style.dart';
import 'package:trama_ui/src/localization/tr_localizations.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Exibe um [TrDialog] modal acima da rota atual com scrim, suporte à tecla
/// `Escape` e confinamento de foco via [FocusScope].
Future<T?> showTrDialog<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool barrierDismissible = true,
  Color? barrierColor,
  String? barrierLabel,
  bool useRootNavigator = true,
  RouteSettings? routeSettings,
  Offset? anchorPoint,
  TrDialogStyle? style,
  bool useSafeArea = true,
}) {
  final theme = TrTheme.of(context);
  final effectiveStyle = style ?? TrDialogStyle.inherit(theme);
  final l10n = TrLocalizations.of(context);
  final disableAnimations = MediaQuery.maybeDisableAnimationsOf(context) ?? false;

  return Navigator.of(context, rootNavigator: useRootNavigator).push<T>(
    RawDialogRoute<T>(
      barrierDismissible: barrierDismissible,
      barrierColor: barrierColor ?? effectiveStyle.barrierColor,
      barrierLabel: barrierLabel ?? l10n.closeLabel,
      transitionDuration: disableAnimations
          ? Duration.zero
          : effectiveStyle.transitionDuration,
      settings: routeSettings,
      anchorPoint: anchorPoint,
      pageBuilder: (dialogContext, animation, secondaryAnimation) {
        Widget dialog = builder(dialogContext);
        if (useSafeArea) {
          dialog = SafeArea(child: dialog);
        }

        return Actions(
          actions: <Type, Action<Intent>>{
            DismissIntent: CallbackAction<DismissIntent>(
              onInvoke: (_) {
                if (barrierDismissible) {
                  Navigator.of(dialogContext).maybePop();
                }
                return null;
              },
            ),
          },
          child: dialog,
        );
      },
      transitionBuilder: (dialogContext, animation, secondaryAnimation, child) {
        final reduceMotion =
            MediaQuery.maybeDisableAnimationsOf(dialogContext) ??
            disableAnimations;
        if (reduceMotion) {
          return child;
        }
        final curved = CurvedAnimation(
          parent: animation,
          curve: effectiveStyle.transitionCurve,
          reverseCurve: effectiveStyle.transitionCurve.flipped,
        );
        return FadeTransition(
          opacity: curved,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.96, end: 1.0).animate(curved),
            child: child,
          ),
        );
      },
    ),
  );
}

/// Contêiner de diálogo modal estilizado com [TrTheme], expondo semântica no
/// escopo da rota (`scopesRoute: true`, `namesRoute: true`), confinamento de
/// foco via [FocusScope] e layouts de ações horizontal, vertical ou adaptativo.
class TrDialog extends StatelessWidget {
  /// Cria um [TrDialog].
  const TrDialog({
    this.title,
    this.body,
    this.actions = const <Widget>[],
    this.direction = Axis.horizontal,
    this.style,
    this.semanticsLabel,
    this.constraints,
    super.key,
  }) : _isRaw = false,
       assert(
         // ignore: prefer_is_not_empty
         title != null || body != null || actions.length > 0,
         'TrDialog requires at least title, body, or actions.',
       );

  /// Cria um [TrDialog] com ações dispostas horizontalmente quando houver espaço.
  const TrDialog.horizontal({
    this.title,
    this.body,
    this.actions = const <Widget>[],
    this.style,
    this.semanticsLabel,
    this.constraints,
    super.key,
  }) : direction = Axis.horizontal,
       _isRaw = false,
       assert(
         // ignore: prefer_is_not_empty
         title != null || body != null || actions.length > 0,
         'TrDialog.horizontal requires at least title, body, or actions.',
       );

  /// Cria um [TrDialog] com ações empilhadas verticalmente em toda a largura.
  const TrDialog.vertical({
    this.title,
    this.body,
    this.actions = const <Widget>[],
    this.style,
    this.semanticsLabel,
    this.constraints,
    super.key,
  }) : direction = Axis.vertical,
       _isRaw = false,
       assert(
         // ignore: prefer_is_not_empty
         title != null || body != null || actions.length > 0,
         'TrDialog.vertical requires at least title, body, or actions.',
       );

  /// Cria um [TrDialog] que alterna entre layouts de ações horizontal e vertical
  /// conforme a largura disponível da viewport.
  const TrDialog.adaptive({
    this.title,
    this.body,
    this.actions = const <Widget>[],
    this.style,
    this.semanticsLabel,
    this.constraints,
    super.key,
  }) : direction = null,
       _isRaw = false,
       assert(
         // ignore: prefer_is_not_empty
         title != null || body != null || actions.length > 0,
         'TrDialog.adaptive requires at least title, body, or actions.',
       );

  /// Cria um [TrDialog] que renderiza um [child] arbitrário dentro da superfície
  /// modal estilizada sem os slots padrão de título/corpo/ações.
  const TrDialog.raw({
    required Widget child,
    this.style,
    this.semanticsLabel,
    this.constraints,
    super.key,
  }) : title = null,
       body = child,
       actions = const <Widget>[],
       direction = Axis.horizontal,
       _isRaw = true;

  /// Widget de título opcional exibido no topo do diálogo.
  final Widget? title;

  /// Conteúdo principal opcional exibido abaixo de [title].
  final Widget? body;

  /// Widgets de ação posicionados na parte inferior do diálogo.
  final List<Widget> actions;

  /// Direção do layout da barra de ações; `null` seleciona automaticamente pela largura da tela.
  final Axis? direction;

  /// Sobrescrita opcional de estilo visual. Usa [TrDialogStyle.inherit] por padrão.
  final TrDialogStyle? style;

  /// Rótulo acessível opcional da rota. Usa [TrLocalizations.dialogLabel] por padrão.
  final String? semanticsLabel;

  /// Restrições de tamanho opcionais que sobrescrevem [TrDialogStyle.maxWidth].
  final BoxConstraints? constraints;

  final bool _isRaw;

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = style ?? TrDialogStyle.inherit(theme);
    final l10n = TrLocalizations.of(context);
    final effectiveLabel = semanticsLabel ?? l10n.dialogLabel;
    final viewportWidth = MediaQuery.sizeOf(context).width;
    final effectiveDirection =
        direction ?? (viewportWidth < 480 ? Axis.vertical : Axis.horizontal);

    return Semantics(
      container: true,
      scopesRoute: true,
      namesRoute: true,
      explicitChildNodes: true,
      role: SemanticsRole.dialog,
      label: effectiveLabel,
      child: Center(
        child: Padding(
          padding: effectiveStyle.insetPadding,
          child: FocusScope(
            autofocus: true,
            child: ConstrainedBox(
              constraints:
                  constraints ??
                  BoxConstraints(maxWidth: effectiveStyle.maxWidth),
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
                      padding: effectiveStyle.contentPadding,
                      child: _isRaw
                          ? body!
                          : _buildStructuredContent(
                              effectiveStyle,
                              effectiveDirection,
                            ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStructuredContent(
    TrDialogStyle effectiveStyle,
    Axis effectiveDirection,
  ) {
    return LayoutBuilder(
      builder: (context, boxConstraints) {
        final hasHeaderOrBody = title != null || body != null;
        final headerAndBody = Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            if (title != null)
              DefaultTextStyle.merge(
                style: effectiveStyle.titleTextStyle,
                child: title!,
              ),
            if (title != null && body != null)
              SizedBox(height: effectiveStyle.titleSpacing),
            if (body != null)
              DefaultTextStyle.merge(
                style: effectiveStyle.bodyTextStyle,
                child: body!,
              ),
          ],
        );

        final scrollableHeaderAndBody = boxConstraints.hasBoundedHeight
            ? Flexible(
                child: SingleChildScrollView(child: headerAndBody),
              )
            : headerAndBody;

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            if (hasHeaderOrBody) scrollableHeaderAndBody,
            if (hasHeaderOrBody && actions.isNotEmpty)
              SizedBox(height: effectiveStyle.actionsSpacing),
            if (actions.isNotEmpty)
              _buildActions(effectiveStyle, effectiveDirection),
          ],
        );
      },
    );
  }

  Widget _buildActions(TrDialogStyle effectiveStyle, Axis effectiveDirection) {
    if (effectiveDirection == Axis.vertical) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          for (var i = 0; i < actions.length; i++) ...<Widget>[
            if (i > 0) SizedBox(height: effectiveStyle.actionGap),
            actions[i],
          ],
        ],
      );
    }

    return OverflowBar(
      alignment: MainAxisAlignment.end,
      overflowAlignment: OverflowBarAlignment.end,
      spacing: effectiveStyle.actionGap,
      overflowSpacing: effectiveStyle.actionGap,
      children: actions,
    );
  }
}

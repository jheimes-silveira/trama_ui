import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/components/button/button.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Opções de orientação de layout para [TrFixedBottomBar].
enum TrFixedBottomBarStyle {
  /// Posiciona as ações negativa, o widget central opcional e a positiva em linha.
  row,

  /// Empilha verticalmente o texto opcional, o widget central e as ações positiva e negativa.
  column,
}

/// Barra de ações inferior fixa integrada ao [TrScaffold].
class TrFixedBottomBar extends StatelessWidget {
  /// Cria um [TrFixedBottomBar].
  const TrFixedBottomBar({
    super.key,
    this.textPositive,
    this.onPressedPositive,
    this.textNegative,
    this.onPressedNegative,
    this.center,
    this.text,
    this.style = TrFixedBottomBarStyle.column,
    this.isLoadingPositive = false,
    this.isLoadingNegative = false,
  });

  /// Rótulo do botão de ação positiva primária.
  final String? textPositive;

  /// Callback invocado quando a ação positiva primária é pressionada.
  final VoidCallback? onPressedPositive;

  /// Rótulo do botão de ação negativa secundária.
  final String? textNegative;

  /// Callback invocado quando a ação negativa secundária é pressionada.
  final VoidCallback? onPressedNegative;

  /// Widget personalizado opcional posicionado entre ou acima dos botões de ação.
  final Widget? center;

  /// Legenda informativa opcional exibida acima dos botões de ação.
  final String? text;

  /// Disposição de layout das ações (`row` ou `column`).
  final TrFixedBottomBarStyle style;

  /// Indica se a ação positiva exibe um spinner de carregamento e bloqueia toques.
  final bool isLoadingPositive;

  /// Indica se a ação negativa exibe um spinner de carregamento e bloqueia toques.
  final bool isLoadingNegative;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Container(
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surface,
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: ds.colors.scrim.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
        border: ds.borderWidth > 0
            ? Border(
                top: BorderSide(
                  color: ds.colors.outlineVariant.withValues(alpha: 0.5),
                  width: ds.borderWidth,
                ),
              )
            : null,
      ),
      child: SafeArea(
        top: false,
        child: style == TrFixedBottomBarStyle.column
            ? _buildColumn(ds)
            : _buildRow(ds),
      ),
    );
  }

  Widget _buildRow(TrTheme ds) {
    final row = Row(
      children: <Widget>[
        if (textNegative != null) ...<Widget>[
          Expanded(
            child: TrButton(
              onPressed: isLoadingNegative ? null : onPressedNegative,
              label: textNegative!,
              variant: TrButtonVariant.secondary,
              isLoading: isLoadingNegative,
            ),
          ),
          SizedBox(width: ds.spacing.sm),
        ],
        if (center != null) ...<Widget>[
          Flexible(child: center!),
          SizedBox(width: ds.spacing.sm),
        ],
        if (textPositive != null)
          Expanded(
            flex: 2,
            child: TrButton(
              onPressed: isLoadingPositive ? null : onPressedPositive,
              label: textPositive!,
              isLoading: isLoadingPositive,
            ),
          ),
      ],
    );

    if (text != null) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(
            text!,
            style: ds.typography.bodyMedium.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: ds.spacing.md),
          row,
        ],
      );
    }

    return row;
  }

  Widget _buildColumn(TrTheme ds) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (text != null) ...<Widget>[
          Text(
            text!,
            style: ds.typography.bodyMedium.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: ds.spacing.md),
        ],
        if (center != null) ...<Widget>[
          center!,
          SizedBox(height: ds.spacing.sm),
        ],
        if (textPositive != null)
          TrButton(
            onPressed: isLoadingPositive ? null : onPressedPositive,
            label: textPositive!,
            isLoading: isLoadingPositive,
          ),
        if (textPositive != null && textNegative != null)
          SizedBox(height: ds.spacing.sm),
        if (textNegative != null)
          TrButton(
            onPressed: isLoadingNegative ? null : onPressedNegative,
            label: textNegative!,
            variant: TrButtonVariant.secondary,
            isLoading: isLoadingNegative,
          ),
      ],
    );
  }
}

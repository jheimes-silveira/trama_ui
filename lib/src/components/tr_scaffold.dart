import 'package:trama_ui/src/components/tr_app_bar.dart';
import 'package:trama_ui/src/components/tr_button.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_appbar/flutter_appbar.dart' as fa;

/// Um widget especializado que oferece suporte a cabeçalhos flexíveis
/// (via flutter_appbar)
/// e uma barra de ações fixa (TrFixedBottomBar).
class TrScaffold extends StatelessWidget {
  const TrScaffold({
    required this.body,
    super.key,
    this.appBars,
    this.appBar,
    this.bottomNavigationBar,
    this.fixedBottomBar,
    this.isScrollable = true,
    this.bottomSheet,
    this.floatingActionButton,
    this.backgroundColor,
    this.resizeToAvoidBottomInset,
    this.controller,
    this.isBottomBarScrollable = false,
    this.drawer,
    this.endDrawer,
    this.onDrawerChanged,
    this.onEndDrawerChanged,
  });

  /// O conteúdo principal da tela.
  final Widget body;

  /// Uma lista de cabeçalhos que serão sincronizados com o scroll.
  /// Isolam internamente a biblioteca de appbars.
  /// É ignorado se [appBar] for fornecido.
  final List<TrAppBar>? appBars;

  /// Um appBar padrão do Flutter. Quando fornecido, invalida [appBars] e usa
  /// o comportamento padrão do Scaffold com uma única appBar.
  final PreferredSizeWidget? appBar;

  /// A barra de navegação inferior padrão.
  final Widget? bottomNavigationBar;

  /// Uma barra de ações fixa que aparece acima da [bottomNavigationBar].
  final TrFixedBottomBar? fixedBottomBar;

  /// Se true, ativa o comportamento de scroll sincronizado entre
  /// o body e o appBar.
  /// Padrão é true.
  final bool isScrollable;

  /// Widget opcional para overlays inferiores.
  final Widget? bottomSheet;

  /// Widget opcional para ações flutuantes.
  final Widget? floatingActionButton;

  /// Cor de fundo do scaffold. Se null, usa a cor do tema.
  final Color? backgroundColor;

  /// Se o scaffold deve redimensionar quando o teclado aparece.
  final bool? resizeToAvoidBottomInset;

  /// Opcional: Controller de scroll para sincronizar com os appBars.
  final TrScrollController? controller;

  /// Se true, o [bottomNavigationBar] (ou [fixedBottomBar]) irá ocultar/mostrar junto com o scroll.
  final bool isBottomBarScrollable;

  /// Painel lateral opcional que desliza do lado esquerdo.
  final Widget? drawer;

  /// Painel lateral opcional que desliza do lado direito.
  final Widget? endDrawer;

  /// Callback chamado quando o estado do [drawer] muda.
  final DrawerCallback? onDrawerChanged;

  /// Callback chamado quando o estado do [endDrawer] muda.
  final DrawerCallback? onEndDrawerChanged;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    var effectiveBody = body;

    // Se appBar for fornecido, invalidamos appBars e usamos
    // comportamento padrão
    final useAppBar = appBar != null;

    // Se for scrollable, tiver appBars E NÃO tiver appBar customizado
    if (!useAppBar && isScrollable && appBars != null && appBars!.isNotEmpty) {
      final faAppBars = appBars!.map((trAppBar) {
        final behavior = switch (trAppBar.behavior) {
          TrAppBarBehavior.floating => const fa.MaterialAppBarBehavior(
            floating: true,
            bouncing: true,
          ),
          TrAppBarBehavior.pinned => const fa.AbsoluteAppBarBehavior(),
          TrAppBarBehavior.normal => const fa.MaterialAppBarBehavior(
            bouncing: true,
          ),
        };

        return fa.AppBar(behavior: behavior, body: trAppBar);
      }).toList();

      effectiveBody = fa.AppBarConnection(
        appBars: faAppBars,
        controller: controller?.appBarController,
        scrollController: controller,
        child: body,
      );
    }

    return Scaffold(
      backgroundColor: backgroundColor ?? ds.colors.background,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      // Se NÃO for scrollable e NÃO tiver appBar customizado,
      // passamos o primeiro appBars normalmente
      // Se tiver appBar customizado, usamos ele
      appBar: useAppBar
          ? appBar
          : (!isScrollable && appBars != null && appBars!.isNotEmpty
                ? appBars!.first
                : null),
      body: effectiveBody,
      bottomNavigationBar: _buildBottomStack(context),
      bottomSheet: bottomSheet,
      floatingActionButton: floatingActionButton,
      drawer: drawer,
      endDrawer: endDrawer,
      onDrawerChanged: onDrawerChanged,
      onEndDrawerChanged: onEndDrawerChanged,
    );
  }

  Widget? _buildBottomStack(BuildContext context) {
    if (fixedBottomBar == null && bottomNavigationBar == null) return null;

    final Widget child = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ?fixedBottomBar,
        ?bottomNavigationBar,
      ],
    );

    if (isBottomBarScrollable && controller != null) {
      return ListenableBuilder(
        listenable: controller!.appBarController,
        builder: (context, child) {
          // Sincroniza com o primeiro appBar (se houver)
          final percent = controller!.getShrinkedPercent(0);
          return Align(
            heightFactor: 1.0 - percent,
            alignment: Alignment.topCenter,
            child: Opacity(
              opacity: (1.0 - (percent * 1.5)).clamp(0.0, 1.0),
              child: child,
            ),
          );
        },
        child: child,
      );
    }

    return child;
  }
}

enum TrFixedBottomBarStyle { row, column }

/// Uma barra de ações fixa premium para o [TrScaffold].
class TrFixedBottomBar extends StatelessWidget {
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

  final String? textPositive;
  final VoidCallback? onPressedPositive;
  final String? textNegative;
  final VoidCallback? onPressedNegative;
  final Widget? center;
  final String? text;
  final TrFixedBottomBarStyle style;
  final bool isLoadingPositive;
  final bool isLoadingNegative;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Container(
      padding: EdgeInsets.fromLTRB(
        ds.spacing.md,
        ds.spacing.md,
        ds.spacing.md,
        ds.spacing.md + (bottomPadding > 0 ? 0 : 0),
      ),
      decoration: BoxDecoration(
        color: ds.colors.surface,
        boxShadow: [
          BoxShadow(
            color: ds.colors.scrim.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
        border: Border(
          top: BorderSide(
            color: ds.colors.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: _shouldUseColumn ? _buildColumn(ds) : _buildRow(ds),
      ),
    );
  }

  bool get _shouldUseColumn {
    return style == TrFixedBottomBarStyle.column;
  }

  Widget _buildRow(TrTheme ds) {
    final row = Row(
      children: [
        if (textNegative != null) ...[
          Expanded(
            child: TrButton(
              onPressed: onPressedNegative,
              label: textNegative!,
              variant: TrButtonVariant.secondary,
              isLoading: isLoadingNegative,
            ),
          ),
          SizedBox(width: ds.spacing.sm),
        ],
        if (center != null) ...[center!, SizedBox(width: ds.spacing.sm)],
        if (textPositive != null)
          Expanded(
            flex: 2,
            child: TrButton(
              onPressed: onPressedPositive,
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
        children: [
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
      children: [
        if (text != null) ...[
          Text(
            text!,
            style: ds.typography.bodyMedium.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: ds.spacing.md),
        ],
        if (center != null) ...[center!, SizedBox(height: ds.spacing.sm)],
        if (textPositive != null)
          TrButton(
            onPressed: onPressedPositive,
            label: textPositive!,
            isLoading: isLoadingPositive,
          ),
        if (textPositive != null && textNegative != null)
          SizedBox(height: ds.spacing.sm),
        if (textNegative != null)
          TrButton(
            onPressed: onPressedNegative,
            label: textNegative!,
            variant: TrButtonVariant.secondary,
            isLoading: isLoadingNegative,
          ),
      ],
    );
  }
}

/// Um controller de scroll especializado para uso com o [TrScaffold].
/// Isola a implementação da biblioteca de appbars.
class TrScrollController extends fa.NestedScrollController {
  /// O controller interno de appbars da biblioteca subjacente.
  final fa.AppBarController appBarController = fa.AppBarController();

  /// Retorna o percentual de recolhimento (0.0 a 1.0) de um appBar específico.
  double getShrinkedPercent(int index) {
    return appBarController.positionOf(index)?.shrinkedPercent ?? 0.0;
  }

  @override
  void dispose() {
    appBarController.dispose();
    super.dispose();
  }
}

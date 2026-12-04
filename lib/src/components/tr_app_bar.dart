import 'dart:ui';

import 'package:trama_ui/trama_ui.dart' show TrScaffold;
import 'package:trama_ui/src/components/components.dart' show TrScaffold;
import 'package:trama_ui/src/components/tr_scaffold.dart' show TrScaffold;
import 'package:trama_ui/src/tokens/tr_breakpoints.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:flutter/material.dart';

enum TrAppBarBehavior {
  /// Segue o fluxo do scroll (padrão do Material).
  normal,

  /// Suma ao scrollar para cima,
  /// reaparece imediatamente ao scrollar para baixo.
  floating,

  /// Fica sempre fixado no topo.
  pinned,
}

class TrAppBar extends StatelessWidget implements PreferredSizeWidget {
  const TrAppBar({
    super.key,
    this.title,
    this.subtitle,
    this.centerTitle,
    this.actions,
    this.leading,
    this.leadingWidth,
    this.behavior = TrAppBarBehavior.normal,
    this.showBackButton = true,
    this.breadcrumbs,
    this.actionsPadding,
    this.preferredHeight = kToolbarHeight,
  }) : customBody = null;

  /// Cria um AppBar com conteúdo customizado que pode ser usado
  /// no [TrScaffold].
  const TrAppBar.raw({
    required Widget child,
    super.key,
    this.behavior = TrAppBarBehavior.normal,
    this.preferredHeight = kToolbarHeight,
  }) : customBody = child,
       title = null,
       subtitle = null,
       centerTitle = null,
       actions = null,
       leading = null,
       leadingWidth = null,
       showBackButton = true,
       breadcrumbs = null,
       actionsPadding = null;

  /// Título principal da AppBar.
  final Widget? title;

  /// Subtítulo opcional para contexto adicional.
  final String? subtitle;

  /// Se o título deve estar centralizado.
  final bool? centerTitle;

  /// Lista de ações/widgets à direita da AppBar.
  final List<Widget>? actions;

  /// Widget opcional para o lado esquerdo (antes do título).
  final Widget? leading;

  /// Largura do slot do `leading`.
  final double? leadingWidth;

  /// Comportamento de scroll do AppBar.
  final TrAppBarBehavior behavior;

  /// Se deve mostrar botão de voltar automaticamente em mobile.
  final bool showBackButton;

  /// Lista de breadcrumbs para navegação hierárquica.
  final List<TrAppBarBreadcrumb>? breadcrumbs;

  /// Padding adicional para as ações.
  final EdgeInsetsGeometry? actionsPadding;

  /// Altura preferida do AppBar.
  final double preferredHeight;

  /// Conteúdo customizado se criado via [TrAppBar.raw].
  final Widget? customBody;

  @override
  Size get preferredSize => Size.fromHeight(preferredHeight);

  static Widget asSliver({
    Key? key,
    Widget? title,
    bool? centerTitle,
    List<Widget>? actions,
    Widget? leading,
    double? leadingWidth,
    bool pinned = true,
    bool floating = false,
  }) {
    return _DSAppBarSliver(
      key: key,
      title: title,
      centerTitle: centerTitle,
      actions: actions,
      leading: leading,
      leadingWidth: leadingWidth,
      pinned: pinned,
      floating: floating,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (customBody != null) return customBody!;

    final ds = TrTheme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = TrBreakpoints.isMobile(screenWidth);

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          decoration: BoxDecoration(
            color: ds.colors.backgroundColor.withValues(alpha: 0.85),
            border: Border(
              bottom: BorderSide(
                color: ds.colors.outlineVariant.withValues(alpha: 0.5),
                width: 0.5,
              ),
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: _AppBarContent(
              title: title,
              subtitle: subtitle,
              centerTitle: centerTitle ?? isMobile,
              actions: actions,
              leading: leading,
              leadingWidth: leadingWidth,
              showBackButton: showBackButton,
              breadcrumbs: breadcrumbs,
              actionsPadding: actionsPadding,
              ds: ds,
              isMobile: isMobile,
            ),
          ),
        ),
      ),
    );
  }
}

class _AppBarContent extends StatelessWidget {
  const _AppBarContent({
    required this.title,
    required this.subtitle,
    required this.centerTitle,
    required this.actions,
    required this.leading,
    required this.leadingWidth,
    required this.showBackButton,
    required this.breadcrumbs,
    required this.actionsPadding,
    required this.ds,
    required this.isMobile,
  });

  final Widget? title;
  final String? subtitle;
  final bool? centerTitle;
  final List<Widget>? actions;
  final Widget? leading;
  final double? leadingWidth;
  final bool showBackButton;
  final List<TrAppBarBreadcrumb>? breadcrumbs;
  final EdgeInsetsGeometry? actionsPadding;
  final TrTheme ds;
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    // Altura adaptativa: mobile 56px, desktop 64px
    final height = isMobile ? 56.0 : 64.0;

    return Container(
      height: height,
      padding: EdgeInsets.symmetric(
        horizontal: _getHorizontalPadding(ds),
      ),
      child: Row(
        children: [
          // Leading slot
          _buildLeading(context),
          // Title + Subtitle ou Breadcrumbs
          Expanded(
            child: _buildTitleSection(),
          ),
          // Actions
          if (actions != null && actions!.isNotEmpty) _buildActions(ds),
        ],
      ),
    );
  }

  double _getHorizontalPadding(TrTheme ds) {
    if (isMobile) {
      return ds.spacing.sm;
    }
    return ds.spacing.md;
  }

  Widget _buildLeading(BuildContext context) {
    // Em mobile, mostrar back button automaticamente
    // se não houver leading customizado
    if (isMobile &&
        leading == null &&
        showBackButton &&
        Navigator.canPop(context)) {
      return SizedBox(
        width: 48,
        height: 48,
        child: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: ds.colors.onSurface,
            size: 24,
          ),
          onPressed: () => Navigator.maybePop(context),
          tooltip: 'Voltar',
        ),
      );
    }

    if (leading != null) {
      return leadingWidth != null
          ? SizedBox(width: leadingWidth, child: leading)
          : leading!;
    }

    return const SizedBox.shrink();
  }

  Widget _buildTitleSection() {
    // Se tem breadcrumbs, mostrar eles ao invés do título simples
    if (breadcrumbs != null && breadcrumbs!.isNotEmpty) {
      return _BreadcrumbsSection(
        breadcrumbs: breadcrumbs!,
        ds: ds,
        isMobile: isMobile,
      );
    }

    // Caso contrário, mostrar título + subtitle
    if (title == null) {
      return const SizedBox.shrink();
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: centerTitle ?? false
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        DefaultTextStyle(
          style: isMobile
              ? ds.typography.titleMedium.copyWith(
                  fontWeight: FontWeight.w600,
                  color: ds.colors.onSurface,
                )
              : ds.typography.titleLarge.copyWith(
                  fontWeight: FontWeight.w600,
                  color: ds.colors.onSurface,
                ),
          child: title!,
        ),
        if (subtitle != null) ...[
          SizedBox(height: ds.spacing.xxs),
          Text(
            subtitle!,
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ],
    );
  }

  Widget _buildActions(TrTheme ds) {
    return Padding(
      padding: actionsPadding ?? EdgeInsets.only(left: ds.spacing.xs),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: actions!.map((action) {
          if (action is IconButton || action is InkWell) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: ds.spacing.xxs),
              child: action,
            );
          }
          return Padding(
            padding: EdgeInsets.only(left: ds.spacing.sm),
            child: action,
          );
        }).toList(),
      ),
    );
  }
}

class _BreadcrumbsSection extends StatelessWidget {
  const _BreadcrumbsSection({
    required this.breadcrumbs,
    required this.ds,
    required this.isMobile,
  });

  final List<TrAppBarBreadcrumb> breadcrumbs;
  final TrTheme ds;
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!isMobile) ...[
          // Breadcrumbs row
          Wrap(
            spacing: ds.spacing.xxs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              for (int i = 0; i < breadcrumbs.length; i++) ...[
                if (i > 0)
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: ds.spacing.xxs),
                    child: Icon(
                      Icons.chevron_right,
                      size: 16,
                      color: ds.colors.onSurfaceVariant.withValues(alpha: 0.6),
                    ),
                  ),
                if (breadcrumbs[i].onTap != null && i < breadcrumbs.length - 1)
                  InkWell(
                    onTap: breadcrumbs[i].onTap,
                    borderRadius: ds.borderRadius.xs,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: ds.spacing.xxs,
                        vertical: ds.spacing.xxs,
                      ),
                      child: Text(
                        breadcrumbs[i].label,
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.primary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  )
                else
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: ds.spacing.xxs,
                      vertical: ds.spacing.xxs,
                    ),
                    child: Text(
                      breadcrumbs[i].label,
                      style: ds.typography.bodySmall.copyWith(
                        color: ds.colors.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ],
          ),
          SizedBox(height: ds.spacing.xxs),
        ],
        // Título atual (último breadcrumb ou título separado)
        if (breadcrumbs.isNotEmpty)
          Text(
            breadcrumbs.last.label,
            style: isMobile
                ? ds.typography.titleMedium.copyWith(
                    fontWeight: FontWeight.w600,
                    color: ds.colors.onSurface,
                  )
                : ds.typography.titleLarge.copyWith(
                    fontWeight: FontWeight.w600,
                    color: ds.colors.onSurface,
                  ),
            overflow: TextOverflow.ellipsis,
          ),
      ],
    );
  }
}

/// Breadcrumb item para navegação hierárquica na AppBar.
class TrAppBarBreadcrumb {
  const TrAppBarBreadcrumb({
    required this.label,
    this.onTap,
  });

  /// Texto do breadcrumb.
  final String label;

  /// Callback opcional ao tocar no breadcrumb.
  final VoidCallback? onTap;
}

class _DSAppBarSliver extends StatelessWidget {
  const _DSAppBarSliver({
    super.key,
    this.title,
    this.centerTitle,
    this.actions,
    this.leading,
    this.leadingWidth,
    this.pinned = true,
    this.floating = false,
  });

  final Widget? title;
  final bool? centerTitle;
  final List<Widget>? actions;
  final Widget? leading;
  final double? leadingWidth;
  final bool pinned;
  final bool floating;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return SliverAppBar(
      elevation: 0,
      centerTitle: centerTitle,
      backgroundColor: ds.colors.backgroundColor.withValues(alpha: 0.8),
      foregroundColor: ds.colors.foregroundColor,
      iconTheme: IconThemeData(color: ds.colors.foregroundColor),
      actionsIconTheme: IconThemeData(color: ds.colors.foregroundColor),
      leading: leading,
      leadingWidth: leadingWidth,
      actions: actions,
      pinned: pinned,
      floating: floating,
      surfaceTintColor: Colors.transparent,
      flexibleSpace: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(color: Colors.transparent),
        ),
      ),
      title: title,
    );
  }
}

import 'dart:ui';

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show Colors;
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Estilização visual para [TrSidebar].
@immutable
final class TrSidebarStyle {
  /// Cria um [TrSidebarStyle].
  const TrSidebarStyle({
    required this.backgroundColor,
    required this.borderColor,
    required this.itemSelectedBackgroundColor,
    required this.itemTextStyle,
    required this.itemSelectedTextStyle,
    required this.groupLabelStyle,
    required this.iconColor,
    required this.selectedIconColor,
    required this.expandedWidth,
    required this.collapsedWidth,
    required this.padding,
    required this.itemPadding,
    required this.borderRadius,
    required this.utilityBackgroundColor,
    required this.utilitySelectedBackgroundColor,
    required this.utilityTextStyle,
    required this.utilitySelectedTextStyle,
    required this.utilityIconColor,
    required this.utilitySelectedIconColor,
    required this.assistantBackgroundColor,
    required this.assistantSelectedBackgroundColor,
    required this.assistantTextStyle,
    required this.assistantSelectedTextStyle,
    required this.assistantIconColor,
    required this.assistantSelectedIconColor,
    required this.profileBackgroundColor,
    required this.profileTextStyle,
    required this.profileSubtitleStyle,
    required this.profileBadgeStyle,
    required this.profileBadgeBackgroundColor,
    required this.profileAvatarBackgroundColor,
    required this.profileAvatarTextStyle,
    required this.profilePopupBackgroundColor,
    required this.profilePopupBorderColor,
    required this.profilePopupTextStyle,
    required this.profilePopupIconColor,
    required this.profilePopupPadding,
    required this.profilePopupBorderRadius,
    required this.profilePopupShadowColor,
    required this.paletteBackgroundColor,
    required this.paletteShadows,
    required this.paletteBorderRadius,
    required this.paletteWidth,
    required this.searchButtonBackgroundColor,
    required this.badgeBackgroundColor,
    required this.badgeTextStyle,
    required this.mobileBarHeight,
    required this.mobileBarBackgroundColor,
    required this.mobileBarBorderRadius,
    required this.mobileBarPadding,
    required this.mobileBarMargin,
    required this.mobileBarShadows,
    required this.drawerBackgroundColor,
    required this.drawerBorderRadius,
    required this.drawerAccountBackgroundColor,
    required this.drawerEdgeGestureWidth,
    this.itemSelectedBorderColor = const Color(0x7300C4CC),
    this.itemHoverBackgroundColor = const Color(0x0A000000),
    this.assistantBorderColor = const Color(0x7300C4CC),
    this.subPanelWidth = 220,
    this.subPanelBackgroundColor = const Color(0xFFFFFFFF),
    this.subPanelTitleStyle = const TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w700,
    ),
  });

  /// Deriva a estilização padrão a partir de [theme].
  factory TrSidebarStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    return TrSidebarStyle(
      backgroundColor: colors.surface,
      borderColor: colors.outlineVariant,
      itemSelectedBackgroundColor: colors.primary.withValues(alpha: 0.12),
      itemTextStyle: theme.typography.bodyMedium.copyWith(
        color: colors.onSurface,
      ),
      itemSelectedTextStyle: theme.typography.bodyMedium.copyWith(
        color: colors.primary,
        fontWeight: FontWeight.w600,
      ),
      groupLabelStyle: theme.typography.labelSmall.copyWith(
        color: colors.onSurfaceVariant,
        fontWeight: FontWeight.w600,
      ),
      iconColor: colors.onSurfaceVariant,
      selectedIconColor: colors.primary,
      expandedWidth: 260,
      collapsedWidth: 56,
      padding: EdgeInsets.all(theme.spacing.sm),
      itemPadding: EdgeInsets.symmetric(
        horizontal: theme.spacing.sm,
        vertical: theme.spacing.xs,
      ),
      borderRadius: theme.borderRadius.sm,
      // Utilitários
      utilityBackgroundColor: Colors.transparent,
      utilitySelectedBackgroundColor: colors.primary.withValues(alpha: 0.12),
      utilityTextStyle: theme.typography.bodySmall.copyWith(
        color: colors.onSurface,
      ),
      utilitySelectedTextStyle: theme.typography.bodySmall.copyWith(
        color: colors.primary,
        fontWeight: FontWeight.w600,
      ),
      utilityIconColor: colors.onSurfaceVariant,
      utilitySelectedIconColor: colors.primary,
      // Assistente
      assistantBackgroundColor: colors.primary.withValues(alpha: 0.12),
      assistantSelectedBackgroundColor: colors.primary.withValues(alpha: 0.22),
      assistantTextStyle: theme.typography.bodyMedium.copyWith(
        color: colors.primary,
        fontWeight: FontWeight.w600,
      ),
      assistantSelectedTextStyle: theme.typography.bodyMedium.copyWith(
        color: colors.primary,
        fontWeight: FontWeight.w700,
      ),
      assistantIconColor: colors.primary,
      assistantSelectedIconColor: colors.primary,
      // Perfil
      profileBackgroundColor: Colors.transparent,
      profileTextStyle: theme.typography.bodyMedium.copyWith(
        color: colors.onSurface,
        fontWeight: FontWeight.w600,
      ),
      profileSubtitleStyle: theme.typography.bodySmall.copyWith(
        color: colors.onSurfaceVariant,
      ),
      profileBadgeStyle: theme.typography.labelSmall.copyWith(
        color: colors.onPrimary,
        fontWeight: FontWeight.w700,
      ),
      profileBadgeBackgroundColor: colors.primary,
      profileAvatarBackgroundColor: colors.primary.withValues(alpha: 0.12),
      profileAvatarTextStyle: theme.typography.bodyMedium.copyWith(
        color: colors.primary,
        fontWeight: FontWeight.w600,
      ),
      profilePopupBackgroundColor: colors.surface,
      profilePopupBorderColor: colors.outlineVariant,
      profilePopupTextStyle: theme.typography.bodyMedium.copyWith(
        color: colors.onSurface,
      ),
      profilePopupIconColor: colors.onSurfaceVariant,
      profilePopupPadding: EdgeInsets.symmetric(
        horizontal: theme.spacing.sm,
        vertical: theme.spacing.xs,
      ),
      profilePopupBorderRadius: theme.borderRadius.md,
      profilePopupShadowColor: Colors.black.withValues(alpha: 0.1),
      // Paleta de busca
      paletteBackgroundColor: colors.surface,
      paletteShadows: <BoxShadow>[theme.shadows.lg],
      paletteBorderRadius: theme.borderRadius.md,
      paletteWidth: 360,
      // Busca
      searchButtonBackgroundColor: colors.surfaceContainerHighest,
      // Badges
      badgeBackgroundColor: colors.error,
      badgeTextStyle: theme.typography.labelSmall.copyWith(
        color: colors.onError,
        fontWeight: FontWeight.w700,
      ),
      // Barra inferior mobile
      mobileBarHeight: 64,
      mobileBarBackgroundColor: colors.surface,
      mobileBarBorderRadius: theme.borderRadius.lg,
      mobileBarPadding: EdgeInsets.symmetric(
        horizontal: theme.spacing.sm,
        vertical: theme.spacing.xs,
      ),
      mobileBarMargin: EdgeInsets.all(theme.spacing.sm),
      mobileBarShadows: <BoxShadow>[theme.shadows.md],
      // Gaveta mobile (tela cheia)
      drawerBackgroundColor: colors.surface,
      drawerBorderRadius: BorderRadius.zero,
      drawerAccountBackgroundColor: colors.surfaceContainerHighest,
      drawerEdgeGestureWidth: 24,
      itemSelectedBorderColor: colors.primary.withValues(alpha: 0.45),
      itemHoverBackgroundColor: colors.onSurface.withValues(alpha: 0.04),
      assistantBorderColor: colors.primary.withValues(alpha: 0.45),
      subPanelWidth: 220,
      subPanelBackgroundColor: colors.surface,
      subPanelTitleStyle: theme.typography.titleMedium.copyWith(
        color: colors.onSurface,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  final Color backgroundColor;
  final Color borderColor;
  final Color itemSelectedBackgroundColor;
  final TextStyle itemTextStyle;
  final TextStyle itemSelectedTextStyle;
  final TextStyle groupLabelStyle;
  final Color iconColor;
  final Color selectedIconColor;
  final double expandedWidth;
  final double collapsedWidth;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry itemPadding;
  final BorderRadiusGeometry borderRadius;

  // --- Tokens desktop novos (T3) ---

  /// Cor de fundo de um utilitário inativo.
  final Color utilityBackgroundColor;

  /// Cor de fundo de um utilitário ativo.
  final Color utilitySelectedBackgroundColor;

  /// Estilo de texto de um utilitário inativo.
  final TextStyle utilityTextStyle;

  /// Estilo de texto de um utilitário ativo.
  final TextStyle utilitySelectedTextStyle;

  /// Cor do ícone de um utilitário inativo.
  final Color utilityIconColor;

  /// Cor do ícone de um utilitário ativo.
  final Color utilitySelectedIconColor;

  /// Cor de fundo do botão do assistente inativo.
  final Color assistantBackgroundColor;

  /// Cor de fundo do botão do assistente aberto.
  final Color assistantSelectedBackgroundColor;

  /// Estilo de texto do botão do assistente inativo.
  final TextStyle assistantTextStyle;

  /// Estilo de texto do botão do assistente aberto.
  final TextStyle assistantSelectedTextStyle;

  /// Cor do ícone do assistente inativo.
  final Color assistantIconColor;

  /// Cor do ícone do assistente aberto.
  final Color assistantSelectedIconColor;

  /// Cor de fundo da linha do perfil.
  final Color profileBackgroundColor;

  /// Estilo de texto do nome do perfil.
  final TextStyle profileTextStyle;

  /// Estilo do subtítulo do perfil.
  final TextStyle profileSubtitleStyle;

  /// Estilo do selo de texto do perfil.
  final TextStyle profileBadgeStyle;

  /// Cor de fundo do selo de texto do perfil.
  final Color profileBadgeBackgroundColor;

  /// Cor de fundo do avatar (iniciais).
  final Color profileAvatarBackgroundColor;

  /// Estilo de texto das iniciais do avatar.
  final TextStyle profileAvatarTextStyle;

  /// Cor de fundo do popup do perfil.
  final Color profilePopupBackgroundColor;

  /// Cor da borda do popup do perfil.
  final Color profilePopupBorderColor;

  /// Estilo de texto dos itens do popup do perfil.
  final TextStyle profilePopupTextStyle;

  /// Cor do ícone dos itens do popup do perfil.
  final Color profilePopupIconColor;

  /// Padding dos itens do popup do perfil.
  final EdgeInsetsGeometry profilePopupPadding;

  /// Raio da borda do popup do perfil.
  final BorderRadiusGeometry profilePopupBorderRadius;

  /// Cor da sombra do popup do perfil.
  final Color profilePopupShadowColor;

  /// Cor de fundo da superfície da paleta de busca.
  final Color paletteBackgroundColor;

  /// Sombras de elevação da paleta de busca.
  final List<BoxShadow> paletteShadows;

  /// Raio da borda da paleta de busca.
  final BorderRadiusGeometry paletteBorderRadius;

  /// Largura da superfície da paleta de busca.
  final double paletteWidth;

  /// Cor de fundo do botão-lupa de busca (recolhido).
  final Color searchButtonBackgroundColor;

  /// Cor de fundo do badge contador.
  final Color badgeBackgroundColor;

  /// Estilo de texto do badge contador.
  final TextStyle badgeTextStyle;

  // --- Tokens mobile (T5) ---

  /// Altura da barra inferior mobile flutuante.
  final double mobileBarHeight;

  /// Cor de fundo da barra inferior mobile.
  final Color mobileBarBackgroundColor;

  /// Raio da borda da barra inferior mobile.
  final BorderRadiusGeometry mobileBarBorderRadius;

  /// Padding interno da barra inferior mobile.
  final EdgeInsetsGeometry mobileBarPadding;

  /// Margem externa da barra inferior mobile flutuante (afasta das bordas
  /// da tela e é usada como padding seguro do portal).
  final EdgeInsetsGeometry mobileBarMargin;

  /// Sombras de elevação da barra inferior mobile.
  final List<BoxShadow> mobileBarShadows;

  // --- Tokens gaveta mobile (T6) ---

  /// Cor de fundo da gaveta mobile de tela cheia.
  final Color drawerBackgroundColor;

  /// Raio da borda da gaveta mobile.
  final BorderRadiusGeometry drawerBorderRadius;

  /// Cor de fundo da linha da conta ao fim da gaveta mobile.
  final Color drawerAccountBackgroundColor;

  /// Largura (px lógicos) da faixa do gesto de borda que abre a gaveta.
  final double drawerEdgeGestureWidth;

  /// Cor da borda do item selecionado (pill ativo).
  final Color itemSelectedBorderColor;

  /// Cor de fundo ao passar o cursor sobre um item inativo (web/desktop).
  final Color itemHoverBackgroundColor;

  /// Cor da borda do botão do assistente.
  final Color assistantBorderColor;

  /// Largura do painel secundário de subníveis (desktop/web).
  final double subPanelWidth;

  /// Cor de fundo do painel secundário de subníveis.
  final Color subPanelBackgroundColor;

  /// Estilo do título do painel secundário de subníveis.
  final TextStyle subPanelTitleStyle;

  /// Retorna uma cópia com propriedades seletivamente substituídas.
  TrSidebarStyle copyWith({
    Color? backgroundColor,
    Color? borderColor,
    Color? itemSelectedBackgroundColor,
    TextStyle? itemTextStyle,
    TextStyle? itemSelectedTextStyle,
    TextStyle? groupLabelStyle,
    Color? iconColor,
    Color? selectedIconColor,
    double? expandedWidth,
    double? collapsedWidth,
    EdgeInsetsGeometry? padding,
    EdgeInsetsGeometry? itemPadding,
    BorderRadiusGeometry? borderRadius,
    Color? utilityBackgroundColor,
    Color? utilitySelectedBackgroundColor,
    TextStyle? utilityTextStyle,
    TextStyle? utilitySelectedTextStyle,
    Color? utilityIconColor,
    Color? utilitySelectedIconColor,
    Color? assistantBackgroundColor,
    Color? assistantSelectedBackgroundColor,
    TextStyle? assistantTextStyle,
    TextStyle? assistantSelectedTextStyle,
    Color? assistantIconColor,
    Color? assistantSelectedIconColor,
    Color? profileBackgroundColor,
    TextStyle? profileTextStyle,
    TextStyle? profileSubtitleStyle,
    TextStyle? profileBadgeStyle,
    Color? profileBadgeBackgroundColor,
    Color? profileAvatarBackgroundColor,
    TextStyle? profileAvatarTextStyle,
    Color? profilePopupBackgroundColor,
    Color? profilePopupBorderColor,
    TextStyle? profilePopupTextStyle,
    Color? profilePopupIconColor,
    EdgeInsetsGeometry? profilePopupPadding,
    BorderRadiusGeometry? profilePopupBorderRadius,
    Color? profilePopupShadowColor,
    Color? paletteBackgroundColor,
    List<BoxShadow>? paletteShadows,
    BorderRadiusGeometry? paletteBorderRadius,
    double? paletteWidth,
    Color? searchButtonBackgroundColor,
    Color? badgeBackgroundColor,
    TextStyle? badgeTextStyle,
    double? mobileBarHeight,
    Color? mobileBarBackgroundColor,
    BorderRadiusGeometry? mobileBarBorderRadius,
    EdgeInsetsGeometry? mobileBarPadding,
    EdgeInsetsGeometry? mobileBarMargin,
    List<BoxShadow>? mobileBarShadows,
    Color? drawerBackgroundColor,
    BorderRadiusGeometry? drawerBorderRadius,
    Color? drawerAccountBackgroundColor,
    double? drawerEdgeGestureWidth,
    Color? itemSelectedBorderColor,
    Color? itemHoverBackgroundColor,
    Color? assistantBorderColor,
    double? subPanelWidth,
    Color? subPanelBackgroundColor,
    TextStyle? subPanelTitleStyle,
  }) {
    return TrSidebarStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      borderColor: borderColor ?? this.borderColor,
      itemSelectedBackgroundColor:
          itemSelectedBackgroundColor ?? this.itemSelectedBackgroundColor,
      itemTextStyle: itemTextStyle ?? this.itemTextStyle,
      itemSelectedTextStyle:
          itemSelectedTextStyle ?? this.itemSelectedTextStyle,
      groupLabelStyle: groupLabelStyle ?? this.groupLabelStyle,
      iconColor: iconColor ?? this.iconColor,
      selectedIconColor: selectedIconColor ?? this.selectedIconColor,
      expandedWidth: expandedWidth ?? this.expandedWidth,
      collapsedWidth: collapsedWidth ?? this.collapsedWidth,
      padding: padding ?? this.padding,
      itemPadding: itemPadding ?? this.itemPadding,
      borderRadius: borderRadius ?? this.borderRadius,
      utilityBackgroundColor:
          utilityBackgroundColor ?? this.utilityBackgroundColor,
      utilitySelectedBackgroundColor:
          utilitySelectedBackgroundColor ?? this.utilitySelectedBackgroundColor,
      utilityTextStyle: utilityTextStyle ?? this.utilityTextStyle,
      utilitySelectedTextStyle:
          utilitySelectedTextStyle ?? this.utilitySelectedTextStyle,
      utilityIconColor: utilityIconColor ?? this.utilityIconColor,
      utilitySelectedIconColor:
          utilitySelectedIconColor ?? this.utilitySelectedIconColor,
      assistantBackgroundColor:
          assistantBackgroundColor ?? this.assistantBackgroundColor,
      assistantSelectedBackgroundColor:
          assistantSelectedBackgroundColor ??
          this.assistantSelectedBackgroundColor,
      assistantTextStyle: assistantTextStyle ?? this.assistantTextStyle,
      assistantSelectedTextStyle:
          assistantSelectedTextStyle ?? this.assistantSelectedTextStyle,
      assistantIconColor: assistantIconColor ?? this.assistantIconColor,
      assistantSelectedIconColor:
          assistantSelectedIconColor ?? this.assistantSelectedIconColor,
      profileBackgroundColor:
          profileBackgroundColor ?? this.profileBackgroundColor,
      profileTextStyle: profileTextStyle ?? this.profileTextStyle,
      profileSubtitleStyle: profileSubtitleStyle ?? this.profileSubtitleStyle,
      profileBadgeStyle: profileBadgeStyle ?? this.profileBadgeStyle,
      profileBadgeBackgroundColor:
          profileBadgeBackgroundColor ?? this.profileBadgeBackgroundColor,
      profileAvatarBackgroundColor:
          profileAvatarBackgroundColor ?? this.profileAvatarBackgroundColor,
      profileAvatarTextStyle:
          profileAvatarTextStyle ?? this.profileAvatarTextStyle,
      profilePopupBackgroundColor:
          profilePopupBackgroundColor ?? this.profilePopupBackgroundColor,
      profilePopupBorderColor:
          profilePopupBorderColor ?? this.profilePopupBorderColor,
      profilePopupTextStyle:
          profilePopupTextStyle ?? this.profilePopupTextStyle,
      profilePopupIconColor:
          profilePopupIconColor ?? this.profilePopupIconColor,
      profilePopupPadding: profilePopupPadding ?? this.profilePopupPadding,
      profilePopupBorderRadius:
          profilePopupBorderRadius ?? this.profilePopupBorderRadius,
      profilePopupShadowColor:
          profilePopupShadowColor ?? this.profilePopupShadowColor,
      paletteBackgroundColor:
          paletteBackgroundColor ?? this.paletteBackgroundColor,
      paletteShadows: paletteShadows ?? this.paletteShadows,
      paletteBorderRadius: paletteBorderRadius ?? this.paletteBorderRadius,
      paletteWidth: paletteWidth ?? this.paletteWidth,
      searchButtonBackgroundColor:
          searchButtonBackgroundColor ?? this.searchButtonBackgroundColor,
      badgeBackgroundColor: badgeBackgroundColor ?? this.badgeBackgroundColor,
      badgeTextStyle: badgeTextStyle ?? this.badgeTextStyle,
      mobileBarHeight: mobileBarHeight ?? this.mobileBarHeight,
      mobileBarBackgroundColor:
          mobileBarBackgroundColor ?? this.mobileBarBackgroundColor,
      mobileBarBorderRadius:
          mobileBarBorderRadius ?? this.mobileBarBorderRadius,
      mobileBarPadding: mobileBarPadding ?? this.mobileBarPadding,
      mobileBarMargin: mobileBarMargin ?? this.mobileBarMargin,
      mobileBarShadows: mobileBarShadows ?? this.mobileBarShadows,
      drawerBackgroundColor:
          drawerBackgroundColor ?? this.drawerBackgroundColor,
      drawerBorderRadius: drawerBorderRadius ?? this.drawerBorderRadius,
      drawerAccountBackgroundColor:
          drawerAccountBackgroundColor ?? this.drawerAccountBackgroundColor,
      drawerEdgeGestureWidth:
          drawerEdgeGestureWidth ?? this.drawerEdgeGestureWidth,
      itemSelectedBorderColor:
          itemSelectedBorderColor ?? this.itemSelectedBorderColor,
      itemHoverBackgroundColor:
          itemHoverBackgroundColor ?? this.itemHoverBackgroundColor,
      assistantBorderColor: assistantBorderColor ?? this.assistantBorderColor,
      subPanelWidth: subPanelWidth ?? this.subPanelWidth,
      subPanelBackgroundColor:
          subPanelBackgroundColor ?? this.subPanelBackgroundColor,
      subPanelTitleStyle: subPanelTitleStyle ?? this.subPanelTitleStyle,
    );
  }

  /// Interpola linearmente entre dois [TrSidebarStyle]s.
  static TrSidebarStyle lerp(TrSidebarStyle a, TrSidebarStyle b, double t) {
    return TrSidebarStyle(
      backgroundColor:
          Color.lerp(a.backgroundColor, b.backgroundColor, t) ??
          a.backgroundColor,
      borderColor: Color.lerp(a.borderColor, b.borderColor, t) ?? a.borderColor,
      itemSelectedBackgroundColor:
          Color.lerp(
            a.itemSelectedBackgroundColor,
            b.itemSelectedBackgroundColor,
            t,
          ) ??
          a.itemSelectedBackgroundColor,
      itemTextStyle:
          TextStyle.lerp(a.itemTextStyle, b.itemTextStyle, t) ??
          a.itemTextStyle,
      itemSelectedTextStyle:
          TextStyle.lerp(a.itemSelectedTextStyle, b.itemSelectedTextStyle, t) ??
          a.itemSelectedTextStyle,
      groupLabelStyle:
          TextStyle.lerp(a.groupLabelStyle, b.groupLabelStyle, t) ??
          a.groupLabelStyle,
      iconColor: Color.lerp(a.iconColor, b.iconColor, t) ?? a.iconColor,
      selectedIconColor:
          Color.lerp(a.selectedIconColor, b.selectedIconColor, t) ??
          a.selectedIconColor,
      expandedWidth:
          lerpDouble(a.expandedWidth, b.expandedWidth, t) ?? a.expandedWidth,
      collapsedWidth:
          lerpDouble(a.collapsedWidth, b.collapsedWidth, t) ?? a.collapsedWidth,
      padding: EdgeInsetsGeometry.lerp(a.padding, b.padding, t) ?? a.padding,
      itemPadding:
          EdgeInsetsGeometry.lerp(a.itemPadding, b.itemPadding, t) ??
          a.itemPadding,
      borderRadius:
          BorderRadiusGeometry.lerp(a.borderRadius, b.borderRadius, t) ??
          a.borderRadius,
      utilityBackgroundColor:
          Color.lerp(a.utilityBackgroundColor, b.utilityBackgroundColor, t) ??
          a.utilityBackgroundColor,
      utilitySelectedBackgroundColor:
          Color.lerp(
            a.utilitySelectedBackgroundColor,
            b.utilitySelectedBackgroundColor,
            t,
          ) ??
          a.utilitySelectedBackgroundColor,
      utilityTextStyle:
          TextStyle.lerp(a.utilityTextStyle, b.utilityTextStyle, t) ??
          a.utilityTextStyle,
      utilitySelectedTextStyle:
          TextStyle.lerp(
            a.utilitySelectedTextStyle,
            b.utilitySelectedTextStyle,
            t,
          ) ??
          a.utilitySelectedTextStyle,
      utilityIconColor:
          Color.lerp(a.utilityIconColor, b.utilityIconColor, t) ??
          a.utilityIconColor,
      utilitySelectedIconColor:
          Color.lerp(
            a.utilitySelectedIconColor,
            b.utilitySelectedIconColor,
            t,
          ) ??
          a.utilitySelectedIconColor,
      assistantBackgroundColor:
          Color.lerp(
            a.assistantBackgroundColor,
            b.assistantBackgroundColor,
            t,
          ) ??
          a.assistantBackgroundColor,
      assistantSelectedBackgroundColor:
          Color.lerp(
            a.assistantSelectedBackgroundColor,
            b.assistantSelectedBackgroundColor,
            t,
          ) ??
          a.assistantSelectedBackgroundColor,
      assistantTextStyle:
          TextStyle.lerp(a.assistantTextStyle, b.assistantTextStyle, t) ??
          a.assistantTextStyle,
      assistantSelectedTextStyle:
          TextStyle.lerp(
            a.assistantSelectedTextStyle,
            b.assistantSelectedTextStyle,
            t,
          ) ??
          a.assistantSelectedTextStyle,
      assistantIconColor:
          Color.lerp(a.assistantIconColor, b.assistantIconColor, t) ??
          a.assistantIconColor,
      assistantSelectedIconColor:
          Color.lerp(
            a.assistantSelectedIconColor,
            b.assistantSelectedIconColor,
            t,
          ) ??
          a.assistantSelectedIconColor,
      profileBackgroundColor:
          Color.lerp(a.profileBackgroundColor, b.profileBackgroundColor, t) ??
          a.profileBackgroundColor,
      profileTextStyle:
          TextStyle.lerp(a.profileTextStyle, b.profileTextStyle, t) ??
          a.profileTextStyle,
      profileSubtitleStyle:
          TextStyle.lerp(a.profileSubtitleStyle, b.profileSubtitleStyle, t) ??
          a.profileSubtitleStyle,
      profileBadgeStyle:
          TextStyle.lerp(a.profileBadgeStyle, b.profileBadgeStyle, t) ??
          a.profileBadgeStyle,
      profileBadgeBackgroundColor:
          Color.lerp(
            a.profileBadgeBackgroundColor,
            b.profileBadgeBackgroundColor,
            t,
          ) ??
          a.profileBadgeBackgroundColor,
      profileAvatarBackgroundColor:
          Color.lerp(
            a.profileAvatarBackgroundColor,
            b.profileAvatarBackgroundColor,
            t,
          ) ??
          a.profileAvatarBackgroundColor,
      profileAvatarTextStyle:
          TextStyle.lerp(
            a.profileAvatarTextStyle,
            b.profileAvatarTextStyle,
            t,
          ) ??
          a.profileAvatarTextStyle,
      profilePopupBackgroundColor:
          Color.lerp(
            a.profilePopupBackgroundColor,
            b.profilePopupBackgroundColor,
            t,
          ) ??
          a.profilePopupBackgroundColor,
      profilePopupBorderColor:
          Color.lerp(a.profilePopupBorderColor, b.profilePopupBorderColor, t) ??
          a.profilePopupBorderColor,
      profilePopupTextStyle:
          TextStyle.lerp(a.profilePopupTextStyle, b.profilePopupTextStyle, t) ??
          a.profilePopupTextStyle,
      profilePopupIconColor:
          Color.lerp(a.profilePopupIconColor, b.profilePopupIconColor, t) ??
          a.profilePopupIconColor,
      profilePopupPadding:
          EdgeInsetsGeometry.lerp(
            a.profilePopupPadding,
            b.profilePopupPadding,
            t,
          ) ??
          a.profilePopupPadding,
      profilePopupBorderRadius:
          BorderRadiusGeometry.lerp(
            a.profilePopupBorderRadius,
            b.profilePopupBorderRadius,
            t,
          ) ??
          a.profilePopupBorderRadius,
      profilePopupShadowColor:
          Color.lerp(a.profilePopupShadowColor, b.profilePopupShadowColor, t) ??
          a.profilePopupShadowColor,
      paletteBackgroundColor:
          Color.lerp(a.paletteBackgroundColor, b.paletteBackgroundColor, t) ??
          a.paletteBackgroundColor,
      paletteShadows:
          BoxShadow.lerpList(a.paletteShadows, b.paletteShadows, t) ??
          a.paletteShadows,
      paletteBorderRadius:
          BorderRadiusGeometry.lerp(
            a.paletteBorderRadius,
            b.paletteBorderRadius,
            t,
          ) ??
          a.paletteBorderRadius,
      paletteWidth:
          lerpDouble(a.paletteWidth, b.paletteWidth, t) ?? a.paletteWidth,
      searchButtonBackgroundColor:
          Color.lerp(
            a.searchButtonBackgroundColor,
            b.searchButtonBackgroundColor,
            t,
          ) ??
          a.searchButtonBackgroundColor,
      badgeBackgroundColor:
          Color.lerp(a.badgeBackgroundColor, b.badgeBackgroundColor, t) ??
          a.badgeBackgroundColor,
      badgeTextStyle:
          TextStyle.lerp(a.badgeTextStyle, b.badgeTextStyle, t) ??
          a.badgeTextStyle,
      mobileBarHeight:
          lerpDouble(a.mobileBarHeight, b.mobileBarHeight, t) ??
          a.mobileBarHeight,
      mobileBarBackgroundColor:
          Color.lerp(
            a.mobileBarBackgroundColor,
            b.mobileBarBackgroundColor,
            t,
          ) ??
          a.mobileBarBackgroundColor,
      mobileBarBorderRadius:
          BorderRadiusGeometry.lerp(
            a.mobileBarBorderRadius,
            b.mobileBarBorderRadius,
            t,
          ) ??
          a.mobileBarBorderRadius,
      mobileBarPadding:
          EdgeInsetsGeometry.lerp(a.mobileBarPadding, b.mobileBarPadding, t) ??
          a.mobileBarPadding,
      mobileBarMargin:
          EdgeInsetsGeometry.lerp(a.mobileBarMargin, b.mobileBarMargin, t) ??
          a.mobileBarMargin,
      mobileBarShadows:
          BoxShadow.lerpList(a.mobileBarShadows, b.mobileBarShadows, t) ??
          a.mobileBarShadows,
      drawerBackgroundColor:
          Color.lerp(a.drawerBackgroundColor, b.drawerBackgroundColor, t) ??
          a.drawerBackgroundColor,
      drawerBorderRadius:
          BorderRadiusGeometry.lerp(
            a.drawerBorderRadius,
            b.drawerBorderRadius,
            t,
          ) ??
          a.drawerBorderRadius,
      drawerAccountBackgroundColor:
          Color.lerp(
            a.drawerAccountBackgroundColor,
            b.drawerAccountBackgroundColor,
            t,
          ) ??
          a.drawerAccountBackgroundColor,
      drawerEdgeGestureWidth:
          lerpDouble(a.drawerEdgeGestureWidth, b.drawerEdgeGestureWidth, t) ??
          a.drawerEdgeGestureWidth,
      itemSelectedBorderColor:
          Color.lerp(a.itemSelectedBorderColor, b.itemSelectedBorderColor, t) ??
          a.itemSelectedBorderColor,
      itemHoverBackgroundColor:
          Color.lerp(
            a.itemHoverBackgroundColor,
            b.itemHoverBackgroundColor,
            t,
          ) ??
          a.itemHoverBackgroundColor,
      assistantBorderColor:
          Color.lerp(a.assistantBorderColor, b.assistantBorderColor, t) ??
          a.assistantBorderColor,
      subPanelWidth:
          lerpDouble(a.subPanelWidth, b.subPanelWidth, t) ?? a.subPanelWidth,
      subPanelBackgroundColor:
          Color.lerp(a.subPanelBackgroundColor, b.subPanelBackgroundColor, t) ??
          a.subPanelBackgroundColor,
      subPanelTitleStyle:
          TextStyle.lerp(a.subPanelTitleStyle, b.subPanelTitleStyle, t) ??
          a.subPanelTitleStyle,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TrSidebarStyle &&
        other.backgroundColor == backgroundColor &&
        other.borderColor == borderColor &&
        other.itemSelectedBackgroundColor == itemSelectedBackgroundColor &&
        other.itemTextStyle == itemTextStyle &&
        other.itemSelectedTextStyle == itemSelectedTextStyle &&
        other.groupLabelStyle == groupLabelStyle &&
        other.iconColor == iconColor &&
        other.selectedIconColor == selectedIconColor &&
        other.expandedWidth == expandedWidth &&
        other.collapsedWidth == collapsedWidth &&
        other.padding == padding &&
        other.itemPadding == itemPadding &&
        other.borderRadius == borderRadius &&
        other.utilityBackgroundColor == utilityBackgroundColor &&
        other.utilitySelectedBackgroundColor ==
            utilitySelectedBackgroundColor &&
        other.utilityTextStyle == utilityTextStyle &&
        other.utilitySelectedTextStyle == utilitySelectedTextStyle &&
        other.utilityIconColor == utilityIconColor &&
        other.utilitySelectedIconColor == utilitySelectedIconColor &&
        other.assistantBackgroundColor == assistantBackgroundColor &&
        other.assistantSelectedBackgroundColor ==
            assistantSelectedBackgroundColor &&
        other.assistantTextStyle == assistantTextStyle &&
        other.assistantSelectedTextStyle == assistantSelectedTextStyle &&
        other.assistantIconColor == assistantIconColor &&
        other.assistantSelectedIconColor == assistantSelectedIconColor &&
        other.profileBackgroundColor == profileBackgroundColor &&
        other.profileTextStyle == profileTextStyle &&
        other.profileSubtitleStyle == profileSubtitleStyle &&
        other.profileBadgeStyle == profileBadgeStyle &&
        other.profileBadgeBackgroundColor == profileBadgeBackgroundColor &&
        other.profileAvatarBackgroundColor == profileAvatarBackgroundColor &&
        other.profileAvatarTextStyle == profileAvatarTextStyle &&
        other.profilePopupBackgroundColor == profilePopupBackgroundColor &&
        other.profilePopupBorderColor == profilePopupBorderColor &&
        other.profilePopupTextStyle == profilePopupTextStyle &&
        other.profilePopupIconColor == profilePopupIconColor &&
        other.profilePopupPadding == profilePopupPadding &&
        other.profilePopupBorderRadius == profilePopupBorderRadius &&
        other.profilePopupShadowColor == profilePopupShadowColor &&
        other.paletteBackgroundColor == paletteBackgroundColor &&
        listEquals(other.paletteShadows, paletteShadows) &&
        other.paletteBorderRadius == paletteBorderRadius &&
        other.paletteWidth == paletteWidth &&
        other.searchButtonBackgroundColor == searchButtonBackgroundColor &&
        other.badgeBackgroundColor == badgeBackgroundColor &&
        other.badgeTextStyle == badgeTextStyle &&
        other.mobileBarHeight == mobileBarHeight &&
        other.mobileBarBackgroundColor == mobileBarBackgroundColor &&
        other.mobileBarBorderRadius == mobileBarBorderRadius &&
        other.mobileBarPadding == mobileBarPadding &&
        other.mobileBarMargin == mobileBarMargin &&
        listEquals(other.mobileBarShadows, mobileBarShadows) &&
        other.drawerBackgroundColor == drawerBackgroundColor &&
        other.drawerBorderRadius == drawerBorderRadius &&
        other.drawerAccountBackgroundColor == drawerAccountBackgroundColor &&
        other.drawerEdgeGestureWidth == drawerEdgeGestureWidth &&
        other.itemSelectedBorderColor == itemSelectedBorderColor &&
        other.itemHoverBackgroundColor == itemHoverBackgroundColor &&
        other.assistantBorderColor == assistantBorderColor &&
        other.subPanelWidth == subPanelWidth &&
        other.subPanelBackgroundColor == subPanelBackgroundColor &&
        other.subPanelTitleStyle == subPanelTitleStyle;
  }

  @override
  int get hashCode => Object.hashAll([
    backgroundColor,
    borderColor,
    itemSelectedBackgroundColor,
    itemTextStyle,
    itemSelectedTextStyle,
    groupLabelStyle,
    iconColor,
    selectedIconColor,
    expandedWidth,
    collapsedWidth,
    padding,
    itemPadding,
    borderRadius,
    utilityBackgroundColor,
    utilitySelectedBackgroundColor,
    utilityTextStyle,
    utilitySelectedTextStyle,
    utilityIconColor,
    utilitySelectedIconColor,
    assistantBackgroundColor,
    assistantSelectedBackgroundColor,
    assistantTextStyle,
    assistantSelectedTextStyle,
    assistantIconColor,
    assistantSelectedIconColor,
    profileBackgroundColor,
    profileTextStyle,
    profileSubtitleStyle,
    profileBadgeStyle,
    profileBadgeBackgroundColor,
    profileAvatarBackgroundColor,
    profileAvatarTextStyle,
    profilePopupBackgroundColor,
    profilePopupBorderColor,
    profilePopupTextStyle,
    profilePopupIconColor,
    profilePopupPadding,
    profilePopupBorderRadius,
    profilePopupShadowColor,
    paletteBackgroundColor,
    Object.hashAll(paletteShadows),
    paletteBorderRadius,
    paletteWidth,
    searchButtonBackgroundColor,
    badgeBackgroundColor,
    badgeTextStyle,
    mobileBarHeight,
    mobileBarBackgroundColor,
    mobileBarBorderRadius,
    mobileBarPadding,
    mobileBarMargin,
    Object.hashAll(mobileBarShadows),
    drawerBackgroundColor,
    drawerBorderRadius,
    drawerAccountBackgroundColor,
    drawerEdgeGestureWidth,
    itemSelectedBorderColor,
    itemHoverBackgroundColor,
    assistantBorderColor,
    subPanelWidth,
    subPanelBackgroundColor,
    subPanelTitleStyle,
  ]);
}

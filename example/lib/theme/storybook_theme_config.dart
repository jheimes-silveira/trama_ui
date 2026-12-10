// ignore: deprecated_member_use
import 'package:flutter/material.dart' as fm;
import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

/// Converte um [ThemeData] do `material_ui` para o `ThemeData` do
/// `package:flutter/material.dart` exigido pela API legada do `storybook_ds`
/// (ainda não migrada para o `material_ui`).
///
/// Apenas o [Brightness] é preservado: as extensões (`material_ui`) não são
/// compatíveis com o `ThemeData` legado. O preview dos componentes continua
/// usando o tema ambiente do `material_ui` fornecido pelo app de exemplo,
/// portanto a troca claro/escuro do painel do Storybook afeta somente o
/// painel (via este tema), não o conteúdo pré-visualizado.
fm.ThemeData trStorybookFmTheme(ThemeData theme) {
  return fm.ThemeData(brightness: theme.brightness);
}

/// Extensão de [ThemeData] que transporta os temas de shell e de painéis do
/// `storybook_ds` alinhados aos tokens de [TrTheme].
@immutable
class TrStorybookThemeExtension
    extends ThemeExtension<TrStorybookThemeExtension> {
  /// Cria uma [TrStorybookThemeExtension].
  const TrStorybookThemeExtension({
    required this.storybookTheme,
    required this.toolPanelTheme,
  });

  /// Tema principal do shell do `storybook_ds` (chips, bordas, expansion tiles,
  /// cores da toolbar e indicadores).
  final StorybookTheme storybookTheme;

  /// Tema dedicado aos painéis laterais do `DevicePreview` (atributos e
  /// ferramentas).
  final StorybookToolPanelTheme toolPanelTheme;

  @override
  TrStorybookThemeExtension copyWith({
    StorybookTheme? storybookTheme,
    StorybookToolPanelTheme? toolPanelTheme,
  }) {
    return TrStorybookThemeExtension(
      storybookTheme: storybookTheme ?? this.storybookTheme,
      toolPanelTheme: toolPanelTheme ?? this.toolPanelTheme,
    );
  }

  @override
  TrStorybookThemeExtension lerp(
    ThemeExtension<TrStorybookThemeExtension>? other,
    double t,
  ) {
    if (other is! TrStorybookThemeExtension) return this;
    return TrStorybookThemeExtension(
      storybookTheme: storybookTheme.lerp(other.storybookTheme, t),
      toolPanelTheme: t < 0.5 ? toolPanelTheme : other.toolPanelTheme,
    );
  }
}

/// Configurações de tema do `storybook_ds` em conformidade com o [TrTheme].
///
/// Usa as mesmas cores, raios de borda e tipografia do projeto para que o
/// Storybook se integre visualmente ao shell de documentação como uma única
/// tela (tanto no tema claro quanto no tema escuro).
abstract final class TrStorybookThemeConfig {
  /// Constrói [StorybookToolbarColors] a partir de [colors].
  static StorybookToolbarColors toolbarColorsFrom(TrColors colors) {
    return StorybookToolbarColors(
      color: colors.primary,
      onColor: colors.onPrimary,
      surface: colors.surface,
      onSurface: colors.onSurface,
    );
  }

  /// Cores de toolbar clara do Storybook derivadas de [colors] (ou
  /// [TrColors.light] quando omitido).
  static StorybookToolbarColors toolbarLightColors({TrColors? colors}) {
    return toolbarColorsFrom(colors ?? TrColors.light());
  }

  /// Cores de toolbar escura do Storybook derivadas de [colors] (ou
  /// [TrColors.dark] quando omitido).
  static StorybookToolbarColors toolbarDarkColors({TrColors? colors}) {
    return toolbarColorsFrom(colors ?? TrColors.dark());
  }

  /// Constrói o [StorybookTheme] a partir dos tokens de [trTheme].
  static StorybookTheme storybookThemeFrom(TrTheme trTheme) {
    final colors = trTheme.colors;
    final typography = trTheme.typography;
    final radii = trTheme.borderRadius;
    final borderWidth = trTheme.borderWidth;
    final toolbarColors = toolbarColorsFrom(colors);

    return StorybookTheme(
      panelBorderColor: colors.outlineVariant,
      panelBorderWidth: borderWidth,
      panelBorderRadius: radii.sm,
      chipBorderColor: colors.outlineVariant,
      chipBorderWidth: borderWidth,
      chipBorderRadius: radii.full,
      chipSelectedBackgroundColor: colors.primaryContainer,
      chipUnselectedBackgroundColor: colors.surface,
      chipSelectedTextColor: colors.onPrimaryContainer,
      chipUnselectedTextColor: colors.onSurfaceVariant,
      checkColor: colors.onPrimary,
      checkBackgroundColor: colors.primary,
      toolbarLightColors: toolbarColors,
      toolbarDarkColors: toolbarColors,
      appBarTitle: 'Storybook',
      appBarTitleStyle: typography.titleSmall.copyWith(
        color: colors.onSurface,
        fontWeight: FontWeight.w600,
      ),
      expansionTileIconColor: colors.onSurfaceVariant,
      expansionTileTextColor: colors.onSurface,
      expansionTileBackgroundColor: colors.surface,
      requiredAsteriskColor: colors.error,
      collapsiblePanelWidth: 64.0,
    );
  }

  /// Constrói o [StorybookToolPanelTheme] alinhado ao [trTheme] para integrar
  /// os painéis laterais ao fundo e bordas da tela principal.
  static StorybookToolPanelTheme toolPanelThemeFrom(TrTheme trTheme) {
    final colors = trTheme.colors;
    final typography = trTheme.typography;
    final borderWidth = trTheme.borderWidth;

    return StorybookToolPanelTheme(
      backgroundColor: colors.background,
      textColor: colors.onSurface,
      iconColor: colors.onSurfaceVariant,
      borderColor: colors.outlineVariant,
      borderWidth: borderWidth,
      borderRadius: BorderRadius.zero,
      textStyle: typography.bodyMedium.copyWith(color: colors.onSurface),
      titleStyle: typography.titleSmall.copyWith(
        color: colors.onSurface,
        fontWeight: FontWeight.w600,
      ),
      appBarTitle: 'Propriedades',
      showDivider: true,
      dividerColor: colors.outlineVariant,
      dividerThickness: borderWidth,
    );
  }

  /// Anexa [StorybookTheme] e [TrStorybookThemeExtension] ao [ThemeData] base
  /// (tipicamente [TrTheme.light] ou [TrTheme.dark]) carregado no `main.dart`.
  static ThemeData applyTo(ThemeData base) {
    final trTheme =
        base.extension<TrTheme>() ??
        TrTheme(
          colors: base.brightness == Brightness.dark
              ? TrColors.dark()
              : TrColors.light(),
          typography: TrTypography.regular(),
          spacing: TrSpacing.regular(),
          borderRadius: TrBorderRadius.regular(),
          shadows: TrShadows.regular(),
        );

    final storybookTheme = storybookThemeFrom(trTheme);
    final toolPanelTheme = toolPanelThemeFrom(trTheme);

    final mergedExtensions =
        Map<Object, ThemeExtension<dynamic>>.of(base.extensions)
          ..[TrStorybookThemeExtension] = TrStorybookThemeExtension(
            storybookTheme: storybookTheme,
            toolPanelTheme: toolPanelTheme,
          );

    return base.copyWith(extensions: mergedExtensions.values);
  }

  /// Obtém o [StorybookTheme] ativo do [context], fazendo fallback automático
  /// a partir de [TrTheme.of] quando a página é montada fora do `main.dart`.
  static StorybookTheme storybookThemeOf(BuildContext context) {
    return Theme.of(context)
            .extension<TrStorybookThemeExtension>()
            ?.storybookTheme ??
        storybookThemeFrom(TrTheme.of(context));
  }

  /// Obtém o [StorybookToolPanelTheme] ativo do [context], fazendo fallback
  /// automático a partir de [TrTheme.of].
  static StorybookToolPanelTheme toolPanelThemeOf(BuildContext context) {
    return Theme.of(context)
            .extension<TrStorybookThemeExtension>()
            ?.toolPanelTheme ??
        toolPanelThemeFrom(TrTheme.of(context));
  }
}

/// Mixin para conectar automaticamente qualquer [Storybook] ao tema configurado
/// em [TrStorybookThemeConfig] (carregado em `main.dart`).
mixin TrStorybookThemeMixin<T extends StatefulWidget> on Storybook<T> {
  @override
  StorybookTheme? get storybookTheme =>
      TrStorybookThemeConfig.storybookThemeOf(context);

  @override
  StorybookToolPanelTheme? get toolPanelTheme =>
      TrStorybookThemeConfig.toolPanelThemeOf(context);
}

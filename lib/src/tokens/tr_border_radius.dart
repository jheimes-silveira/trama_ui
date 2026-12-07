import 'package:flutter/material.dart';

/// Extensão para adicionar propriedades de raio de borda complementares a [TrBorderRadius].
extension TrBorderRadiusExtensions on TrBorderRadius {
  /// Cria um [BorderRadius] com apenas os cantos superiores arredondados.
  BorderRadius get onlyTop => BorderRadius.only(
    topLeft: md.topLeft,
    topRight: md.topRight,
  );

  /// Cria um [BorderRadius] com apenas os cantos inferiores arredondados.
  BorderRadius get onlyBottom => BorderRadius.only(
    bottomLeft: md.bottomLeft,
    bottomRight: md.bottomRight,
  );
}

class TrBorderRadius extends ThemeExtension<TrBorderRadius> {
  const TrBorderRadius({
    required this.zero,
    required this.xs,
    required this.sm,
    required this.md,
    required this.lg,
    required this.xl,
    required this.full,
  });

  factory TrBorderRadius.regular() {
    return TrBorderRadius(
      zero: BorderRadius.zero,
      xs: BorderRadius.circular(4),
      sm: BorderRadius.circular(8),
      md: BorderRadius.circular(12),
      lg: BorderRadius.circular(24),
      xl: BorderRadius.circular(32),
      full: BorderRadius.circular(100),
    );
  }

  /// Borda reta (0px).
  /// **Onde usar:** Elementos que ocupam a largura total da tela
  ///   ou que precisam de cantos vivos.
  /// **Exemplo:** Header da página ou divisores.
  final BorderRadius zero;

  /// Borda extra pequena (4px).
  /// **Onde usar:** Componentes muito pequenos que precisam
  ///   de uma leve suavização.
  /// **Exemplo:** Tooltips ou etiquetas de status pequenas.
  final BorderRadius xs;

  /// Borda pequena (8px).
  /// **Onde usar:** Botões padrão e pequenos cards de informação.
  /// **Exemplo:** Botão de "Adicionar" ou cards de filtro.
  final BorderRadius sm;

  /// Borda média (12px). O padrão para a maioria dos componentes.
  /// **Onde usar:** Cards de produto, containers de seções e campos de input.
  /// **Exemplo:** O card principal que exibe a foto e preço do produto.
  final BorderRadius md;

  /// Borda grande (16px).
  /// **Onde usar:** Componentes de destaque que precisam
  ///   de uma aparência mais amigável e moderna.
  /// **Exemplo:** Banners promocionais ou Bottom Sheets.
  final BorderRadius lg;

  /// Borda extra grande (24px).
  /// **Onde usar:** Grandes superfícies de interface
  ///   ou elementos circulares suaves.
  /// **Exemplo:** Container principal de uma tela de perfil.
  final BorderRadius xl;

  /// Borda totalmente arredondada (Circular).
  /// **Onde usar:** Botões pílula (pill buttons) ou avatares.
  /// **Exemplo:** Botão de "Comprar Agora" ou foto de perfil do usuário.
  final BorderRadius full;

  @override
  TrBorderRadius copyWith({
    BorderRadius? zero,
    BorderRadius? xs,
    BorderRadius? sm,
    BorderRadius? md,
    BorderRadius? lg,
    BorderRadius? xl,
    BorderRadius? full,
  }) {
    return TrBorderRadius(
      zero: zero ?? this.zero,
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
      full: full ?? this.full,
    );
  }

  @override
  TrBorderRadius lerp(ThemeExtension<TrBorderRadius>? other, double t) {
    if (other is! TrBorderRadius) return this;
    return TrBorderRadius(
      zero: BorderRadius.lerp(zero, other.zero, t)!,
      xs: BorderRadius.lerp(xs, other.xs, t)!,
      sm: BorderRadius.lerp(sm, other.sm, t)!,
      md: BorderRadius.lerp(md, other.md, t)!,
      lg: BorderRadius.lerp(lg, other.lg, t)!,
      xl: BorderRadius.lerp(xl, other.xl, t)!,
      full: BorderRadius.lerp(full, other.full, t)!,
    );
  }
}

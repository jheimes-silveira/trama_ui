import 'package:material_ui/material_ui.dart';

class TrSpacing extends ThemeExtension<TrSpacing> {
  const TrSpacing({
    required this.xxs,
    required this.xs,
    required this.sm,
    required this.md,
    required this.lg,
    required this.xl,
    required this.xxl,
    required this.xxxl,
    required this.xxxxl,
  });

  factory TrSpacing.regular() {
    return const TrSpacing(
      xxs: 4,
      xs: 8,
      sm: 12,
      md: 16,
      lg: 24,
      xl: 32,
      xxl: 48,
      xxxl: 56,
      xxxxl: 64,
    );
  }

  /// Espaçamento extra extra pequeno (4px).
  /// **Onde usar:** Pequenos ajustes internos, separação entre ícone e texto.
  /// **Exemplo:** Distância entre um ícone de estrela e a nota do produto.
  final double xxs;

  /// Espaçamento extra pequeno (8px).
  /// **Onde usar:** Padding interno de componentes pequenos
  ///   ou margens entre elementos próximos.
  /// **Exemplo:** Espaço entre o título e o subtítulo de um card.
  final double xs;

  /// Espaçamento pequeno (12px).
  /// **Onde usar:** Padding de cards simples
  ///   ou distância entre elementos de uma lista.
  /// **Exemplo:** Padding interno de um ListTile customizado.
  final double sm;

  /// Espaçamento médio (16px). O padrão para margens laterais.
  /// **Onde usar:** Margens externas das páginas (safe area)
  ///   e separação de seções.
  /// **Exemplo:** Padding horizontal do Scaffold principal.
  final double md;

  /// Espaçamento grande (24px).
  /// **Onde usar:** Separação entre grandes blocos de conteúdo
  ///   ou seções distintas.
  /// **Exemplo:** Espaço entre um banner de topo e a lista de categorias.
  final double lg;

  /// Espaçamento extra grande (32px).
  /// **Onde usar:** Respiros maiores em layouts mais limpos
  ///   ou entre grupos de componentes.
  /// **Exemplo:** Distância entre o final de uma lista
  ///   e o botão de ação flutuante.
  final double xl;

  /// Espaçamento extra extra grande (48px).
  /// **Onde usar:** Grandes divisões de layout ou áreas de foco central.
  /// **Exemplo:** Topo de uma tela de sucesso ou erro com ícone grande.
  final double xxl;

  /// Espaçamento máximo (56px).
  /// **Onde usar:** Casos extremos de respiro ou separação de rodapés.
  /// **Exemplo:** Margem inferior antes do botão fixo de checkout.
  final double xxxl;

  /// Espaçamento mega (64px).
  /// **Onde usar:** Divisões principais de layout
  ///   ou respiro entre seções maiores.
  /// **Exemplo:** Espaço entre header e conteúdo principal
  ///   em telas de dashboard.
  final double xxxxl;

  @override
  TrSpacing copyWith({
    double? xxs,
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? xxl,
    double? xxxl,
    double? xxxxl,
  }) {
    return TrSpacing(
      xxs: xxs ?? this.xxs,
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
      xxl: xxl ?? this.xxl,
      xxxl: xxxl ?? this.xxxl,
      xxxxl: xxxxl ?? this.xxxxl,
    );
  }

  @override
  TrSpacing lerp(ThemeExtension<TrSpacing>? other, double t) {
    if (other is! TrSpacing) return this;
    return TrSpacing(
      xxs: lerpDouble(xxs, other.xxs, t),
      xs: lerpDouble(xs, other.xs, t),
      sm: lerpDouble(sm, other.sm, t),
      md: lerpDouble(md, other.md, t),
      lg: lerpDouble(lg, other.lg, t),
      xl: lerpDouble(xl, other.xl, t),
      xxl: lerpDouble(xxl, other.xxl, t),
      xxxl: lerpDouble(xxxl, other.xxxl, t),
      xxxxl: lerpDouble(xxxxl, other.xxxxl, t),
    );
  }

  double lerpDouble(double a, double b, double t) => a + (b - a) * t;
}

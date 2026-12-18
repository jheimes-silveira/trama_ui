import 'package:material_ui/material_ui.dart';

class TrShadows extends ThemeExtension<TrShadows> {
  const TrShadows({
    required this.none,
    required this.sm,
    required this.md,
    required this.lg,
  });

  factory TrShadows.regular() {
    return const TrShadows(
      none: BoxShadow(color: Colors.transparent),
      sm: BoxShadow(
        color: Color(0x14000000),
        blurRadius: 8,
        offset: Offset(0, 2),
      ),
      md: BoxShadow(
        color: Color(0x1A000000),
        blurRadius: 16,
        offset: Offset(0, 4),
      ),
      lg: BoxShadow(
        color: Color(0x26000000),
        blurRadius: 24,
        offset: Offset(0, 8),
      ),
    );
  }

  /// Sombras adaptadas para tema escuro (maior opacidade para contraste em
  /// superfícies escuras).
  factory TrShadows.dark() {
    return const TrShadows(
      none: BoxShadow(color: Colors.transparent),
      sm: BoxShadow(
        color: Color(0x3D000000),
        blurRadius: 8,
        offset: Offset(0, 2),
      ),
      md: BoxShadow(
        color: Color(0x52000000),
        blurRadius: 16,
        offset: Offset(0, 4),
      ),
      lg: BoxShadow(
        color: Color(0x66000000),
        blurRadius: 24,
        offset: Offset(0, 8),
      ),
    );
  }

  /// Sem sombra.
  /// **Onde usar:** Elementos que devem parecer planos
  ///   na superfície ou fundos de tela.
  /// **Exemplo:** Fundo principal do app ou botões sem relevo.
  final BoxShadow none;

  /// Sombra suave (Small).
  /// **Onde usar:** Elementos que precisam de uma leve distinção
  ///   do fundo sem criar muita profundidade.
  /// **Exemplo:** Cards de produtos em uma grade densa.
  final BoxShadow sm;

  /// Sombra média (Medium).
  /// **Onde usar:** Componentes interativos ou informativos
  ///   que se destacam na interface.
  /// **Exemplo:** AppBar ou botões de ação flutuantes discretos.
  final BoxShadow md;

  /// Sombra grande (Large).
  /// **Onde usar:** Elementos que estão no topo da hierarquia visual
  ///   ou sobrepostos a outros conteúdos.
  /// **Exemplo:** Modais, Bottom Sheets ou menus de contexto.
  final BoxShadow lg;

  @override
  TrShadows copyWith({
    BoxShadow? none,
    BoxShadow? sm,
    BoxShadow? md,
    BoxShadow? lg,
  }) {
    return TrShadows(
      none: none ?? this.none,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
    );
  }

  @override
  TrShadows lerp(ThemeExtension<TrShadows>? other, double t) {
    if (other is! TrShadows) return this;
    return TrShadows(
      none: BoxShadow.lerp(none, other.none, t)!,
      sm: BoxShadow.lerp(sm, other.sm, t)!,
      md: BoxShadow.lerp(md, other.md, t)!,
      lg: BoxShadow.lerp(lg, other.lg, t)!,
    );
  }
}

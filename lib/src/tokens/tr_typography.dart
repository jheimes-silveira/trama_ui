import 'package:material_ui/material_ui.dart';

class TrTypography extends ThemeExtension<TrTypography> {
  const TrTypography({
    required this.displayLarge,
    required this.displayMedium,
    required this.headlineLarge,
    required this.headlineMedium,
    required this.headlineSmall,
    required this.titleLarge,
    required this.titleMedium,
    required this.titleSmall,
    required this.bodyLarge,
    required this.bodyMedium,
    required this.bodySmall,
    required this.labelLarge,
    required this.labelMedium,
    required this.labelSmall,
  });

  factory TrTypography.regular() {
    return const TrTypography(
      displayLarge: TextStyle(
        fontSize: 48,
        fontWeight: FontWeight.w900,
        letterSpacing: -1,
        height: 1.12,
      ),
      displayMedium: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.5,
        height: 1.20,
      ),
      headlineLarge: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        height: 1.25,
      ),
      headlineMedium: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        height: 1.27,
      ),
      headlineSmall: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        height: 1.30,
      ),
      titleLarge: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        height: 1.33,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.38,
      ),
      titleSmall: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.43,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.normal,
        height: 1.50,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.normal,
        height: 1.50,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.normal,
        height: 1.50,
      ),
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        height: 1.33,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        height: 1.33,
      ),
      labelSmall: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        height: 1.36,
      ),
    );
  }

  /// Estilo de exibição grande. O maior destaque da página.
  /// **Onde usar:** Títulos de impacto em telas de marketing ou boas-vindas.
  /// **Exemplo:** "Bem-vindo ao Contix" na tela inicial.
  final TextStyle displayLarge;

  /// Estilo de exibição médio.
  /// **Onde usar:** Títulos secundários de grande destaque.
  /// **Exemplo:** Nome de uma promoção especial em um banner.
  final TextStyle displayMedium;

  /// Título de seção grande.
  /// **Onde usar:** Títulos principais de uma tela que não são "display".
  /// **Exemplo:** "Meus Pedidos" ou "Detalhes do Produto".
  final TextStyle headlineLarge;

  /// Título de seção médio.
  /// **Onde usar:** Subtítulos de seções ou títulos de cards maiores.
  /// **Exemplo:** Nome do vendedor ou categoria em destaque.
  final TextStyle headlineMedium;

  /// Título de seção pequeno.
  final TextStyle headlineSmall;

  /// Título de componente grande.
  /// **Onde usar:** Nomes de produtos em listas ou títulos de diálogos.
  /// **Exemplo:** "iPhone 15 Pro Max" em uma lista de busca.
  final TextStyle titleLarge;

  /// Título de componente médio.
  /// **Onde usar:** Cabeçalhos internos de componentes ou itens de menu.
  /// **Exemplo:** Título de uma opção nas configurações.
  final TextStyle titleMedium;

  /// Texto de corpo grande.
  /// **Onde usar:** Textos longos que precisam de excelente legibilidade.
  /// **Exemplo:** Descrição completa de um produto ou termos de uso.
  final TextStyle bodyLarge;

  /// Texto de corpo médio. O padrão para a maioria dos textos informativos.
  /// **Onde usar:** Descrições curtas, endereços e informações gerais.
  /// **Exemplo:** "Entregue em: Rua das Flores, 123".
  final TextStyle bodyMedium;

  /// Texto de corpo pequeno.
  /// **Onde usar:** Legendas, textos secundários ou informações de rodapé.
  /// **Exemplo:** "Vendido e entregue por Contix" em fonte menor.
  final TextStyle bodySmall;

  /// Texto de rótulo (label) grande. Geralmente em negrito/semi-bold.
  /// **Onde usar:** Texto de botões, tabs e labels de inputs.
  /// **Exemplo:** O texto "COMPRAR AGORA" dentro de um botão.
  final TextStyle labelLarge;

  /// Texto de rótulo (label) médio.
  /// **Onde usar:** Informações complementares que precisam de destaque sutil.
  final TextStyle labelMedium;

  /// Texto de rótulo (label) pequeno.
  /// **Onde usar:** Pequenos indicadores, badges ou contadores.
  /// **Exemplo:** O número de itens sobre o ícone do carrinho.
  final TextStyle labelSmall;

  /// Título pequeno.
  /// **Onde usar:** Títulos de widgets internos ou subseções.
  final TextStyle titleSmall;

  @override
  TrTypography copyWith({
    TextStyle? displayLarge,
    TextStyle? displayMedium,
    TextStyle? headlineLarge,
    TextStyle? headlineMedium,
    TextStyle? headlineSmall,
    TextStyle? titleLarge,
    TextStyle? titleMedium,
    TextStyle? titleSmall,
    TextStyle? bodyLarge,
    TextStyle? bodyMedium,
    TextStyle? bodySmall,
    TextStyle? labelLarge,
    TextStyle? labelMedium,
    TextStyle? labelSmall,
  }) {
    return TrTypography(
      displayLarge: displayLarge ?? this.displayLarge,
      displayMedium: displayMedium ?? this.displayMedium,
      headlineLarge: headlineLarge ?? this.headlineLarge,
      headlineMedium: headlineMedium ?? this.headlineMedium,
      headlineSmall: headlineSmall ?? this.headlineSmall,
      titleLarge: titleLarge ?? this.titleLarge,
      titleMedium: titleMedium ?? this.titleMedium,
      titleSmall: titleSmall ?? this.titleSmall,
      bodyLarge: bodyLarge ?? this.bodyLarge,
      bodyMedium: bodyMedium ?? this.bodyMedium,
      bodySmall: bodySmall ?? this.bodySmall,
      labelLarge: labelLarge ?? this.labelLarge,
      labelMedium: labelMedium ?? this.labelMedium,
      labelSmall: labelSmall ?? this.labelSmall,
    );
  }

  @override
  TrTypography lerp(ThemeExtension<TrTypography>? other, double t) {
    if (other is! TrTypography) return this;
    return TrTypography(
      displayLarge: TextStyle.lerp(displayLarge, other.displayLarge, t)!,
      displayMedium: TextStyle.lerp(displayMedium, other.displayMedium, t)!,
      headlineLarge: TextStyle.lerp(headlineLarge, other.headlineLarge, t)!,
      headlineMedium: TextStyle.lerp(headlineMedium, other.headlineMedium, t)!,
      headlineSmall: TextStyle.lerp(headlineSmall, other.headlineSmall, t)!,
      titleLarge: TextStyle.lerp(titleLarge, other.titleLarge, t)!,
      titleMedium: TextStyle.lerp(titleMedium, other.titleMedium, t)!,
      titleSmall: TextStyle.lerp(titleSmall, other.titleSmall, t)!,
      bodyLarge: TextStyle.lerp(bodyLarge, other.bodyLarge, t)!,
      bodyMedium: TextStyle.lerp(bodyMedium, other.bodyMedium, t)!,
      bodySmall: TextStyle.lerp(bodySmall, other.bodySmall, t)!,
      labelLarge: TextStyle.lerp(labelLarge, other.labelLarge, t)!,
      labelMedium: TextStyle.lerp(labelMedium, other.labelMedium, t)!,
      labelSmall: TextStyle.lerp(labelSmall, other.labelSmall, t)!,
    );
  }
}

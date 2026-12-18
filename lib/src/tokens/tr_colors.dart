import 'package:material_ui/material_ui.dart';

class TrColors extends ThemeExtension<TrColors> {
  const TrColors({
    required this.primary,
    required this.primaryContainer,
    required this.onPrimaryContainer,
    required this.secondary,
    required this.secondaryContainer,
    required this.onSecondaryContainer,
    required this.tertiary,
    required this.onTertiary,
    required this.tertiaryContainer,
    required this.onTertiaryContainer,
    required this.background,
    required this.surface,
    required this.surfaceVariant,
    required this.surfaceContainerHighest,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.inverseSurface,
    required this.onInverseSurface,
    required this.inversePrimary,
    required this.error,
    required this.errorContainer,
    required this.onErrorContainer,
    required this.success,
    required this.successContainer,
    required this.onSuccessContainer,
    required this.onPrimary,
    required this.onSecondary,
    required this.onSurface,
    required this.onSurfaceVariant,
    required this.onError,
    required this.outline,
    required this.outlineVariant,
    required this.scrim,
    required this.disabled,
    required this.splashColor,
    required this.highlightColor,
    required this.warning,
    required this.warningContainer,
    required this.onWarningContainer,
    required this.onWarning,
    this.onSuccess = const Color(0xFFFFFFFF),
    this.info = const Color(0xFF0284C7),
    this.onInfo = const Color(0xFFFFFFFF),
    this.infoContainer = const Color(0xFFE0F2FE),
    this.onInfoContainer = const Color(0xFF0C4A6E),
  });

  /// Factory para tema claro
  factory TrColors.light() {
    return const TrColors(
      primary: Color(0xFF4F46E5), // Primária - Indigo 600 (WCAG AA >= 4.5:1)
      primaryContainer: Color(0xFFE0E7FF), // Indigo 100
      onPrimaryContainer: Color(0xFF1E1B4B), // Indigo 950
      secondary: Color(
        0xFF7C3AED,
      ), // Secundária - Violet 600 (WCAG AA >= 4.5:1)
      secondaryContainer: Color(0xFFEDE9FE), // Violet 100
      onSecondaryContainer: Color(0xFF3B0764), // Violet 950
      tertiary: Color(0xFFBE185D), // Pink 700 (WCAG AA >= 4.5:1)
      onTertiary: Color(0xFFFFFFFF),
      tertiaryContainer: Color(0xFFFCE7F3), // Pink 100
      onTertiaryContainer: Color(0xFF4A044E), // Pink 950
      background: Color(0xFFF8FAFC), // Fundo - Slate 50
      surface: Color(0xFFFFFFFF), // Branco
      surfaceVariant: Color(0xFFF1F5F9), // Slate 100
      surfaceContainerHighest: Color(0xFFE2E8F0), // Slate 200
      backgroundColor: Color(0xFFFFFFFF),
      foregroundColor: Color(0xFF1E293B), // Slate 800
      inverseSurface: Color(0xFF1E293B), // Slate 800
      onInverseSurface: Color(0xFFF8FAFC), // Slate 50
      inversePrimary: Color(0xFF818CF8), // Indigo 400
      error: Color(0xFFDC2626), // Erro - Red 600 (WCAG AA >= 4.5:1)
      errorContainer: Color(0xFFFEE2E2), // Red 100
      onErrorContainer: Color(0xFF7F1D1D), // Red 900
      success: Color(0xFF15803D), // Sucesso - Green 700 (WCAG AA >= 4.5:1)
      successContainer: Color(0xFFDCFCE7), // Green 100
      onSuccessContainer: Color(0xFF14532D), // Green 900
      onSuccess: Color(0xFFFFFFFF),
      onPrimary: Color(0xFFFFFFFF),
      onSecondary: Color(0xFFFFFFFF),
      onSurface: Color(0xFF1E293B), // Slate 800
      onSurfaceVariant: Color(0xFF64748B), // Slate 500
      onError: Color(0xFFFFFFFF),
      outline: Color(0xFFCBD5E1), // Slate 300
      outlineVariant: Color(0xFFE2E8F0), // Slate 200
      scrim: Color(0xFF000000),
      disabled: Color(0xFF94A3B8), // Slate 400
      splashColor: Color(0x334F46E5),
      highlightColor: Color(0x1F4F46E5),
      warning: Color(0xFFF59E0B), // Aviso - Amber 500
      warningContainer: Color(0xFFFEF3C7), // Amber 100
      onWarningContainer: Color(0xFF78350F), // Amber 900
      onWarning: Color(0xFF78350F), // Amber 900
      info: Color(0xFF0284C7), // Info - Sky 600 (WCAG AA >= 4.5:1)
      onInfo: Color(0xFFFFFFFF),
      infoContainer: Color(0xFFE0F2FE), // Sky 100
      onInfoContainer: Color(0xFF0C4A6E), // Sky 900
    );
  }

  /// Factory para tema escuro
  factory TrColors.dark() {
    return const TrColors(
      primary: Color(0xFF818CF8), // Primária (escuro) - Indigo 400
      primaryContainer: Color(0xFF312E81), // Indigo 900
      onPrimaryContainer: Color(0xFFE0E7FF), // Indigo 100
      secondary: Color(0xFFA78BFA), // Secundária (escuro) - Violet 400
      secondaryContainer: Color(0xFF4C1D95), // Violet 950
      onSecondaryContainer: Color(0xFFEDE9FE), // Violet 100
      tertiary: Color(0xFFF472B6), // Pink 400
      onTertiary: Color(0xFF4A044E), // Pink 950
      tertiaryContainer: Color(0xFF831843), // Pink 900
      onTertiaryContainer: Color(0xFFFCE7F3), // Pink 100
      background: Color(0xFF0F172A), // Fundo (escuro) - Slate 900
      surface: Color(0xFF1E293B), // Slate 800
      surfaceVariant: Color(0xFF334155), // Slate 700
      surfaceContainerHighest: Color(0xFF475569), // Slate 600
      backgroundColor: Color(0xFF0F172A), // Slate 900
      foregroundColor: Color(0xFFF8FAFC), // Slate 50
      inverseSurface: Color(0xFFF8FAFC), // Slate 50
      onInverseSurface: Color(0xFF0F172A), // Slate 900
      inversePrimary: Color(0xFF6366F1), // Indigo 500
      error: Color(0xFFF87171), // Erro (escuro) - Red 400
      errorContainer: Color(0xFF7F1D1D), // Red 900
      onErrorContainer: Color(0xFFFEE2E2), // Red 100
      success: Color(0xFF4ADE80), // Sucesso (escuro) - Green 400
      successContainer: Color(0xFF14532D), // Green 900
      onSuccessContainer: Color(0xFFDCFCE7), // Green 100
      onPrimary: Color(0xFF0F172A), // Slate 900
      onSecondary: Color(0xFF0F172A), // Slate 900
      onSurface: Color(0xFFF8FAFC), // Slate 50
      onSurfaceVariant: Color(0xFF94A3B8), // Slate 400
      onError: Color(0xFF7F1D1D), // Red 900
      outline: Color(0xFF475569), // Slate 600
      outlineVariant: Color(0xFF334155), // Slate 700
      scrim: Color(0xFF000000),
      disabled: Color(0xFF64748B), // Slate 500
      splashColor: Color(0x33818CF8),
      highlightColor: Color(0x1F818CF8),
      warning: Color(0xFFFBBF24), // Aviso (escuro) - Amber 400
      warningContainer: Color(0xFF78350F), // Amber 900
      onWarningContainer: Color(0xFFFEF3C7), // Amber 100
      onWarning: Color(0xFF0F172A), // Slate 900
      onSuccess: Color(0xFF052E16), // Green 950
      info: Color(0xFF38BDF8), // Info (escuro) - Sky 400
      onInfo: Color(0xFF0F172A), // Slate 900
      infoContainer: Color(0xFF0C4A6E), // Sky 900
      onInfoContainer: Color(0xFFE0F2FE), // Sky 100
    );
  }

  /// Cor primária da marca. Representa a identidade visual principal do app.
  /// **Onde usar:** Ações principais, botões de destaque, estados ativos.
  /// **Exemplo:** Botão "Finalizar Compra" ou ícone de aba selecionada.
  final Color primary;

  /// Cor de container primário. Versão mais clara (light)
  ///   ou escura (dark) da cor primária.
  /// **Onde usar:** Fundos de componentes que pertencem ao fluxo primário.
  /// **Exemplo:** Fundo de uma notificação ou banner de destaque.
  final Color primaryContainer;

  /// Cor de conteúdo sobre o container primário.
  /// **Onde usar:** Texto e ícones que aparecem dentro do [primaryContainer].
  /// **Exemplo:** Texto de um banner que usa a cor primária como fundo.
  final Color onPrimaryContainer;

  /// Cor secundária. Complementa a cor primária,
  ///   oferecendo menos destaque.
  /// **Onde usar:** Ações de menor importância, chips de filtro,
  ///   botões secundários.
  /// **Exemplo:** Botão "Adicionar ao Carrinho" em uma lista de produtos.
  final Color secondary;

  /// Cor de container secundário.
  /// **Onde usar:** Fundos para elementos que usam a temática secundária.
  /// **Exemplo:** Chips de categorias não selecionadas.
  final Color secondaryContainer;

  /// Cor de conteúdo sobre o container secundário.
  /// **Onde usar:** Texto e ícones dentro do [secondaryContainer].
  /// **Exemplo:** Texto de uma tag de categoria.
  final Color onSecondaryContainer;

  /// Cor terciária. Usada para acentuar elementos específicos
  ///   ou diferenciar fluxos.
  /// **Onde usar:** Alertas informativos, badges de novidade ou links.
  /// **Exemplo:** Tag "Novo" em um produto.
  final Color tertiary;

  /// Cor de conteúdo sobre a cor terciária.
  /// **Onde usar:** Texto e ícones sobre elementos com a cor [tertiary].
  /// **Exemplo:** Texto branco sobre uma badge azul.
  final Color onTertiary;

  /// Cor de container terciário.
  /// **Onde usar:** Fundos discretos para elementos terciários.
  /// **Exemplo:** Fundo de um balão de chat informativo.
  final Color tertiaryContainer;

  /// Cor de conteúdo sobre o container terciário.
  /// **Onde usar:** Texto e ícones dentro do [tertiaryContainer].
  /// **Exemplo:** Texto de uma mensagem informativa.
  final Color onTertiaryContainer;

  /// Cor de fundo principal do aplicativo.
  /// **Onde usar:** No scaffold principal das páginas.
  /// **Exemplo:** O fundo branco ou cinza muito claro de uma tela.
  final Color background;

  /// Cor de superfície. Usada para componentes que se elevam sobre o fundo.
  /// **Onde usar:** Cards, folhas inferiores (bottom sheets), menus.
  /// **Exemplo:** O corpo de um card de produto.
  final Color surface;

  /// Variante da cor de superfície. Oferece um contraste sutil.
  /// **Onde usar:** Divisores, fundos de inputs ou áreas de agrupamento.
  /// **Exemplo:** Fundo de um campo de busca.
  final Color surfaceVariant;

  /// Maior nível de elevação da superfície.
  /// **Onde usar:** Elementos que precisam de separação clara
  ///   do fundo sem sombra forte.
  /// **Exemplo:** Cabeçalhos ou barras de navegação persistentes.
  final Color surfaceContainerHighest;

  /// Alias para cor de fundo (muitas vezes igual ao [background]).
  /// **Onde usar:** Quando se deseja garantir semântica de fundo puro.
  /// **Exemplo:** Background de um layout customizado.
  final Color backgroundColor;

  /// Cor de conteúdo (frente) principal.
  /// **Onde usar:** Textos principais e ícones fundamentais.
  /// **Exemplo:** Título de uma página ou corpo de um parágrafo.
  final Color foregroundColor;

  /// Cor de superfície inversa. Usada para elementos que contrastam
  ///   totalmente com o tema atual.
  /// **Onde usar:** Snackbars ou tooltips que devem se destacar no tema claro/escuro.
  /// **Exemplo:** Fundo de uma Snackbar preta em um tema claro.
  final Color inverseSurface;

  /// Cor de conteúdo sobre a superfície inversa.
  /// **Onde usar:** Texto e ícones dentro de componentes com [inverseSurface].
  /// **Exemplo:** Texto branco dentro de uma Snackbar escura.
  final Color onInverseSurface;

  /// Cor primária inversa.
  /// **Onde usar:** Elementos primários que aparecem
  ///   sobre superfícies inversas.
  /// **Exemplo:** Botão de ação em uma Snackbar.
  final Color inversePrimary;

  /// Cor de erro. Indica estados de falha, perigo ou ações destrutivas.
  /// **Onde usar:** Mensagens de validação, ícones de erro, botões de excluir.
  /// **Exemplo:** Texto "Campo obrigatório" ou botão "Remover Item".
  final Color error;

  /// Cor de container de erro.
  /// **Onde usar:** Fundos para banners de erro ou campos com erro.
  /// **Exemplo:** Fundo levemente avermelhado de um campo de texto inválido.
  final Color errorContainer;

  /// Cor de conteúdo sobre container de erro.
  /// **Onde usar:** Texto e ícones sobre o [errorContainer].
  /// **Exemplo:** Ícone de exclamação dentro de um alerta de erro.
  final Color onErrorContainer;

  /// Cor de sucesso. Indica estados de conclusão, confirmação ou êxito.
  /// **Onde usar:** Badges de status concluído, mensagens de sucesso,
  ///   ícones de check.
  /// **Exemplo:** Badge "Entregue" ou ícone de sucesso em um formulário.
  final Color success;

  /// Cor de container de sucesso.
  /// **Onde usar:** Fundos para banners de sucesso ou áreas positivas.
  /// **Exemplo:** Fundo verde claro de um alerta de "Configurações salvas".
  final Color successContainer;

  /// Cor de conteúdo sobre container de sucesso.
  /// **Onde usar:** Texto e ícones sobre o [successContainer].
  /// **Exemplo:** Texto verde escuro sobre fundo verde claro.
  final Color onSuccessContainer;

  /// Cor de conteúdo sobre a cor primária.
  /// **Onde usar:** Texto e ícones em botões primários.
  /// **Exemplo:** O texto "Pagar" dentro de um botão rosa/azul.
  final Color onPrimary;

  /// Cor de conteúdo sobre a cor secundária.
  /// **Onde usar:** Texto e ícones em botões secundários.
  /// **Exemplo:** Texto "Ver mais" em um botão de contorno.
  final Color onSecondary;

  /// Cor de conteúdo sobre superfícies.
  /// **Onde usar:** Texto padrão em cards e menus.
  /// **Exemplo:** Descrição de um produto dentro de um card.
  final Color onSurface;

  /// Variante da cor de conteúdo sobre superfície. Menos enfática.
  /// **Onde usar:** Textos secundários, legendas ou ícones desativados.
  /// **Exemplo:** "Frete grátis" em cinza pequeno abaixo do preço.
  final Color onSurfaceVariant;

  /// Cor de conteúdo sobre erro.
  /// **Onde usar:** Texto sobre fundos de erro sólido.
  /// **Exemplo:** Ícone "X" branco sobre um círculo vermelho.
  final Color onError;

  /// Cor de contorno (outline). Define bordas e separações.
  /// **Onde usar:** Bordas de inputs, botões de contorno, divisores de lista.
  /// **Exemplo:** A borda cinza de um campo de formulário.
  final Color outline;

  /// Variante da cor de contorno. Mais discreta.
  /// **Onde usar:** Divisores internos ou bordas muito sutis.
  /// **Exemplo:** Linha entre itens de uma lista de endereços.
  final Color outlineVariant;

  /// Cor de máscara (scrim). Escurece o fundo para destacar elementos frontais.
  /// **Onde usar:** Fundo de modais, drawers ou diálogos.
  /// **Exemplo:** O fundo semitransparente que aparece atrás de um pop-up.
  final Color scrim;

  /// Cor para elementos desativados.
  /// **Onde usar:** Botões, inputs ou textos que não podem ser interagidos.
  /// **Exemplo:** Botão "Continuar" antes de preencher os campos.
  final Color disabled;

  /// Cor do efeito splash (toque).
  /// **Onde usar:** Feedback visual de clique em componentes interativos.
  /// **Exemplo:** A onda que aparece ao tocar em um botão.
  final Color splashColor;

  /// Cor de destaque de seleção.
  /// **Onde usar:** Indicar áreas selecionadas ou em foco.
  /// **Exemplo:** Fundo de uma linha de lista ao ser mantida pressionada.
  final Color highlightColor;

  /// Cor de alerta ou aviso. Indica estados de atenção, pendência
  ///   ou processos intermediários.
  final Color warning;

  /// Cor de container de alerta/aviso.
  final Color warningContainer;

  /// Cor de conteúdo sobre container de alerta/aviso.
  final Color onWarningContainer;

  /// Cor de conteúdo sobre a cor de alerta/aviso.
  final Color onWarning;

  /// Cor de conteúdo sobre a cor de sucesso.
  final Color onSuccess;

  /// Cor informativa. Indica mensagens neutras de contexto ou ajuda.
  final Color info;

  /// Cor de conteúdo sobre a cor informativa.
  final Color onInfo;

  /// Cor de container informativo.
  final Color infoContainer;

  /// Cor de conteúdo sobre o container informativo.
  final Color onInfoContainer;

  @override
  TrColors copyWith({
    Color? primary,
    Color? primaryContainer,
    Color? onPrimaryContainer,
    Color? secondary,
    Color? secondaryContainer,
    Color? onSecondaryContainer,
    Color? tertiary,
    Color? onTertiary,
    Color? tertiaryContainer,
    Color? onTertiaryContainer,
    Color? background,
    Color? surface,
    Color? surfaceVariant,
    Color? surfaceContainerHighest,
    Color? backgroundColor,
    Color? foregroundColor,
    Color? inverseSurface,
    Color? onInverseSurface,
    Color? inversePrimary,
    Color? error,
    Color? errorContainer,
    Color? onErrorContainer,
    Color? success,
    Color? successContainer,
    Color? onSuccessContainer,
    Color? onPrimary,
    Color? onSecondary,
    Color? onSurface,
    Color? onSurfaceVariant,
    Color? onError,
    Color? outline,
    Color? outlineVariant,
    Color? scrim,
    Color? disabled,
    Color? splashColor,
    Color? highlightColor,
    Color? warning,
    Color? warningContainer,
    Color? onWarningContainer,
    Color? onWarning,
    Color? onSuccess,
    Color? info,
    Color? onInfo,
    Color? infoContainer,
    Color? onInfoContainer,
  }) {
    return TrColors(
      primary: primary ?? this.primary,
      primaryContainer: primaryContainer ?? this.primaryContainer,
      onPrimaryContainer: onPrimaryContainer ?? this.onPrimaryContainer,
      secondary: secondary ?? this.secondary,
      secondaryContainer: secondaryContainer ?? this.secondaryContainer,
      onSecondaryContainer: onSecondaryContainer ?? this.onSecondaryContainer,
      tertiary: tertiary ?? this.tertiary,
      onTertiary: onTertiary ?? this.onTertiary,
      tertiaryContainer: tertiaryContainer ?? this.tertiaryContainer,
      onTertiaryContainer: onTertiaryContainer ?? this.onTertiaryContainer,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceVariant: surfaceVariant ?? this.surfaceVariant,
      surfaceContainerHighest:
          surfaceContainerHighest ?? this.surfaceContainerHighest,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      foregroundColor: foregroundColor ?? this.foregroundColor,
      inverseSurface: inverseSurface ?? this.inverseSurface,
      onInverseSurface: onInverseSurface ?? this.onInverseSurface,
      inversePrimary: inversePrimary ?? this.inversePrimary,
      error: error ?? this.error,
      errorContainer: errorContainer ?? this.errorContainer,
      onErrorContainer: onErrorContainer ?? this.onErrorContainer,
      success: success ?? this.success,
      successContainer: successContainer ?? this.successContainer,
      onSuccessContainer: onSuccessContainer ?? this.onSuccessContainer,
      onPrimary: onPrimary ?? this.onPrimary,
      onSecondary: onSecondary ?? this.onSecondary,
      onSurface: onSurface ?? this.onSurface,
      onSurfaceVariant: onSurfaceVariant ?? this.onSurfaceVariant,
      onError: onError ?? this.onError,
      outline: outline ?? this.outline,
      outlineVariant: outlineVariant ?? this.outlineVariant,
      scrim: scrim ?? this.scrim,
      disabled: disabled ?? this.disabled,
      splashColor: splashColor ?? this.splashColor,
      highlightColor: highlightColor ?? this.highlightColor,
      warning: warning ?? this.warning,
      warningContainer: warningContainer ?? this.warningContainer,
      onWarningContainer: onWarningContainer ?? this.onWarningContainer,
      onWarning: onWarning ?? this.onWarning,
      onSuccess: onSuccess ?? this.onSuccess,
      info: info ?? this.info,
      onInfo: onInfo ?? this.onInfo,
      infoContainer: infoContainer ?? this.infoContainer,
      onInfoContainer: onInfoContainer ?? this.onInfoContainer,
    );
  }

  @override
  TrColors lerp(ThemeExtension<TrColors>? other, double t) {
    if (other is! TrColors) return this;
    return TrColors(
      primary: Color.lerp(primary, other.primary, t)!,
      primaryContainer: Color.lerp(
        primaryContainer,
        other.primaryContainer,
        t,
      )!,
      onPrimaryContainer: Color.lerp(
        onPrimaryContainer,
        other.onPrimaryContainer,
        t,
      )!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      secondaryContainer: Color.lerp(
        secondaryContainer,
        other.secondaryContainer,
        t,
      )!,
      onSecondaryContainer: Color.lerp(
        onSecondaryContainer,
        other.onSecondaryContainer,
        t,
      )!,
      tertiary: Color.lerp(tertiary, other.tertiary, t)!,
      onTertiary: Color.lerp(onTertiary, other.onTertiary, t)!,
      tertiaryContainer: Color.lerp(
        tertiaryContainer,
        other.tertiaryContainer,
        t,
      )!,
      onTertiaryContainer: Color.lerp(
        onTertiaryContainer,
        other.onTertiaryContainer,
        t,
      )!,
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceVariant: Color.lerp(surfaceVariant, other.surfaceVariant, t)!,
      surfaceContainerHighest: Color.lerp(
        surfaceContainerHighest,
        other.surfaceContainerHighest,
        t,
      )!,
      backgroundColor: Color.lerp(backgroundColor, other.backgroundColor, t)!,
      foregroundColor: Color.lerp(foregroundColor, other.foregroundColor, t)!,
      inverseSurface: Color.lerp(inverseSurface, other.inverseSurface, t)!,
      onInverseSurface: Color.lerp(
        onInverseSurface,
        other.onInverseSurface,
        t,
      )!,
      inversePrimary: Color.lerp(inversePrimary, other.inversePrimary, t)!,
      error: Color.lerp(error, other.error, t)!,
      errorContainer: Color.lerp(errorContainer, other.errorContainer, t)!,
      onErrorContainer: Color.lerp(
        onErrorContainer,
        other.onErrorContainer,
        t,
      )!,
      success: Color.lerp(success, other.success, t)!,
      successContainer: Color.lerp(
        successContainer,
        other.successContainer,
        t,
      )!,
      onSuccessContainer: Color.lerp(
        onSuccessContainer,
        other.onSuccessContainer,
        t,
      )!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      onSecondary: Color.lerp(onSecondary, other.onSecondary, t)!,
      onSurface: Color.lerp(onSurface, other.onSurface, t)!,
      onSurfaceVariant: Color.lerp(
        onSurfaceVariant,
        other.onSurfaceVariant,
        t,
      )!,
      onError: Color.lerp(onError, other.onError, t)!,
      outline: Color.lerp(outline, other.outline, t)!,
      outlineVariant: Color.lerp(outlineVariant, other.outlineVariant, t)!,
      scrim: Color.lerp(scrim, other.scrim, t)!,
      disabled: Color.lerp(disabled, other.disabled, t)!,
      splashColor: Color.lerp(splashColor, other.splashColor, t)!,
      highlightColor: Color.lerp(highlightColor, other.highlightColor, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      warningContainer: Color.lerp(
        warningContainer,
        other.warningContainer,
        t,
      )!,
      onWarningContainer: Color.lerp(
        onWarningContainer,
        other.onWarningContainer,
        t,
      )!,
      onWarning: Color.lerp(onWarning, other.onWarning, t)!,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t)!,
      info: Color.lerp(info, other.info, t)!,
      onInfo: Color.lerp(onInfo, other.onInfo, t)!,
      infoContainer: Color.lerp(infoContainer, other.infoContainer, t)!,
      onInfoContainer: Color.lerp(onInfoContainer, other.onInfoContainer, t)!,
    );
  }
}

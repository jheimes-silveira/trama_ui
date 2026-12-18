# Guia de Tokens e Tema Ajustável — `trama_ui` (v0.3.0)

Este guia documenta todos os tokens reais expostos por `TrTheme` e `TrTokens`, e mostra como configurar temas **Light** e **Dark** ajustáveis (por exemplo, reproduzindo a estética SaaS de alta densidade da referência Dehut ou adaptando para qualquer identidade white-label) **sem alterar nenhuma tela**.

---

## 1. Regra de Ouro: Tema Corrente Sempre Dinâmico (`TrTheme.of(context)`)

Como projetos Flutter com `trama_ui` frequentemente possuem um **`TrTheme` personalizado** (white-label, densidade compacta ou confortável, raios de borda próprios, paleta própria, Light/Dark):

- **OBRIGATÓRIO em toda tela e widget:** Leia sempre `final theme = TrTheme.of(context);` e consuma `theme.colors.*`, `theme.spacing.*`, `theme.borderRadius.*`, `theme.typography.*`, `theme.shadows.*` e `theme.borderWidth`.
- **EVITE `TrTokens.*` em telas:** `TrTokens.space*`, `TrTokens.radius*`, `TrTokens.color*`, `TrTokens.text*` e `TrTokens.shadow*` são constantes estáticas vinculadas aos valores de fábrica — usá-las em telas **quebra a dinamicidade do tema corrente** quando o projeto personaliza espaçamentos, bordas ou cores no `TrTheme`.
- **Única exceção para constantes estáticas:** Breakpoints responsivos (`TrBreakpoints.mobile`, `TrBreakpoints.tablet`, `TrBreakpoints.desktop`).
- **Não sobrescreva o tema existente:** Se o projeto host já configura `TrTheme.light(...)` / `TrTheme.dark(...)`, as telas devem apenas consumir o tema corrente via tokens semânticos, nunca redefinir o tema.

---

## 2. Catálogo Completo de Tokens Reais

### 2.1. `TrColors` (`TrTheme.of(context).colors`)
| Grupo | Tokens Disponíveis | Papel Semântico |
|---|---|---|
| **Marca / Acento** | `primary`, `onPrimary`, `primaryContainer`, `onPrimaryContainer` | CTA principal, anel de foco, item ativo na sidebar, badges de destaque |
| **Secundária** | `secondary`, `onSecondary`, `secondaryContainer`, `onSecondaryContainer` | Ações secundárias, chips e containers de apoio |
| **Terciária** | `tertiary`, `onTertiary`, `tertiaryContainer`, `onTertiaryContainer` | Acentos complementares (ex.: destaque de IA, gráficos, tags) |
| **Superfícies** | `background`, `surface`, `surfaceVariant`, `surfaceContainerHighest`, `backgroundColor`, `foregroundColor` | Canvas da página (`background`), cards/modais/inputs (`surface`), sidebar/headers (`surfaceVariant`), hover/relevo (`surfaceContainerHighest`) |
| **Texto & Ícones** | `onSurface`, `onSurfaceVariant`, `disabled` | Texto primário (`onSurface`), subtítulos/placeholders/ícones inativos (`onSurfaceVariant`), estado desabilitado (`disabled`) |
| **Inverso** | `inverseSurface`, `onInverseSurface`, `inversePrimary` | Tooltips escuros no modo claro, snackbars de alto contraste |
| **Bordas & Overlays** | `outline`, `outlineVariant`, `scrim`, `highlightColor`, `splashColor` | Bordas de inputs/outline (`outline`), bordas sutis de cards/divisores (`outlineVariant`), backdrop de modais (`scrim`) |
| **Semântica** | `success`, `successContainer`, `onSuccessContainer` · `warning`, `onWarning`, `warningContainer`, `onWarningContainer` · `error`, `onError`, `errorContainer`, `onErrorContainer` | Feedback de sucesso, alerta/pausa e erro/ação destrutiva |

### 2.2. `TrSpacing` (`TrTheme.of(context).spacing`)
> **Importante:** A coluna "Default de fábrica" mostra apenas os valores de `TrSpacing.regular()`. Se o projeto personalizou o `TrTheme`, os valores reais virão dinamicamente do tema ativo — escolha sempre pelo **papel semântico do token**.

| Token (`theme.spacing.*`) | Default de fábrica (`TrSpacing.regular()`) | Papel Semântico (Onde Aplicar) |
|---|---|---|
| `xxs` | `4.0` | Entre label e input, micro-gaps em badges/menus |
| `xs` | `8.0` | Entre botões irmãos, ícone + texto, gap entre itens de sidebar |
| `sm` | `12.0` | Padding de KPI cards, gap entre campos de formulário |
| `md` | `16.0` | Padding lateral de página, padding interno de `TrCard`, gap entre cards |
| `lg` | `24.0` | Separação entre seções da página, padding interno de `TrDialog`/`TrSheet` |
| `xl` | `32.0` | Respiro em telas de login, empty states de página inteira |
| `xxl` | `48.0` | Separação estrutural ampla |
| `xxxl` | `56.0` | Altura de barras maiores / respiro de seção |
| `xxxxl` | `64.0` | Margens hero / desktop amplo |

### 2.3. `TrBorderRadius` (`TrTheme.of(context).borderRadius`)
> **Importante:** Assim como `spacing`, o raio efetivo é dinâmico conforme o `TrTheme` corrente do projeto. Use sempre `theme.borderRadius.*` (nunca `BorderRadius.circular(...)` hardcoded nem `TrTokens.radius*` em telas).

| Token (`theme.borderRadius.*`) | Default de fábrica (`TrBorderRadius.regular()`) | Papel Semântico (Onde Aplicar) |
|---|---|---|
| `zero` | `0px` | Tabelas full-bleed, divisores |
| `xs` | `4px` | Inputs, botões e itens de menu em temas compactos/técnicos |
| `sm` | `8px` | Botões, inputs e cards compactos |
| `md` | `12px` | Cards padrão, containers de seção, popovers |
| `lg` | `16px` | `TrDialog`, `TrSheet`, banners de destaque |
| `xl` | `24px` | Modais grandes ou containers hero |
| `full` | Circular (`9999px`) | `TrAvatar`, `TrBadge` pílula, dots de status |
| Extensions | `onlyTop`, `onlyBottom` | Bottom sheets (`onlyTop`) e headers acoplados |

### 2.4. `TrTypography` (`TrTheme.of(context).typography`)
- **Display:** `displayLarge`, `displayMedium` (marketing / hero de impacto)
- **Headline:** `headlineLarge`, `headlineMedium`, `headlineSmall` (títulos hero, login, empty states de página)
- **Title:** `titleLarge` (H1 da Topbar), `titleMedium` (título de modal/seção), `titleSmall` (título de card/widget)
- **Body:** `bodyLarge` (leitura longa), `bodyMedium` (padrão de corpo, inputs, tabela, sidebar), `bodySmall` (subtítulos, descrições, metadados)
- **Label:** `labelLarge` (botões), `labelMedium` (labels de formulário, headers de tabela), `labelSmall` (badges, atalhos `Ctrl+K`, títulos de grupo em UPPERCASE)

### 2.5. `TrShadows` (`TrTheme.of(context).shadows`)
- `none`: Cards planos com borda `outlineVariant`, fundo de tela, botões flat.
- `sm`: Cards que precisam de leve destaque sobre o canvas.
- `md`: `TrPopover`, `TrPopoverMenu`, `TrContextMenu`, toolbars flutuantes.
- `lg`: `TrDialog`, `TrSheet`, `TrToast`.

### 2.6. `TrBreakpoints` (estático)
- `TrBreakpoints.mobile` (`< 600px`) → `TrBreakpoints.isMobile(width)`
- `TrBreakpoints.tablet` (`600px – 900px`) → `TrBreakpoints.isTablet(width)`
- `TrBreakpoints.desktop` (`> 900px`) → `TrBreakpoints.isDesktop(width)`
- `TrBreakpoints.getDeviceType(width)` → `TrDeviceType`

---

## 3. Receita Opcional de Tema (Somente para Projetos Novos sem Tema Próprio)

> **Atenção:** Se o projeto já possui um `TrTheme` configurado, **use o tema corrente do projeto** (não substitua). O exemplo abaixo serve apenas como ponto de partida opcional para projetos greenfield que desejam criar um `TrTheme.light(...)` / `TrTheme.dark(...)` ajustável (ex.: estética SaaS de alta densidade ou white-label):

```dart
import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Exemplo de preset ajustável inspirado em SaaS de alta densidade.
/// Para trocar a identidade visual (white-label), altere apenas as cores,
/// fontFamily e escalas aqui — nenhuma tela precisa ser editada.
class AppTheme {
  static ThemeData light({
    Color brandPrimary = const Color(0xFF00FFFF),
    Color brandOnPrimary = const Color(0xFF000000),
    String fontFamily = 'Instrument Sans',
  }) {
    final baseColors = TrColors.light();
    return TrTheme.light(
      fontFamily: fontFamily,
      borderWidth: 1.0,
      colors: baseColors.copyWith(
        primary: brandPrimary,
        onPrimary: brandOnPrimary,
        primaryContainer: brandPrimary.withValues(alpha: 0.12),
        onPrimaryContainer: const Color(0xFF008B8B),
        background: const Color(0xFFF6F8FA),
        surface: const Color(0xFFFFFFFF),
        surfaceVariant: const Color(0xFFFAFAFA),
        onSurface: const Color(0xFF1C1C1C),
        onSurfaceVariant: const Color(0xFF666666),
        outline: const Color(0xFFD5DDD8),
        outlineVariant: const Color(0xFFE8EDEA),
        error: const Color(0xFFD32F2F),
        onError: const Color(0xFFFFFFFF),
      ),
      // Raios mais geométricos/técnicos (ajustável conforme a marca):
      borderRadius: TrBorderRadius.regular().copyWith(
        xs: BorderRadius.circular(4),
        sm: BorderRadius.circular(6),
        md: BorderRadius.circular(8),
        lg: BorderRadius.circular(14),
      ),
      spacing: TrSpacing.regular(),
      shadows: TrShadows.regular(),
    );
  }

  static ThemeData dark({
    Color brandPrimary = const Color(0xFF00FFFF),
    Color brandOnPrimary = const Color(0xFF000000),
    String fontFamily = 'Instrument Sans',
  }) {
    final baseColors = TrColors.dark();
    return TrTheme.dark(
      fontFamily: fontFamily,
      borderWidth: 1.0,
      colors: baseColors.copyWith(
        primary: brandPrimary,
        onPrimary: brandOnPrimary,
        primaryContainer: brandPrimary.withValues(alpha: 0.14),
        onPrimaryContainer: brandPrimary,
        background: const Color(0xFF121418),
        surface: const Color(0xFF1B1D22),
        surfaceVariant: const Color(0xFF16181D),
        surfaceContainerHighest: const Color(0xFF212329),
        onSurface: const Color(0xFFFFFFFF),
        onSurfaceVariant: const Color(0xFFA0A6B1),
        outline: const Color(0x24FFFFFF),
        outlineVariant: const Color(0x14FFFFFF),
        error: const Color(0xFFEF5350),
        onError: const Color(0xFFFFFFFF),
      ),
      borderRadius: TrBorderRadius.regular().copyWith(
        xs: BorderRadius.circular(4),
        sm: BorderRadius.circular(6),
        md: BorderRadius.circular(8),
        lg: BorderRadius.circular(14),
      ),
      spacing: TrSpacing.regular(),
      shadows: TrShadows.regular(),
    );
  }
}
```

### Integração na Raiz do App (`MaterialApp`)
- Registre `TrLocalizationsDelegate()` em `localizationsDelegates` (suporte nativo `pt_BR` e `en`).
- Envolva a raiz com `TrToaster` (configurando `TrToastStyle` com alinhamento `Alignment.topRight` no desktop para `showTrToast` estilo Sonner) e `TrSidebarShortcuts` (para atalhos `Ctrl+K` / `Ctrl+J`).
- Configure `theme: AppTheme.light()`, `darkTheme: AppTheme.dark()` e `themeMode`.

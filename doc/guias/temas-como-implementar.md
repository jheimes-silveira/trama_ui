# Como Implementar Temas Customizados e White-Label

Este guia ensina como criar temas com identidade própria no `trama_ui` — seja para aplicar a marca da sua empresa, oferecer temas selecionáveis pelo usuário ou construir aplicativos **white-label** com múltiplos clientes.

![Anatomia de um tema no Trama UI](../img/guia_temas_anatomia.jpg)

---

## 1. O que você pode personalizar em um tema

Ao chamar `TrTheme.light(...)` ou `TrTheme.dark(...)`, você pode sobrescrever apenas as dimensões que desejar. O restante mantém os padrões acessíveis da biblioteca:

| Dimensão | O que transforma nos componentes |
| :--- | :--- |
| **`colors`** | Paleta semântica completa (`primary`, `secondary`, `surface`, `outline`, `error`, `success`, `warning` e pares `on*`). |
| **`borderRadius`** | Curvatura de botões, cards, inputs, badges, alertas, diálogos, sheets, menus e tabelas (de cantos retos `0px` a pílulas suaves). |
| **`spacing`** | Densidade e respiro interno/externo (de dashboards compactos a layouts arejados). |
| **`typography` + `fontFamily`** | Escala tipográfica, pesos e família de fonte propagados para todo o `ThemeData` e widgets `Tr*`. |
| **`shadows`** | Elevação de cards, popovers, modais e menus (suave, difusa, dura ou plana). |
| **`borderWidth`** | Espessura global de bordas (`0.0` até contornos marcantes como `2.0`), herdada automaticamente pelos `Tr*Style.inherit(theme)`. |
| **`schedulerTheme`** | Tema dedicado do `TrScheduler` (grade, indicador de hoje/agora, blocos de evento e alturas). |
| **`jsonViewTheme`** | Tema dedicado do `TrJsonView` (fundos, cores de sintaxe, erros/busca e métricas do editor). |

---

## 2. Criando um tema com identidade própria

Veja como criar um tema editorial de alto contraste, com cantos retos, sombras duras e fonte própria:

```dart
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

final editorialLightTheme = TrTheme.light(
  colors: TrColors.light().copyWith(
    primary: const Color(0xFFB91C1C),
    secondary: const Color(0xFF111111),
    surface: const Color(0xFFFFFFFF),
  ),
  borderRadius: const TrBorderRadius(
    zero: BorderRadius.zero,
    xs: BorderRadius.zero,
    sm: BorderRadius.zero,
    md: BorderRadius.zero,
    lg: BorderRadius.zero,
    xl: BorderRadius.zero,
    full: BorderRadius.zero,
  ),
  spacing: TrSpacing.regular().copyWith(md: 18, lg: 26),
  shadows: const TrShadows(
    none: BoxShadow(color: Colors.transparent),
    sm: BoxShadow(color: Color(0xFF111111), blurRadius: 0, offset: Offset(2, 2)),
    md: BoxShadow(color: Color(0xFF111111), blurRadius: 0, offset: Offset(4, 4)),
    lg: BoxShadow(color: Color(0xFF111111), blurRadius: 0, offset: Offset(6, 6)),
  ),
  borderWidth: 2.0,
  fontFamily: 'Space Grotesk',
);
```

---

## 3. Implementando múltiplos temas em tempo real (White-Label)

Para permitir a troca instantânea de temas em execução (com `ValueNotifier`, `Provider`, `Riverpod` ou `Bloc`), mapeie seus presets e injete o par ativo no `MaterialApp`:

```dart
final themes = <String, ({ThemeData light, ThemeData dark})>{
  'padrao': (light: TrTheme.light(), dark: TrTheme.dark()),
  'editorial': (light: editorialLightTheme, dark: editorialDarkTheme),
};

// No seu widget raiz:
final active = themes[selectedThemeKey]!;

MaterialApp(
  theme: active.light,
  darkTheme: active.dark,
  themeMode: currentThemeMode,
  home: const HomePage(),
);
```

Quando `selectedThemeKey` muda, **toda a interface** se transforma com animação suave (`TrTheme.lerp`), sem condicionais espalhadas pelas telas.

---

## 4. Personalizando sub-temas especializados (`TrScheduler` e `TrJsonView`)

`TrTheme.light()` e `TrTheme.dark()` já registram automaticamente `TrSchedulerTheme` e `TrJsonViewTheme` derivados dos tokens principais. Se quiser customizá-los no tema global:

```dart
MaterialApp(
  theme: TrTheme.light(
    schedulerTheme: TrSchedulerTheme.fromTrTheme(baseTheme).copyWith(
      hourHeight: 64,
      style: TrSchedulerStyle.inherit(baseTheme).copyWith(
        eventBorderRadius: BorderRadius.circular(12),
      ),
    ),
    jsonViewTheme: TrJsonViewTheme.fromTrTheme(baseTheme).copyWith(
      style: TrJsonViewStyle.inherit(baseTheme).copyWith(
        fontSize: 14,
        rowHeight: 36,
      ),
    ),
  ),
);
```

---

## 5. Boas práticas de acessibilidade

- Mantenha contraste mínimo **WCAG 2.1 AA** (4.5:1 para texto normal, 3:1 para texto grande e componentes de UI) entre cores de fundo (`surface`, `primary`) e seus pares `on*` (`onSurface`, `onPrimary`).
- Teste sempre seu tema nos modos **claro** e **escuro**.
- Veja os 4 arquétipos de referência no app de exemplo (`example/lib/theme/catalog_theme_preset.dart`).

---

## Veja também

- 🎨 [Como usar temas no dia a dia](temas-como-usar.md)
- 🚀 [Ver os 4 temas ao vivo na Demo](https://trama-ui-demo.web.app)
- ⬅️ [Voltar ao README principal](../../README.md)

# Changelog

Todas as alterações relevantes neste projeto serão documentadas neste arquivo.

O formato segue o padrão [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/),
e este projeto adere ao [Versionamento Semântico](https://semver.org/lang/pt-BR/).

## 0.1.1

### Adicionado
- **Customização completa de temas em `TrTheme`**: `TrTheme.light(...)` e `TrTheme.dark(...)` agora aceitam sobrescritas opcionais para `colors`, `typography`, `spacing`, `borderRadius`, `shadows`, `borderWidth`, `fontFamily` e `extensions` extras, mantendo 100% de retrocompatibilidade com chamadas sem argumentos.
- **Token `TrTheme.borderWidth`**: espessura padrão de borda configurável por tema (default `1.0`, com suporte a `0.0` sem hairline, `copyWith` e interpolação em `lerp`).
- **Seletor multi-temas no catálogo (`example/`)**: botão dedicado no AppBar do menu principal com 4 arquétipos visuais contrastantes (*Trama Padrão*, *Corporativo*, *Orgânico* e *Editorial*), cada um em modo claro e escuro (8 variações validadas em contraste WCAG 2.1 AA), com sincronização integral no Storybook e persistência local da escolha.

### Melhorado
- **Aderência total dos componentes ao tema**: propagação de `theme.borderWidth` nas factories `Tr*Style.inherit(theme)` e substituição de raios de borda e cores literais hardcoded nos componentes públicos ativos por tokens dinâmicos de `TrTheme.of(context)`.

## 0.1.0

- Lançamento inicial do pacote `trama_ui`.
- Sistema de tokens de design (`TrTokens`, `TrColors`, `TrSpacing`, `TrBorderRadius`, `TrTypography`, `TrShadows`, `TrBreakpoints`) com suporte a temas claro e escuro via `TrTheme` (`ThemeExtension`).
- Sistema de iconografia (`TrIcon`, `TrIcons`, `TrIconButton`, `TrIconData`).
- Localização integrada em português e inglês (`TrLocalizations`).
- Catálogo completo com mais de 50 componentes acessíveis nas categorias de Fundação, Layout, Feedback, Sobreposições (Overlays), Tiles, Apresentação de Dados, Formulários e Navegação.
- Aplicativo de exemplo e catálogo interativo em `example/`.

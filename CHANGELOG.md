# Changelog

Todas as alterações relevantes neste projeto serão documentadas neste arquivo.

O formato segue o padrão [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/),
e este projeto adere ao [Versionamento Semântico](https://semver.org/lang/pt-BR/).

## 0.3.4 - 2026-12-18

### Alterado
- **Exemplo / Storybook**: atualização para `storybook_ds ^1.5.0`, com o tema do `material_ui` repassado intacto ao Storybook (`ThemeData` nativo da nova API), preservando cores, tipografia e extensões do Design System.

## 0.3.3 - 2026-12-18

### Corrigido
- **README**: links de idioma (`README.md` ↔ `README_pt_BR.md`) convertidos para URLs absolutas do GitHub, garantindo que o link "Português (pt-BR)" fique clicável no pub.dev (que descarta links relativos).

## 0.3.2 - 2026-12-18

### Alterado
- **README internacionalizado**: `README.md` em inglês (principal para o pub.dev) e versão em português em `README_pt_BR.md`, com links cruzados entre os arquivos.
- **`pubspec.yaml`**: descrição do pacote traduzida para inglês, melhorando a descoberta e apresentação no pub.dev.

## 0.3.1 - 2026-12-18

### Adicionado
- **`TrGridView`**: nova grade com layout mosaic, colunas/linhas configuráveis e renderização lazy em slivers (`RenderSliverMosaic`).
- **`TrTable`**: tabela de exibição leve e responsiva (modo cards ou scroll), sem ordenação/seleção/paginação.
- **Documentação em 5 abas no catálogo (`example/`)**: páginas de componentes padronizadas no novo layout com abas de Visão Geral, Variantes, Código, Acessibilidade e Storybook, além de novos guias em `doc/guias/`.

### Alterado
- **`TrJsonView`**: delegação para o pacote publicado `trama_json_view` (dependência hosted `^0.1.0`), com adaptador de tema `trJsonViewThemeFromTrTheme`/`trJsonViewStyleFromTrTheme`.
- **Tokens de cores (`TrTokens`)**: alinhados aos valores WCAG AA do tema claro (`colorPrimary`, `colorSecondary`, `colorTertiary`).
- **Ajustes de layout e tema** em `TrDataTable`, `TrTimeline`, `TrScaffold`, `TrSidebar`, `TrTopSnackbar`, `TrSkeleton`, `TrRefreshIndicator`, `TrCarouselSlider` e demais componentes.

### Corrigido
- **`TrSidebar`**: rótulo semântico do gatilho de busca (`Buscar`) alinhado aos testes de acessibilidade e prevenção de overflow do cabeçalho de grupo durante a animação de expandir/recolher.
- **Testes**: atualizados para a nova estrutura de páginas do example, cor do token primário e foco/labels do sidebar; `flutter analyze` limpo.

## 0.3.0

### Adicionado
- **`TrSidebar` — navegação multinível, API genérica e mobile autônomo**:
  - Suporte a subníveis (`TrSidebarItem.subGroups`) com dois modos de apresentação no desktop/web via `TrSidebarSubMenuMode`: painel secundário externo recolhível (`panel`, `220px` ↔ `56px` mantendo os ícones com tooltip) e sublista interna indentada (`inline`).
  - API genérica de CTA destacado (`TrSidebarAction` em `primaryAction`) e rótulos configuráveis para internacionalização (`TrSidebarLabels` em `labels`).
  - Controle programático de subpainel e drill-down no `TrSidebarController` (`subPanelExpanded`, `toggleSubPanel()`, `setSubPanelExpanded()`, `drawerItemId`, `drillIntoItem()`).
  - Paleta de busca (`TrSidebarCatalog.derive`/`filter` indexando níveis e subníveis), atalhos globais via `TrSidebarShortcuts` (`Ctrl+K`, `Ctrl+J`, `Escape`), botão integrado de recolher/expandir (`showCollapseButton`), barra compacta de utilitários (`compactUtilities`) e menu de perfil flutuante via `TrPortal` (funcional tanto expandido quanto recolhido).
  - Apresentação mobile autônoma abaixo de `mobileBreakpoint`: barra inferior flutuante em pílula com FAB circular separado, gesto de borda esquerda, gaveta de tela cheia com cards agrupados, drill-down em `subGroups` e respeito automático a `SafeArea` (`MediaQuery.paddingOf`).
- **`TrJsonView`**: novo componente de visualização interativa de JSON com expansão/recolhimento de nós e integração ao tema.
- **`TrScheduler`**: novo componente de agendamento/calendário integrado ao Design System.

### Melhorado
- **Fidelidade visual e usabilidade Web no `TrSidebar`**: estados de hover via `MouseRegion`, borda destacada no item ativo (`itemSelectedBorderColor`), espaçamentos refinados, scroll único no painel de submenu e largura recolhida unificada (`56px`) sem overflows durante animações.

## 0.2.1

### Corrigido
- **Suporte a Web, Windows e Linux no pub.dev**: declaradas as seis plataformas (`android`, `ios`, `linux`, `macos`, `web`, `windows`) no `pubspec.yaml`. Antes, a etiqueta de plataforma parava em Android/iOS/macOS porque a análise do pana encontrava o `webview_flutter` (sem implementação para Web/Windows/Linux) no grafo de imports do pacote.
- **`TrProductDescriptionWebView` funcional na Web**: registro da implementação `webview_flutter_web` (iframe) por meio de import condicional (`dart.library.ui_web`), com nova dependência direta `webview_flutter_web`. No navegador, a URL base do HTML é ignorada (limitação dessa implementação) e imagens/links relativos devem usar URLs absolutas.
- **Fallback no Windows e no Linux**: como o `webview_flutter` também não tem implementação para desktop, o componente passa a renderizar a descrição com o renderer interno `TrHtmlText` nessas plataformas, em vez de montar um WebView sem implementação.

## 0.2.0

### Alterado
- **Elevação de requisitos e dependências**: SDK para Dart `^3.13.0` / Flutter `>=3.47.0`, com atualização de todas as dependências para suas majors atuais — incluindo `material_ui`/`cupertino_ui` (Material e Cupertino modulares a partir do Flutter 3.47), `flutter_appbar` 1.11 com `flutter_nested_scroll`, `file_picker` 13 e `syncfusion_flutter_pdfviewer` 35.
- **Migração para imports modulares**: código interno e exemplos migrados de `package:flutter/material.dart`/`package:flutter/cupertino.dart` (deprecados no Flutter 3.47) para `material_ui`/`cupertino_ui`.
- **`TrFilePicker`**: adaptado à API do `file_picker` 13 (`List<PlatformFile>` e `readAsBytes()`); seleção por clique/toque mantida.
- **`TrSideMenu`**: renderização dos itens feita internamente com widgets do `material_ui`, sem o widget `SideMenu` do `easy_sidemenu` (que depende do `Material` do SDK); tipos públicos (`SideMenuController`, `SideMenuItem`) preservados.
- **`TrCard`**: conteúdo envolvido em `Material` transparente para que `ListTile`/`InkWell` filhos pintem fundo e ink splashes corretamente sobre a superfície do card.

### Removido
- **Drag-and-drop do `TrFilePicker`**: removido por incompatibilidade das versões atuais de `syncfusion_flutter_pdfviewer`/`file_picker` com `super_drag_and_drop`/`desktop_drop`.
- **`flutter_html`**: removido por incompatibilidade com `html 0.15.7+` (a remoção de `matches(Element, String)` interno). O `TrHtmlText` passou a usar um renderer interno sobre `package:html` para um subconjunto de HTML (parágrafos, ênfase, listas, títulos, citações, blocos de código, links estilizados e imagens), mantendo as APIs auxiliares (`trHtmlDecodeEntities`, `trHtmlLooksLikeHtml`, `trHtmlResolveMarkupSource`, `trHtmlStripTags`).
- **Dependências diretas não utilizadas**: `cupertino_icons`, `flutter_screenutil`, `image_picker`, `path_provider`, `pdf`, `pdfx` e `web`.

### Notas de migração
- Requer Dart `^3.13.0` e Flutter `>=3.47.0`.
- Substitua imports de `package:flutter/material.dart` por `package:material_ui/material_ui.dart` e de `package:flutter/cupertino.dart` por `package:cupertino_ui/cupertino_ui.dart`.
- Não há mais exportação de `flutter_html` pelo barrel do pacote; quem dependia desses tipos deve migrá-los para o renderer interno do `TrHtmlText`.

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

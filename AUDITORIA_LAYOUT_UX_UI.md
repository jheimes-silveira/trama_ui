# Auditoria de Layout, UX/UI, Acessibilidade e Design System — `trama_ui`

> **Escopo desta etapa**: Auditoria completa (somente leitura) da biblioteca `trama_ui` (`lib/src/`) e do aplicativo de documentação/catálogo (`example/lib/`). Nenhum arquivo de código-fonte, tema, token, rota, texto ou configuração foi alterado.

---

## 1. Resumo executivo

### Visão geral do estado atual do layout
O projeto `trama_ui` possui uma base arquitetural sólida e madura: um Design System completo em Flutter (`lib/src/tokens/`, `lib/src/theme/`, `lib/src/components/`) acompanhado por um catálogo interativo (`example/lib/`) com suporte a múltiplos presets de tema ao vivo (claro e escuro), busca global (`Ctrl+K`), roteamento sincronizado por URL (`GoRouter` + `?tab=`) e uma arquitetura fechada de documentação em 5 abas (`ComponentDocumentationPage`).

Contudo, a auditoria revelou lacunas importantes de **ergonomia Mobile**, **aproveitamento de espaço em telas Web largas**, **contraste WCAG AA em tokens de cor e badges**, **consistência de escala tipográfica/espaçamento** e **dogfooding parcial** (o próprio catálogo usa widgets Material nativos em pontos críticos onde o DS já oferece equivalentes).

### Principais forças
- **Arquitetura de tokens tipada via `ThemeExtension`**: `TrColors`, `TrTypography`, `TrSpacing`, `TrBorderRadius` e `TrShadows` com `copyWith` e `lerp` prontos para white-label e transições suaves.
- **Template fechado de documentação**: `ComponentDocumentationPage` garante consistência estrutural (Visão Geral, Variantes, Código, Acessibilidade e Storybook) entre dezenas de componentes.
- **Multi-tema ao vivo**: `CatalogThemeController` + `ThemeSelectorButton` permitem validar Light/Dark e presets de marca em tempo real.
- **Atalho de teclado global**: `Ctrl+K` / `Cmd+K` no `DocumentationShellPage` agiliza a descoberta de componentes no Web.

### Principais riscos de UX/UI
1. **Contraste insuficiente (WCAG AA)** em tokens semânticos (`primary`, `secondary`, `error`, `success`, `tertiary` sobre texto branco no tema claro) e em badges com `Colors.white` hardcoded (`DoAndDontList`), agravado no tema escuro (`#4ADE80` + branco = 1.82:1).
2. **Áreas tocáveis abaixo de 44×44px no Mobile**: itens da sidebar/drawer (~28–30px de altura), campo de busca (36px), botão de limpar busca (22×22px) e botão seletor de tema (36px).
3. **Header sem `SafeArea` e com hierarquia invertida no Mobile**: `height: 52` sem proteção de status bar/notch e controles globais empilhados à esquerda espremendo o título/breadcrumb em 360px.
4. **Ausência de largura máxima (`maxWidth`) no conteúdo Web**: páginas de documentação se esticam até 1660px em monitores 1920px, gerando linhas de leitura excessivamente longas (>180 caracteres).
5. **Tabelas de API forçando scroll horizontal no Mobile**: `DocumentationConstructorTable` e `DocumentationParameterTable` configuram `TrTableResponsive.scroll` em vez de modo cards, contradizendo a própria documentação.
6. **Tipografia sem `height` (line-height) definido**: todos os 14 estilos em `TrTypography.regular()` omitem `height`, causando variações de ritmo vertical entre Web, Android e iOS.

### Notas gerais (0 a 10)

| Dimensão | Nota | Justificativa |
| :--- | :---: | :--- |
| **Web** | **7.2 / 10** | Boa estrutura de shell com sidebar colapsável, busca `Ctrl+K` e 5 abas; perde pontos pela ausência de `maxWidth` em telas 1440/1920px, header com ordem de controles não convencional e falta de foco visível no campo de busca da sidebar. |
| **Mobile** | **5.5 / 10** | Drawer responsivo funciona, mas há múltiplos pontos críticos: header sem `SafeArea`, alvos de toque de 22px a 36px, padding fixo de 24px em telas 360px, badge `Ctrl+K` exibido em mobile e tabelas de API com scroll horizontal forçado. |
| **Consistência visual** | **7.5 / 10** | Forte padronização nas páginas de documentação via `core/pages/`, mas enfraquecida por 258 ocorrências de cores hardcoded em `example/lib/`, 19 `fontSize` hardcoded em `lib/src/components/` e valores fora da escala 4/8 (`52`, `6`, `5`, `2`, `38`, `28`, `11`). |
| **Usabilidade** | **7.4 / 10** | Excelente organização de informação (5 abas, busca em tempo real, cenários reais); prejudicada por sobrecarga horizontal no header mobile, falta de estado de foco claro na busca e tabelas densas no mobile. |
| **Acessibilidade** | **6.0 / 10** | Boa base semântica (`Semantics`, `Tooltip`, `TrTappable`, suite `wcag_aa_components_test.dart`), porém comprometida por falhas reais de contraste WCAG AA em `TrColors` e `DoAndDontList`, ausência de `height` na tipografia, foco invisível na busca e alvos tocáveis pequenos. |
| **Design System** | **7.8 / 10** | Tokens bem estruturados e catálogo rico (>50 componentes), mas com lacunas importantes: `TrBorderRadius.lg` (24px) diverge da doc (16px), `TrBreakpoints.desktop` (1200) não é usado nos helpers, falta `TrShadows.dark()` e tokens `info`/`onSuccess`, além de dogfooding incompleto no catálogo. |

---

## 2. Escopo e método

### Telas, fluxos e componentes auditados
- **Tokens e Tema (`lib/src/tokens/`, `lib/src/theme/`)**: `tr_colors.dart`, `tr_typography.dart`, `tr_spacing.dart`, `tr_border_radius.dart`, `tr_shadows.dart`, `tr_breakpoints.dart`.
- **Shell e Navegação (`example/lib/`)**: `main.dart`, `shell_page.dart`, `presentation/widgets/documentation_sidebar.dart`, `presentation/widgets/theme_selector_button.dart`, `presentation/widgets/component_doc_tabs_scaffold.dart`.
- **Arquitetura de Documentação (`example/lib/core/pages/`, `example/lib/presentation/widgets/`)**: `component_documentation_page.dart`, `component_overview_tab.dart`, `documentation_api_table.dart`, `documentation_widgets.dart`, `do_and_dont_widgets.dart`.
- **Páginas de Introdução**: `presentation/pages/introduction/home_page.dart`.
- **Análise estática global**: varredura de cores hardcoded, `fontSize` hardcoded e `EdgeInsets` fora da escala 4/8 em `lib/src/components/` e `example/lib/`, além da execução de `test/accessibility/wcag_aa_components_test.dart`.

### O que foi analisado no código vs. o que não foi validado visualmente
- **Analisado no código e testes automatizados (fatos observados)**: estrutura de widgets, dimensões fixas, tokens de cor/tipografia/espaçamento/raios/sombras/breakpoints, cálculos matemáticos de contraste WCAG 2.1, hierarquia de foco/semântica e execução de `flutter test test/accessibility/wcag_aa_components_test.dart` (5 passaram, **1 falhou**: `CT-030: rotulos_e_foco_devolvido` em `wcag_aa_components_test.dart:318` — `Found 0 widgets with a semantics label named "Buscar"`).
- **Não validado visualmente nesta etapa**: não foram capturados screenshots interativos em navegador/emulador nos viewports **Mobile (360×800, 390×844)**, **Tablet (768×1024)** e **Web (1024, 1280, 1440, 1920)**. Todos os pontos que dependem de renderização real (ex.: overflow de texto com fonte ampliada 200%, comportamento de teclado virtual em iOS/Android, deslocamento de layout durante carregamento de fontes) estão sinalizados como **pendentes de validação visual**.

---

## 3. Inventário do layout atual

### Mapa de layout e padrões encontrados
- **Shell global (`DocumentationShellPage`)**:
  - Desktop (`width >= 900`): `Row` com `DocumentationSidebar` (260px) à esquerda + `Column` contendo header fixo (`height: 52`) e `Expanded(child: widget.child)`.
  - Compacto (`width < 900`): `Drawer(width: 280)` contendo `SafeArea` + `DocumentationSidebar`; header fixo (`height: 52`) no topo.
- **Páginas de componente (`ComponentDocumentationPage` -> `ComponentDocTabsScaffold`)**:
  - `TrScaffold` com `TabBar` horizontal rolável (5 abas: Visão Geral, Variantes, Código, Acessibilidade, Storybook) + `TabBarView` com `NeverScrollableScrollPhysics`.
  - Conteúdo interno envolto em `DocumentationPage` (`SingleChildScrollView` com `padding: EdgeInsets.all(ds.spacing.lg)` = 24px).
- **Páginas de introdução (`HomePage`)**:
  - Usa `DocumentationPage` com `ComponentSection`, banner pub.dev, `TrCard` (maxWidth 420), `TrLayoutGrid(minColumnWidth: 220)` e `NextStepCard`.

### Tokens existentes (`lib/src/tokens/`)
- **Espaçamento (`TrSpacing.regular()`)**: `xxs: 4`, `xs: 8`, `sm: 12`, `md: 16`, `lg: 24`, `xl: 32`, `xxl: 48`, `xxxl: 56`, `xxxxl: 64` (base 4/8 consistente).
- **Raios (`TrBorderRadius.regular()`)**: `zero: 0`, `xs: 4`, `sm: 8`, `md: 12`, `lg: 24` *(doc diz 16)*, `xl: 32` *(doc diz 24)*, `full: 100`.
- **Breakpoints (`TrBreakpoints`)**: `mobile: 600`, `tablet: 900`, `desktop: 1200` *(não usado nos métodos)*.
- **Tipografia (`TrTypography.regular()`)**: 14 estilos de `11px` (`labelSmall`) a `48px` (`displayLarge`), todos sem `height`.
- **Sombras (`TrShadows.regular()`)**: `none`, `sm`, `md`, `lg` (apenas modo claro).
- **Cores (`TrColors.light()` / `TrColors.dark()`)**: 40 tokens semânticos, sem `info`/`infoContainer`/`onInfo`/`onInfoContainer` e sem `onSuccess`.

### Inconsistências de padrão entre áreas
- `DocumentationShellPage` usa `screenWidth < 900` hardcoded em vez de `TrBreakpoints`.
- `DocumentationSidebar` usa `expandedWidth: 260`, enquanto o `Drawer` usa `width: 280`.
- `ComponentDocTabsScaffold` usa `TabBar` nativo do Material em vez de `TrTabs`.
- `_InlineSearchField` na sidebar usa `TextField` nativo em vez de `TrSearchField` / `TrTextField`.
- `ParamRow` (`documentation_widgets.dart`), `PropDefinition` (`do_and_dont_widgets.dart`) e `DocumentationParameterTable` (`documentation_api_table.dart`) representam conceitos sobrepostos de documentação de parâmetros.

---

## 4. Achados detalhados

### UX-001 — Contraste insuficiente (WCAG AA) em tokens de cor e badges `Do`/`Don't`
- **Severidade**: Crítica
- **Onde acontece**: `lib/src/tokens/tr_colors.dart` (linhas 50–90) e `example/lib/presentation/widgets/do_and_dont_widgets.dart` (linhas 47–73).
- **Evidência observada (fato)**:
  - Em `TrColors.light()`: `primary` (`#6366F1`) + `onPrimary` (`#FFFFFF`) = ~4.47:1; `secondary` (`#8B5CF6`) + `onSecondary` (`#FFFFFF`) = ~4.23:1; `error` (`#EF4444`) + `onError` (`#FFFFFF`) = ~3.76:1; `tertiary` (`#EC4899`) + `onTertiary` (`#FFFFFF`) = ~3.70:1; `success` (`#22C55E`) não possui `onSuccess`.
  - Em `DoAndDontList` (linha 69), o texto do badge usa `Colors.white` hardcoded sobre `ds.colors.success` (`#22C55E` light = 2.28:1; `#4ADE80` dark = **1.82:1**) e `ds.colors.error` (`#EF4444` light = 3.76:1; `#F87171` dark = 2.81:1).
- **Impacto no Web**: Texto de badges e botões com baixo contraste dificulta leitura para usuários com baixa visão ou monitores com brilho reduzido.
- **Impacto no Mobile**: Sob luz solar direta, badges `Do` verdes com texto branco tornam-se praticamente ilegíveis.
- **Princípio relacionado**: WCAG 2.1 SC 1.4.3 (Contraste Mínimo AA: ≥ 4.5:1 para texto normal, ≥ 3:1 para texto grande).
- **Recomendação exata**:
  1. Em `TrColors.light()`, ajustar tons base para atingir ≥ 4.5:1 com `#FFFFFF`: `primary: #4F46E5` (Indigo 600, 6.29:1), `secondary: #7C3AED` (Violet 600, 5.70:1), `error: #DC2626` (Red 600, 4.83:1), `success: #15803D` (Green 700, 5.14:1), `tertiary: #BE185D` (Pink 700, 6.17:1), e adicionar `onSuccess` + família `info`.
  2. Em `do_and_dont_widgets.dart` (linhas 57–73), substituir fundo `color` + `Colors.white` por `isDo ? ds.colors.successContainer : ds.colors.errorContainer` com texto `isDo ? ds.colors.onSuccessContainer : ds.colors.onErrorContainer` (contraste > 7:1 em light e dark).
- **Padrão/token**: `TrColors.successContainer` / `onSuccessContainer`, `errorContainer` / `onErrorContainer`, novos tokens `onSuccess` e `info*`.
- **Esforço estimado**: Baixo | **Risco da mudança**: Médio (altera paleta padrão do tema light).

---

### UX-002 — Header global sem `SafeArea` e com hierarquia invertida no Mobile
- **Severidade**: Crítica
- **Onde acontece**: `example/lib/shell_page.dart` (linhas 233–321).
- **Evidência observada (fato)**:
  - `_buildHeader` retorna `Container(height: 52, ...)` sem `SafeArea(bottom: false)`.
  - Todos os controles (`Menu`, `ThemeToggle`, `ThemeSelectorButton`) ficam agrupados à esquerda antes de `Trama UI / pageContext`.
- **Impacto no Web**: Ordem de controles foge da convenção de mercado (marca/contexto à esquerda, utilitários de tema à direita), aumentando carga cognitiva. Altura de 52px foge da grade 8px.
- **Impacto no Mobile**: Sem `SafeArea`, o header colide com a status bar / notch / Dynamic Island em iOS e Android. Em 360px de largura, os 3 botões à esquerda consomem ~150px antes mesmo do título começar, truncando severamente `Trama UI / Seção · Item`.
- **Princípio relacionado**: Heurística de Nielsen #4 (Consistência e padrões), Lei de Jakob, Apple HIG / Material 3 Safe Area.
- **Recomendação exata**:
  - Envolver o header em `SafeArea(bottom: false)`.
  - Padronizar altura para `56` (`ds.spacing.xxxl`) no Mobile e `56` ou `64` (`ds.spacing.xxxxl`) no Web.
  - Reordenar o `Row`: à esquerda `[MenuButton, SizedBox(xs), Expanded(Breadcrumb/Título)]`; à direita `[ThemeSelectorButton, SizedBox(xs), ThemeModeToggle]`.
- **Padrão/token**: `ds.spacing.xxxl` (56px), `ds.spacing.md` (16px).
- **Esforço estimado**: Baixo | **Risco da mudança**: Baixo.

---

### UX-003 — Alvos de toque abaixo do mínimo WCAG/Mobile na sidebar, busca e seletor de tema
- **Severidade**: Alta
- **Onde acontece**:
  - `example/lib/presentation/widgets/documentation_sidebar.dart` (linhas 208, 391, 427).
  - `example/lib/presentation/widgets/theme_selector_button.dart` (linha 64).
- **Evidência observada (fato)**:
  - Itens da sidebar usam `itemPadding: EdgeInsets.symmetric(horizontal: ds.spacing.sm, vertical: 6)` com `bodySmall` (12px) → altura total ~28–30px.
  - `_InlineSearchField` tem `height: 36`.
  - Botão de limpar busca (`_InlineSearchField`, linha 427) tem `padding: EdgeInsets.all(4)` + ícone `14px` → **22×22px**.
  - `ThemeSelectorButton` (linha 64) tem `height: 36`.
- **Impacto no Web**: Botão de limpar busca (22×22px) fica abaixo até do mínimo WCAG 2.5.8 AA (24×24px).
- **Impacto no Mobile**: Alto risco de toque errado (fat-finger error) no Drawer e no header em telas 360×800 e 390×844.
- **Princípio relacionado**: Lei de Fitts, WCAG 2.2 SC 2.5.8 (Target Size ≥ 24×24px AA; recomendado ≥ 44×44px / 48×48dp para touch).
- **Recomendação exata**:
  - Itens da sidebar: `itemPadding` vertical de `8` (`ds.spacing.xs`) no Web (altura mínima 36px) e `12` (`ds.spacing.sm`, altura mínima 44–48px) quando dentro do `Drawer` Mobile.
  - `_InlineSearchField`: altura `40` no Web e `44` no Mobile; botão limpar com `SizedBox(width: 36, height: 36)` (Web) ou `44×44` (Mobile) centralizando o ícone.
  - `ThemeSelectorButton`: altura mínima `40` no Web e `44` no Mobile.
- **Padrão/token**: Criar constante/token de densidade de toque (`kMinTouchTarget = 44.0` / `48.0`).
- **Esforço estimado**: Baixo | **Risco da mudança**: Baixo.

---

### UX-004 — Ausência de largura máxima (`maxWidth`) em `DocumentationPage` para telas Web largas
- **Severidade**: Alta
- **Onde acontece**: `example/lib/presentation/widgets/documentation_widgets.dart` (linhas 22–65).
- **Evidência observada (fato)**:
  - `DocumentationPage` renderiza `SingleChildScrollView(padding: EdgeInsets.all(ds.spacing.lg), child: Column(...))` sem `Center` + `ConstrainedBox(maxWidth: ...)`.
  - O padding horizontal é fixo em `24` (`ds.spacing.lg`) tanto em Mobile (360px) quanto em Web (1920px).
- **Impacto no Web**: Em 1440px e 1920px (com sidebar de 260px), parágrafos e accordions se esticam por 1180px–1660px, ultrapassando em muito a medida ideal de leitura (60–80 caracteres) e causando fadiga ocular.
- **Impacto no Mobile**: Padding de 24px em ambos os lados consome 48px (13,3%) de uma tela de 360px, reduzindo o espaço útil para 312px.
- **Princípio relacionado**: Legibilidade tipográfica (WCAG 1.4.8 — largura ≤ 80 caracteres), Gestalt (agrupamento e equilíbrio espacial).
- **Recomendação exata**:
  - Envolver o conteúdo de `DocumentationPage` em `Align(alignment: Alignment.topCenter, child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 1120), child: ...))`.
  - Usar padding responsivo: `ds.spacing.md` (16px) para `< TrBreakpoints.mobile`, `ds.spacing.lg` (24px) para tablet e `ds.spacing.xl` (32px) horizontal para desktop.
- **Padrão/token**: `TrBreakpoints.mobile` / `tablet`, `ds.spacing.md` / `lg` / `xl`.
- **Esforço estimado**: Baixo | **Risco da mudança**: Baixo (melhora imediata em todas as ~70 páginas do catálogo).

---

### UX-005 — Tabelas de API forçam rolagem horizontal no Mobile apesar da doc prometer modo cards
- **Severidade**: Alta
- **Onde acontece**: `example/lib/core/pages/widgets/documentation_api_table.dart` (linhas 9–10, 23, 81–83, 104).
- **Evidência observada (fato)**:
  - Os doc comments afirmam: *"em larguras compactas alterna automaticamente para o modo cards"*.
  - Porém `DocumentationConstructorTable` (linha 23) e `DocumentationParameterTable` (linha 104) passam `responsive: TrTableResponsive.scroll`.
  - A soma dos `minWidth` das 7 colunas de `DocumentationParameterTable` chega a ~872px.
- **Impacto no Web**: Em 1024px com sidebar aberta (área útil ~716px), já ocorre rolagem horizontal dentro da tabela de parâmetros.
- **Impacto no Mobile**: Em 360px e 390px, o usuário precisa arrastar horizontalmente 872px para ler nome, tipo e descrição de cada parâmetro, perdendo o contexto da primeira coluna.
- **Princípio relacionado**: Heurística de Nielsen #8 (Estética e design minimalista), responsividade Mobile-first.
- **Recomendação exata**: Alterar `responsive: TrTableResponsive.scroll` para o modo adaptativo de cards em larguras compactas (`TrTableResponsive.cards` ou `TrTableResponsive.auto`, conforme enum de `TrTable`).
- **Padrão/token**: `TrTable` + `TrBreakpoints`.
- **Esforço estimado**: Baixo | **Risco da mudança**: Baixo (requer validação visual em 360px e 768px).

---

### UX-006 — Tipografia do Design System sem `height` (line-height) definido
- **Severidade**: Alta
- **Onde acontece**: `lib/src/tokens/tr_typography.dart` (linhas 21–46).
- **Evidência observada (fato)**:
  - Nenhum dos 14 `TextStyle` em `TrTypography.regular()` especifica `height`.
  - `headlineSmall` (18px, `bold`) e `titleLarge` (18px, `w600`) compartilham o mesmo `fontSize` (18px), reduzindo distinção hierárquica.
- **Impacto no Web**: Renderização de altura de linha varia entre Chrome/Edge/Safari e sistemas operacionais; textos longos de documentação ficam visualmente apertados.
- **Impacto no Mobile**: Parágrafos densos em telas pequenas perdem escaneabilidade e ficam abaixo da recomendação WCAG 1.4.8 (`line-height >= 1.5`).
- **Princípio relacionado**: WCAG 2.1 SC 1.4.8 / 1.4.12 (Espaçamento de texto), hierarquia visual.
- **Recomendação exata**: Definir `height` explícito em todos os 14 estilos (ex.: Display `1.15`, Headline `1.25`, Title `1.33`, Body `1.5`, Label `1.33`) e diferenciar `headlineSmall` (`20px`) de `titleLarge` (`18px`).
- **Padrão/token**: `TrTypography.regular()`.
- **Esforço estimado**: Baixo | **Risco da mudança**: Médio (pode alterar altura de widgets em golden/widget tests).

---

### UX-007 — Campo de busca da sidebar sem indicação visual de foco e com badge `Ctrl+K` no Mobile
- **Severidade**: Média
- **Onde acontece**: `example/lib/presentation/widgets/documentation_sidebar.dart` (linhas 372–457).
- **Evidência observada (fato)**:
  - `_InlineSearchField` usa `TextField` nativo com `focusedBorder: InputBorder.none` dentro de um `Container` estático que não escuta `focusNode.hasFocus`.
  - O badge `Ctrl+K` (linhas 437–453) usa `fontSize: 10`, `EdgeInsets.symmetric(horizontal: 5, vertical: 2)` (fora da escala 4/8) e é exibido mesmo dentro do `Drawer` Mobile.
- **Impacto no Web**: Ao pressionar `Ctrl+K` ou navegar via `Tab`, não há anel/borda de foco visível no campo de busca (violação WCAG 2.4.7).
- **Impacto no Mobile**: Exibe atalho de teclado desktop (`Ctrl+K`) em celulares touch, gerando ruído visual.
- **Princípio relacionado**: WCAG 2.1 SC 2.4.7 (Focus Visible), consistência de plataforma, dogfooding do DS.
- **Recomendação exata**: Substituir `_InlineSearchField` por `TrSearchField` (ou aplicar `ListenableBuilder` no `focusNode` para alternar borda para `ds.colors.primary` com largura `2.0`), ocultar o badge `Ctrl+K` quando `isCompact == true` e usar `horizontal: ds.spacing.xxs` (4px) e `vertical: 2` → `ds.spacing.xxs` ou chip padrão.
- **Padrão/token**: `TrSearchField` / `TrFocusedOutline`.
- **Esforço estimado**: Baixo | **Risco da mudança**: Baixo.

---

### UX-008 — Inconsistências nos tokens `TrBorderRadius`, `TrBreakpoints` e `TrShadows`
- **Severidade**: Média
- **Onde acontece**:
  - `lib/src/tokens/tr_border_radius.dart` (linhas 25–35, 59–69).
  - `lib/src/tokens/tr_breakpoints.dart` (linhas 12–36).
  - `lib/src/tokens/tr_shadows.dart` (linhas 11–30).
- **Evidência observada (fato)**:
  - `TrBorderRadius.regular()` define `lg: 24` e `xl: 32`, mas os doc comments indicam `lg (16px)` e `xl (24px)`, pulando o valor `16px`.
  - `TrBreakpoints.desktop = 1200` nunca é utilizado: `isDesktop(width)` retorna `width >= tablet` (900px).
  - `TrShadows` só possui `TrShadows.regular()` com sombras escuras sutis (`0x14`–`0x26`), sem variante `TrShadows.dark()`.
- **Impacto no Web**: Breakpoint de 900px trata tablets landscape/janelas estreitas igual a monitores 1920px; sombras no dark mode quase não criam separação de elevação.
- **Impacto no Mobile**: Bottom sheets e cards que esperam `borderRadius.lg` (16px) recebem 24px, gerando aparência excessivamente arredondada.
- **Princípio relacionado**: Governança de Design System (fonte única de verdade entre código e documentação).
- **Recomendação exata**:
  1. Alinhar `TrBorderRadius.regular()` para `xs: 4, sm: 8, md: 12, lg: 16, xl: 24, full: 999` (ou adicionar `xxl: 32` se necessário).
  2. Em `TrBreakpoints`, adicionar `isLargeDesktop(width) => width >= desktop` (1200) e `wide = 1440`, e usar `TrBreakpoints` em `shell_page.dart` (eliminando `screenWidth < 900` hardcoded).
  3. Criar `TrShadows.dark()` com maior opacidade + suporte a borda de elevação sutil no tema escuro.
- **Padrão/token**: `TrBorderRadius`, `TrBreakpoints`, `TrShadows`.
- **Esforço estimado**: Baixo | **Risco da mudança**: Médio (afeta snapshots visuais de `lg`/`xl`).

---

### UX-009 — Largura fixa (`width: 80`) em `StateList` com risco de quebra/overflow
- **Severidade**: Média
- **Onde acontece**: `example/lib/presentation/widgets/do_and_dont_widgets.dart` (linha 342).
- **Evidência observada (fato)**:
  - `StateList` usa `Container(width: 80, ...)` para o badge do nome do estado dentro de uma `Row`.
- **Impacto no Web**: Nomes de estado mais longos (`indeterminate`, `loading`, `selected`) ou zoom de 200% quebram em múltiplas linhas dentro de 80px.
- **Impacto no Mobile**: Com fonte ampliada do sistema (`textScaler > 1.3`), o texto quebra de forma deselegante ou sofre overflow vertical/horizontal.
- **Princípio relacionado**: WCAG 2.1 SC 1.4.4 (Redimensionamento de texto até 200%).
- **Recomendação exata**: Substituir `width: 80` por `ConstrainedBox(constraints: const BoxConstraints(minWidth: 80, maxWidth: 140))` ou usar `Wrap` em viewports compactos.
- **Padrão/token**: `TrBadge` / `ConstrainedBox`.
- **Esforço estimado**: Baixo | **Risco da mudança**: Baixo.

---

### UX-010 — Dogfooding incompleto e valores hardcoded espalhados no catálogo e componentes
- **Severidade**: Média
- **Onde acontece**:
  - `example/lib/presentation/widgets/component_doc_tabs_scaffold.dart` (linha 216 — `TabBar` nativo).
  - `example/lib/presentation/widgets/documentation_sidebar.dart` (linha 403 — `TextField` nativo).
  - `example/lib/presentation/widgets/theme_selector_button.dart` (linhas 84, 98, 227, 271–287 — valores fora da escala 4/8: `6`, `2`, `38`, `28`, `11`).
  - Scan global: **258 ocorrências** de cores hardcoded em `example/lib/`, **14** cores e **19** `fontSize` hardcoded em `lib/src/components/`, **11** `EdgeInsets` fora da escala 4/8 em `lib/src/components/`.
- **Impacto no Web e Mobile**: Quebra de consistência ao alternar entre os 4 presets de tema e Light/Dark; dificulta manutenção e enfraquece o catálogo como vitrine viva do próprio DS.
- **Princípio relacionado**: Consistência de Design System, tokenização.
- **Recomendação exata**:
  1. Migrar `TabBar` em `component_doc_tabs_scaffold.dart` para `TrTabs` e `_InlineSearchField` para `TrSearchField`.
  2. Ajustar espaçamentos fora da escala em `theme_selector_button.dart` (`6` → `ds.spacing.xs` ou `ds.spacing.xxs`, `2` → `ds.spacing.xxs`, swatch `40×28` com dots `12×12`).
  3. Auditar e substituir gradualmente as 14 cores e 19 `fontSize` hardcoded em `lib/src/components/` por `TrColors` e `TrTypography`.
- **Padrão/token**: `TrTabs`, `TrSearchField`, `TrSpacing`, `TrColors`, `TrTypography`.
- **Esforço estimado**: Médio | **Risco da mudança**: Baixo.

---

### UX-011 — Ausência de verificação explícita de `MediaQuery.disableAnimationsOf(context)` em animações do catálogo
- **Severidade**: Baixa
- **Onde acontece**: `example/lib/shell_page.dart` e `example/lib/presentation/widgets/component_doc_tabs_scaffold.dart`.
- **Evidência observada (inferência + fato)**: O catálogo não consulta `MediaQuery.disableAnimationsOf(context)` para reduzir/suprimir transições de abas ou sidebar quando o usuário ativa "Reduzir movimento" no SO.
- **Impacto no Web e Mobile**: Usuários com sensibilidade vestibular podem sentir desconforto em trocas rápidas de abas e overlays.
- **Princípio relacionado**: WCAG 2.1 SC 2.3.3 (Animação a partir de interações).
- **Recomendação exata**: Respeitar `MediaQuery.disableAnimationsOf(context)` ajustando `animationDuration` para `Duration.zero` nas transições do shell e documentar o padrão nos componentes animados da `lib/`.
- **Padrão/token**: Token de duração de movimento (`TrMotion` / `TrDurations`, ainda inexistente no DS).
- **Esforço estimado**: Baixo | **Risco da mudança**: Baixo.

---

## 5. Auditoria específica Web

- **Uso do espaço em telas grandes (1280, 1440, 1920px)**:
  - A sidebar ocupa `260px`, deixando `1020px` (1280), `1180px` (1440) e `1660px` (1920) livres. Sem `maxWidth` em `DocumentationPage`, o conteúdo fica estirado em 1440px e 1920px (ver **UX-004**).
  - Em `HomePage`, o `TrCard` do cenário vivo tem `maxWidth: 420` alinhado à esquerda (`Alignment.centerLeft`), criando um grande vazio à direita em 1440/1920px. Em telas ≥ 1024px, pode compor lado a lado com um resumo de tokens ou chips.
- **Navegação e atalhos**:
  - `Ctrl+K` / `Cmd+K` funciona bem via `CallbackShortcuts`, mas o campo focado não exibe anel de foco (**UX-007**).
  - Header coloca utilitários de tema à esquerda do título/breadcrumb (**UX-002**).
- **Tabelas**:
  - `DocumentationParameterTable` tem `minWidth` somado de ~872px; em 1024px com sidebar aberta (~716px úteis), já exige scroll horizontal.
- **Hover e Foco**:
  - Componentes baseados em `TrTappable` possuem boa semântica, mas campos nativos no catálogo (`TextField` da busca) perdem o tratamento de foco do DS.

---

## 6. Auditoria específica Mobile

- **Áreas seguras (Safe Area)**:
  - O `Drawer` usa `SafeArea`, mas o header principal (`_buildHeader` em `shell_page.dart`) **não usa `SafeArea(bottom: false)`** (**UX-002**).
- **Alvos de toque (Touch Targets)**:
  - Itens do menu no Drawer (~28–30px), campo de busca (36px), botão limpar busca (22×22px) e `ThemeSelectorButton` (36px) estão abaixo de 44×44px (**UX-003**).
- **Espaçamento e aproveitamento em 360×800 e 390×844**:
  - `DocumentationPage` aplica `24px` de padding em todos os lados, reduzindo 360px para 312px úteis (**UX-004**).
  - `ThemeSelectorButton` no modo `compact: true` economiza espaço, mas o `TrPopover` tem `minWidth: 272, maxWidth: 304` ancorado em `bottomStart` — precisa de validação visual em 360px para garantir que não encoste/ultrapasse a borda direita.
- **Tabelas e rolagem horizontal**:
  - Tabelas de API forçam rolagem horizontal em vez de empilhar em cards (**UX-005**).
- **Teclado virtual e ruído desktop**:
  - Badge `Ctrl+K` aparece no Drawer Mobile (**UX-007**).
  - Validação visual pendente: comportamento do `Drawer` com teclado virtual aberto ao focar a busca em 360×800.

---

## 7. Design System e padrões recomendados

### Escala de espaçamento recomendada (base 4/8)
Manter `TrSpacing.regular()` (`4, 8, 12, 16, 24, 32, 48, 56, 64`) e **proibir valores intermediários** (`2, 5, 6, 10, 14, 18, 22, 52`).

### Grid, margens, gutters e largura máxima por breakpoint

| Breakpoint | Largura | Margem horizontal | Gutter | Colunas | `maxWidth` conteúdo |
| :--- | :--- | :---: | :---: | :---: | :---: |
| **Mobile** | `< 600px` | `16px` (`md`) | `12px` (`sm`) | 4 | 100% |
| **Tablet** | `600px – 899px` | `24px` (`lg`) | `16px` (`md`) | 8 | 100% |
| **Desktop** | `900px – 1199px` | `24px` (`lg`) | `24px` (`lg`) | 12 | `1040px` |
| **Large Desktop** | `>= 1200px` | `32px` (`xl`) | `24px` (`lg`) | 12 | `1120px` (docs) / `1280px` (app) |

### Escala tipográfica recomendada (com `height` explícito)
- `displayLarge`: `48px` / `w900` / `height: 1.12`
- `displayMedium`: `32px` / `w800` / `height: 1.20`
- `headlineLarge`: `28px` / `w700` / `height: 1.25`
- `headlineMedium`: `22px` / `w700` / `height: 1.27`
- `headlineSmall`: `20px` / `w700` / `height: 1.30` *(ajustado de 18px para diferenciar de `titleLarge`)*
- `titleLarge`: `18px` / `w600` / `height: 1.33`
- `titleMedium`: `16px` / `w600` / `height: 1.38`
- `titleSmall`: `14px` / `w600` / `height: 1.43`
- `bodyLarge`: `16px` / `w400` / `height: 1.50`
- `bodyMedium`: `14px` / `w400` / `height: 1.50`
- `bodySmall`: `12px` / `w400` / `height: 1.50`
- `labelLarge`: `14px` / `w500` / `height: 1.33`
- `labelMedium`: `12px` / `w500` / `height: 1.33`
- `labelSmall`: `11px` / `w500` / `height: 1.36`

### Cores, raios, sombras e tokens faltantes
- **Cores**: adicionar `onSuccess`, `info`, `onInfo`, `infoContainer`, `onInfoContainer`; deprecar `backgroundColor` duplicado; corrigir contraste AA no tema claro (**UX-001**).
- **Raios**: corrigir `TrBorderRadius.lg` para `16px` e `xl` para `24px` (**UX-008**).
- **Sombras**: adicionar `TrShadows.dark()`.
- **Movimento**: criar `TrDurations` (`fast: 120ms`, `normal: 200ms`, `slow: 300ms`) respeitando `disableAnimations`.
- **Componentes duplicados no catálogo**: consolidar `ParamRow` / `PropDefinition` em torno de `DocumentationParameterTable`.

---

## 8. Plano de melhoria priorizado

### Fase 1 — Correções rápidas de alto impacto (Quick Wins)
1. **UX-001 (parte catálogo)**: Corrigir contraste dos badges `Do`/`Don't` em `do_and_dont_widgets.dart` usando `successContainer`/`errorContainer`.
2. **UX-002**: Adicionar `SafeArea(bottom: false)`, altura `56px` e reordenar controles do header em `shell_page.dart`.
3. **UX-003**: Aumentar alvos de toque na sidebar, busca e `ThemeSelectorButton` (≥ 44px no Mobile).
4. **UX-004**: Adicionar `maxWidth: 1120` e padding responsivo (`16px` Mobile / `24–32px` Web) em `DocumentationPage`.
5. **UX-005**: Ativar modo cards responsivo em `DocumentationConstructorTable` e `DocumentationParameterTable`.
6. **UX-007 & UX-009**: Adicionar foco visível na busca, ocultar `Ctrl+K` no Mobile e remover `width: 80` fixo em `StateList`.

### Fase 2 — Evolução estrutural do Design System (fazer junto para evitar retrabalho)
1. **UX-001 (tokens)** + **UX-006** + **UX-008**: Atualizar `TrColors.light()` (contraste AA + `onSuccess` + `info*`), adicionar `height` em `TrTypography`, corrigir `TrBorderRadius.lg/xl`, adicionar `TrShadows.dark()` e atualizar helpers de `TrBreakpoints`. *(Fazer em um único ciclo para atualizar golden/widget tests de uma só vez.)*

### Fase 3 — Consolidação e dogfooding
1. **UX-010 & UX-011**: Migrar `TabBar` → `TrTabs` e busca → `TrSearchField`, eliminar cores/`fontSize` hardcoded em `lib/src/components/` e adicionar suporte a `disableAnimations`.

### O que não vale a pena mudar agora
- **Reescrever as ~258 cores hardcoded em exemplos ilustrativos de `example/lib/presentation/pages/`** (como demos de swatches na página de cores ou exemplos de customização de marca): muitas são propositais para demonstrar customização; foque primeiro nas 14 ocorrências de `lib/src/components/` e nos widgets estruturais do catálogo.
- **Alterar a arquitetura de 5 abas (`ComponentDocumentationPage`)**: ela já é um dos pontos mais fortes do projeto.

---

## 9. Checklist de validação após as mudanças

- [ ] **Viewports Web**: validar visualmente em `1024×768`, `1280×800`, `1440×900` e `1920×1080` (Home, Página de Componente nas 5 abas, Sidebar aberta/fechada).
- [ ] **Viewports Mobile e Tablet**: validar visualmente em `360×800`, `390×844` e `768×1024` (Drawer, Header com SafeArea, Popover de Tema, Tabelas de API em cards, teclado virtual na busca).
- [ ] **Temas**: validar todos os 4 presets de tema em **Light** e **Dark** (incluindo badges `Do`/`Don't` e elevação de sombras).
- [ ] **Acessibilidade**:
  - [ ] Rodar `flutter test test/accessibility/wcag_aa_components_test.dart` e expandir cobertura para `DoAndDontList` e novos tokens `TrColors`.
  - [ ] Testar navegação completa por teclado (`Tab`, `Shift+Tab`, `Enter`, `Esc`, `Ctrl+K`) verificando foco visível em todos os controles.
  - [ ] Testar com `textScaler` em `1.5x` e `2.0x` (sem overflow em `StateList`, header e tabs).
- [ ] **Qualidade automatizada**: rodar `flutter analyze` e `flutter test` na raiz e em `example/`.

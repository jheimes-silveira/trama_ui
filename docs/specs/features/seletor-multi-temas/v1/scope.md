# SCOPE -- MiniSpec (Mobile)

> **Variante**: mobile
> **Plataformas**: iOS+Android (Flutter multiplataforma: Android, iOS, Web e Desktop)
> **Stack**: Flutter

## 1. O que está incluído
- [x] Evolução de `TrTheme` (`lib/src/theme/tr_theme.dart`) para aceitar personalização completa em `TrTheme.light(...)` e `TrTheme.dark(...)` (cores, tipografia, espaçamento, raios de borda, sombras, espessura padrão de borda `borderWidth`, família tipográfica `fontFamily` e extensões extras opcionais), mantendo 100% de retrocompatibilidade com chamadas sem argumentos.
- [x] Aderência de todos os componentes públicos ativos em `lib/src/components/` (excluindo `_legacy/` e `_internal/`) às dimensões dinâmicas de `TrTheme`: propagação de `theme.borderWidth` nas factories `Tr*Style.inherit(TrTheme)` e substituição de valores fixos (`BorderRadius.circular/all` e cores literais não semânticas) por tokens de `TrTheme.of(context)`.
- [x] Definição de 4 temas contrastantes exclusivos da vitrine `example/` (`Trama Padrão`, `Corporativo / Compacto`, `Orgânico / Suave`, `Editorial / Alto Contraste`), cada um com variação clara e escura (8 combinações ao todo), variando paleta, raios de borda, densidade/espaçamento, tipografia, sombras e espessura de borda.
- [x] Gerenciamento de estado e persistência local da preferência do usuário (`CatalogThemeController` + `CatalogThemeStorage` com `shared_preferences` em `example/`), restaurando tema e `ThemeMode` ao recarregar/reabrir o app.
- [x] Inclusão de botão seletor de tema dedicado (`ThemeSelectorButton`) no AppBar do menu principal (`DocumentationShellPage._buildHeader`), ao lado do botão claro/escuro existente, abrindo menu popover (`TrPopoverMenu` / `TrPopover`) com prévia visual (amostras de cor, forma e descrição curta) das 4 opções.
- [x] Sincronização integral do `TrStorybookThemeConfig` com o `TrTheme` ativo (incluindo `toolbarLightColors`, `toolbarDarkColors`, `panelBorderWidth`, raios e tipografia) para que a aba Storybook acompanhe todas as 8 variações sem quebras visuais.
- [x] Suíte automatizada de testes cobrindo: customização e `copyWith`/`lerp` de `TrTheme`, matriz de contraste WCAG 2.1 AA nas 8 combinações, renderização dos componentes ativos sob temas customizados, persistência/restauração do `CatalogThemeController` e interação do `ThemeSelectorButton` no AppBar.

---

## 2. O que está fora do escopo
- [ ] Exportar os 4 temas como presets públicos na API da biblioteca `lib/trama_ui.dart` (os 4 temas permanecem exclusivos do app `example/`).
- [ ] Editor livre de temas ao vivo (Theme Builder com color picker, sliders de tokens ou exportação de código).
- [ ] Temas replicando sistemas de design de terceiros (Cupertino/iOS nativo, Fluent, Tailwind, etc.).
- [ ] Alterações em componentes marcados como `_legacy/` ou estritamente `_internal/`.
- [ ] Remoção ou quebra de compatibilidade de `TrTokens` (constantes estáticas permanecem exportadas para consumidores existentes).

---

## 3. Definições Técnicas

### 3.1 Visão em Árvore

```
lib/
└── src/
    ├── theme/
    │   └── tr_theme.dart                                    [M]
    └── components/
        ├── alert/tr_alert_style.dart                        [M]
        ├── badge/tr_badge_style.dart                        [M]
        ├── button/tr_button_style.dart                      [M]
        ├── card/tr_card_style.dart                          [M]
        ├── dialog/tr_dialog_style.dart                      [M]
        ├── popover/tr_popover_style.dart                    [M]
        ├── popover_menu/tr_popover_menu_style.dart          [M]
        ├── text_field/tr_text_field_style.dart              [M]
        ├── tile/tr_tile_style.dart                          [M]
        ├── tr_search_field.dart                             [M]
        ├── tr_carousel_slider.dart                          [M]
        ├── tr_chosen.dart                                   [M]
        ├── side_menu/tr_side_menu.dart                      [M]
        ├── sheet/tr_sheet.dart                              [M]
        ├── persistent_sheet/tr_persistent_sheet.dart        [M]
        ├── layout/tr_overlay_notification_manager.dart      [M]
        └── (demais estilos/componentes com borderWidth ou   [M]
             cores/raios fixos identificados na auditoria)

test/
└── theme/
    ├── tr_theme_customization_test.dart                     [N]
    └── component_styles_inherit_test.dart                   [M]

example/
├── pubspec.yaml                                             [M]
├── lib/
│   ├── main.dart                                            [M]
│   ├── app_router.dart                                      [M]
│   ├── shell_page.dart                                      [M]
│   ├── theme/
│   │   ├── catalog_theme_preset.dart                        [N]
│   │   ├── catalog_theme_controller.dart                    [N]
│   │   ├── catalog_theme_storage.dart                       [N]
│   │   └── storybook_theme_config.dart                      [M]
│   └── presentation/
│       └── widgets/
│           └── theme_selector_button.dart                   [N]
└── test/
    ├── theme/
    │   ├── catalog_theme_presets_contrast_test.dart         [N]
    │   └── catalog_theme_controller_test.dart               [N]
    └── widgets/
        └── theme_selector_button_test.dart                  [N]
```

Legenda: `[N]` Novo &nbsp; `[M]` Modificado &nbsp; `[R]` Referência

### 3.2 Arquivos Envolvidos

| Arquivo | Ação | Descrição |
|---------|------|-----------|
| `lib/src/theme/tr_theme.dart` | modificar | Adicionar campo `borderWidth` (default `1.0`) em `TrTheme` (`copyWith`, `lerp`, `TrTheme.of`) e parâmetros opcionais de customização (`colors`, `typography`, `spacing`, `borderRadius`, `shadows`, `borderWidth`, `fontFamily`, `extensions`) em `TrTheme.light()` e `TrTheme.dark()`. |
| `lib/src/components/**/*_style.dart` (styles com borda) | modificar | Propagar `theme.borderWidth` nas factories `Tr*Style.inherit(TrTheme)` para bordas de botões outline, cards, alertas, badges, inputs, diálogos, popovers, tiles e selects. |
| `lib/src/components/tr_search_field.dart`, `tr_carousel_slider.dart`, `tr_chosen.dart`, `side_menu/tr_side_menu.dart`, `sheet/tr_sheet.dart`, `persistent_sheet/tr_persistent_sheet.dart`, `layout/tr_overlay_notification_manager.dart` | modificar | Substituir `BorderRadius.circular`/`BorderRadius.all` fixos (13 ocorrências) por tokens equivalentes de `TrTheme.of(context).borderRadius`. |
| `lib/src/components/` (arquivos com cores literais não semânticas) | modificar | Revisar as 48 ocorrências de `Color(0x...)`/`Colors.*` nos 18 componentes ativos mapeados na auditoria e migrar cores de UI para `TrTheme.of(context).colors` (mantendo apenas overlays técnicos estritamente necessários como canvas de imagem/PDF quando aplicável). |
| `test/theme/tr_theme_customization_test.dart` | criar | Testes unitários da nova API de customização de `TrTheme.light(...)` / `TrTheme.dark(...)`, `borderWidth`, `fontFamily`, `copyWith` e `lerp`. |
| `test/theme/component_styles_inherit_test.dart` | modificar | Expandir verificação para assegurar que estilos de componentes reagem a `TrTheme` customizado (incluindo `borderWidth`, `borderRadius`, `spacing`, `colors` e `shadows`). |
| `example/pubspec.yaml` | modificar | Adicionar dependência `shared_preferences: ^2.5.3` exclusivamente no app de exemplo para persistência multiplataforma da escolha de tema e `ThemeMode`. |
| `example/lib/theme/catalog_theme_preset.dart` | criar | Enum `CatalogThemeId` (`tramaDefault`, `corporate`, `organic`, `editorial`) e classe `CatalogThemePreset` contendo metadados (nome, descrição curta, amostras de cor, raio representativo) e builders `lightTheme()` / `darkTheme()` usando `TrTheme.light(...)` / `TrTheme.dark(...)` + tipografia via `google_fonts`. |
| `example/lib/theme/catalog_theme_storage.dart` | criar | Interface `CatalogThemeStorage` com implementações `SharedPreferencesCatalogThemeStorage` (produção) e `InMemoryCatalogThemeStorage` (testes), persistindo `catalog_theme_id` e `catalog_theme_mode` com fallback seguro. |
| `example/lib/theme/catalog_theme_controller.dart` | criar | `ChangeNotifier` gerenciando `CatalogThemeId` e `ThemeMode`, carregamento inicial assíncrono (`load()`), atualização imediata com persistência (`selectTheme`, `toggleThemeMode`, `setThemeMode`) e exposição do `CatalogThemePreset` ativo. |
| `example/lib/theme/storybook_theme_config.dart` | modificar | Atualizar `storybookThemeFrom`, `toolPanelThemeFrom` e `applyTo` para derivar cores da toolbar (claro/escuro), `panelBorderWidth` e `chipBorderWidth` diretamente do `TrTheme` ativo (eliminando dependência fixa de `TrColors.light()`/`TrColors.dark()`). |
| `example/lib/presentation/widgets/theme_selector_button.dart` | criar | Botão compacto de seleção de tema para o AppBar usando `TrPopover` / `TrPopoverMenu`, exibindo indicador visual do tema ativo e abrindo popover com os 4 temas (swatches de cor, prévia de canto/borda, nome, descrição curta e estado selecionado). |
| `example/lib/shell_page.dart` | modificar | Receber `CatalogThemeId` e `ValueChanged<CatalogThemeId>` em `DocumentationShellPage` e renderizar `ThemeSelectorButton` em `_buildHeader` ao lado do botão claro/escuro existente (responsivo em desktop e telas compactas `< 900px`). |
| `example/lib/app_router.dart` | modificar | Repassar `themeIdBuilder` e `onThemeSelected` para `DocumentationShellPage` no `ShellRoute`. |
| `example/lib/main.dart` | modificar | Substituir `_themeMode` isolado por `CatalogThemeController` (com `AnimatedBuilder`/`ListenableBuilder`), carregar preferências persistidas na inicialização e aplicar `TrStorybookThemeConfig.applyTo(preset.lightTheme())` / `darkTheme()` no `MaterialApp.router`. |
| `example/test/theme/catalog_theme_presets_contrast_test.dart` | criar | Testes automatizados validando contraste WCAG 2.1 AA (`>= 4.5:1` texto normal; `>= 3.0:1` elementos de UI) nas 8 combinações (4 temas × claro/escuro) e integridade do `TrStorybookThemeConfig`. |
| `example/test/theme/catalog_theme_controller_test.dart` | criar | Testes unitários do `CatalogThemeController` cobrindo estado inicial, troca de tema, alternância claro/escuro, persistência e restauração após recriação do controller (incluindo fallback para valores inválidos). |
| `example/test/widgets/theme_selector_button_test.dart` | criar | Widget tests validando abertura do popover no AppBar, exibição dos 4 temas com estado selecionado, troca imediata de tema preservando `ThemeMode` e acessibilidade semântica. |

> **Legenda de Ações:** `criar` | `modificar` | `remover`

### 3.3 Telas / Componentes

- **Design de referência**: —

| Tela / Componente | Rota | Tipo (page/widget/sheet) | Descrição |
|-------------------|------|--------------------------|-----------|
| `DocumentationShellPage` (`_buildHeader`) | Shell global (`/*`) | page / shell | AppBar superior do catálogo. Mantém botão de menu lateral e toggle claro/escuro em 1 clique; adiciona `ThemeSelectorButton` imediatamente ao lado do toggle claro/escuro, mantendo alinhamento e prevenção de overflow em telas compactas (`< 900px`). |
| `ThemeSelectorButton` | Embutido no header | widget (trigger + popover) | Botão gatilho com ícone de paleta + indicador colorido do tema ativo (e nome do tema em larguras amplas, compacto em mobile). Ao clicar, abre popover (`TrPopover` / `TrPopoverMenu`) listando os 4 arquétipos com amostras de cor (primária, secundária, superfície), miniatura de curvatura/borda, título, subtítulo curto e marcador de selecionado. Fecha ao selecionar, tocar fora ou pressionar `Escape`. |

### 3.4 Estado / Store

| Store / BLoC | Solução (BLoC/Riverpod/Provider/Redux) | Estado | Persistência |
|--------------|-----------------------------------------|--------|--------------|
| `CatalogThemeController` | `ChangeNotifier` nativo do Flutter (sem dependência extra de state management) | `CatalogThemeId selectedThemeId` (default: `tramaDefault`), `ThemeMode themeMode` (default: `ThemeMode.light`) | `SharedPreferencesCatalogThemeStorage` (chaves `trama_catalog_theme_id` e `trama_catalog_theme_mode`) |

### 3.5 Integração com APIs (consumo)

N/A — Feature estritamente local (biblioteca de UI e aplicativo de catálogo estático, sem consumo de APIs remotas).

### 3.6 Integração com Hardware

N/A — Nenhum recurso de hardware nativo é acessado.

### 3.7 Sincronização (offline-first)

- **Banco local**: `shared_preferences` (armazenamento chave-valor nativo por plataforma: `NSUserDefaults` no iOS/macOS, `SharedPreferences` no Android, `localStorage` na Web, arquivo local no Windows/Linux).
- **Estratégia**: N/A — sem sincronização remota; leitura única no boot (`load()`) e gravação imediata em toda alteração de tema ou `ThemeMode`.
- **Resolução de conflitos**: N/A — preferência estritamente local por dispositivo/navegador.
- **Versionamento de schema local**: Chaves versionadas por convenção de nome (`trama_catalog_theme_id`, `trama_catalog_theme_mode`); valores desconhecidos ou corrompidos fazem fallback seguro para `CatalogThemeId.tramaDefault` e `ThemeMode.light`.

### 3.8 i18n / a11y

- **Idiomas**: `pt_BR` (idioma padrão do app `example`, alinhado a `TrLocalizations`).
- **Solução i18n**: Rótulos e tooltips em português brasileiro no app `example` (ex.: `"Selecionar tema"`, nomes e descrições dos 4 temas).
- **Padrão a11y**: WCAG 2.1 AA + VoiceOver/TalkBack + navegação por teclado (`Escape` fecha o popover, foco gerenciado pelo `TrPopover`).
- **Considerações**:
  - Todas as 8 combinações (4 temas × claro/escuro) devem passar em validação automatizada de razão de contraste WCAG 2.1 AA (`onSurface`/`surface`, `onBackground`/`background`, `onPrimary`/`primary`, `onPrimaryContainer`/`primaryContainer`, `onError`/`error`, `onSurfaceVariant`/`surface`).
  - `ThemeSelectorButton` expõe `tooltip` e `Semantics` indicando o tema ativo (ex.: `"Tema atual: Editorial. Toque para trocar de tema"`), e cada item do menu anuncia nome, descrição e estado `selected`.

### 3.9 Feature Flags

N/A — Funcionalidade permanente do catálogo e da biblioteca, sem rollout condicional.

### 3.10 Dependências de Pacotes

| Pacote | Versão | Plataforma (iOS/Android/Cross) | Motivo |
|--------|--------|--------------------------------|--------|
| `shared_preferences` | `^2.5.3` | Cross (iOS, Android, Web, Windows, macOS, Linux) | Persistir `CatalogThemeId` e `ThemeMode` no app `example/` entre recarregamentos/reaberturas. Adicionado apenas em `example/pubspec.yaml` (biblioteca `trama_ui` permanece sem nova dependência). |
| `google_fonts` | `^6.2.1` (já instalada em `example/pubspec.yaml`) | Cross | Fornecer famílias tipográficas distintas para os arquétipos da vitrine (ex.: `Inter` no Corporativo, `Plus Jakarta Sans` no Orgânico, `Space Grotesk` no Editorial), com fallback seguro em testes. |

---

## 4. Critérios de Aceite (técnicos)
- [ ] `TrTheme.light(...)` e `TrTheme.dark(...)` continuam compilando e funcionando sem argumentos (100% retrocompatíveis) e aceitam personalização opcional de `colors`, `typography`, `spacing`, `borderRadius`, `shadows`, `borderWidth`, `fontFamily` e `extensions`.
- [ ] `TrTheme.copyWith` e `TrTheme.lerp` preservam e interpolam `borderWidth` e todos os 5 conjuntos de tokens corretamente.
- [ ] Nenhum componente público ativo em `lib/src/components/` (fora `_legacy/` e `_internal/`) usa `BorderRadius.circular/all` hardcoded para superfícies tematizáveis ou ignora a cor/borda do `TrTheme` ativo.
- [ ] O app `example/` disponibiliza exatamente 4 temas contrastantes (`Trama Padrão`, `Corporativo / Compacto`, `Orgânico / Suave`, `Editorial / Alto Contraste`), cada um com variação clara e escura (8 variações), alterando visivelmente cores, arredondamentos, densidade/espaçamento, tipografia, sombras e espessura de borda.
- [ ] O AppBar do `DocumentationShellPage` exibe o `ThemeSelectorButton` ao lado do botão de claro/escuro sem overflow em larguras desktop e mobile (`360px` a `1440px`).
- [ ] Trocar de tema no popover atualiza imediatamente o shell, todas as páginas de documentação, os exemplos interativos e a aba Storybook (incluindo toolbars e painéis laterais) mantendo o `ThemeMode` atual.
- [ ] Recarregar ou recriar o app com o mesmo storage restaura exatamente o último `CatalogThemeId` e o último `ThemeMode` selecionados; storage vazio ou com valor inválido faz fallback para `Trama Padrão` + `ThemeMode.light`.
- [ ] Todas as 8 combinações de tema passam nos testes automatizados de contraste WCAG 2.1 AA.
- [ ] `flutter analyze` e `flutter test` passam sem erros tanto na raiz (`lib/` + `test/`) quanto em `example/`.

---

## 5. Observações

### ADRs Aplicáveis nesta Feature
- Sem ADRs ativas no projeto (`docs/adr/` não existe atualmente).

### Pontos de Atenção
- **Fontes em ambiente de teste (`google_fonts`)**: em widget tests, `google_fonts` não deve disparar requisições HTTP; os presets devem permitir fallback limpo (ou configurar `GoogleFonts.config.allowRuntimeFetching = false` nos testes) para que os testes sejam 100% determinísticos offline.
- **Calibração de densidade e overflow**: os espaçamentos do tema `Orgânico / Suave` (mais arejado) e do `Corporativo / Compacto` (mais denso) devem permanecer dentro de faixas seguras (ex.: variação de ~15-25% sobre `TrSpacing.regular()`) para não causar `RenderFlex overflow` em telas densas como `TrDataTable`, formulários e Storybook em viewports compactos.
- **Compatibilidade com `padronizacao-doc-componentes/v1`**: todas as 5 abas das páginas padronizadas usam `TrTheme.of(context)` e `TrStorybookThemeConfig`; a atualização central em `main.dart` + `storybook_theme_config.dart` garante propagação automática sem editar página por página.

### Restrições Técnicas
- Zero novas dependências no `pubspec.yaml` raiz da biblioteca `trama_ui`; `shared_preferences` entra exclusivamente em `example/pubspec.yaml`.
- Os 4 temas de vitrine não são exportados por `lib/trama_ui.dart`.

### Candidatos a ADR
- **Candidato a ADR parcial (`architecture`, `ui`)**: Incluir `borderWidth` (default `1.0`) e parâmetros opcionais de customização diretamente em `TrTheme` (`TrTheme.light(...)` / `TrTheme.dark(...)`) em vez de criar uma nova `ThemeExtension` separada (`TrBorders`) ou um objeto builder isolado.
  - _Critérios atendidos (4/5)_: C1 Transversal (afeta `TrTheme` e todos os `Tr*Style.inherit`), C2 Tag-alvo (`architecture`/`ui`), C3 Custo de reversão alto (API pública da lib), C5 Trade-off real (simplicidade ergonômica vs. granularidade de extensão separada).
  - _Critério parcial_: C4 (relativamente intuitivo dentro de `TrTheme`, mas vale avaliar se merece registro formal via `/agent-spec-adr-create`).

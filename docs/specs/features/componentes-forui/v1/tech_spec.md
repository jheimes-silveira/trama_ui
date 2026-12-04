# TECH_SPEC -- Especificação Técnica (Mobile)

## 1. Identificação
- **Feature/Projeto**: Expansão do Catálogo do Design System Trama UI (52 Componentes e Documentação Interativa) — `componentes-forui`
- **Variante**: mobile
- **Plataformas Alvo**: Multiplataforma (iOS + Android + Web + Desktop)
- **Stack**: Flutter / Dart (`sdk: ^3.11.4`), `flutter_test`, `go_router` (`^14.8.1` no `example/`), `intl` (`^0.20.2`)
- **Autor**: Arquiteto de Software / Mantenedor do Trama UI
- **Data**: 2026-12-04
- **Versão**: v1
- **Status**: Aprovado
- **PRD Relacionado**: `docs/prds/features/componentes-forui/v1/prd.md`
- **Design Relacionado**: —

---

## 2. Resumo Técnico da Solução

A solução porta os **52 componentes** do repositório de referência `https://github.com/duobaseio/forui.git` (fixando o commit SHA exato no arquivo `NOTICE` na raiz) diretamente para `lib/src/components/<nome_componente>/` no pacote `trama_ui`, sem adicionar dependências externas ao `pubspec.yaml` — utilitários internos de data/hora, ranges, foco e portais vivem em `lib/src/components/_internal/` sobre Dart SDK + `intl: ^0.20.2`, e strings localizadas vivem em `lib/src/localization/tr_localizations.dart` (`pt_BR` padrão + `en`).

Cada componente adota uma classe de estilo própria `Tr<Componente>Style.inherit(TrTheme)` derivada automaticamente de `TrTheme.of(context)` (cores, tipografia, espaçamento, raios de borda e sombras) com override opcional via parâmetro `style`, preservando `TrTheme` enxuto e garantindo reação imediata a `TrTheme.light()`, `TrTheme.dark()` e tokens customizados. Os ~10 componentes sobrepostos seguem transição segura: os 6 com colisão de nome (`TrButton`, `TrCard`, `TrScaffold`, `TrTextField`, `TrBottomNavigationBar`, `TrPagination`) cedem o nome canônico à nova linha (preservando extras como `TrTextField.cpf/phone/email/cpfOrCnpj/password`, `TrFixedBottomBar`, `isLoading` e busca/agrupamento em seletores) enquanto as implementações antigas vão para `lib/src/components/_legacy/` como `TrLegacy<Nome>` com `@Deprecated`; os 6 sem colisão (`TrChosen`, `TrSelectionGroup`, `TrTopSnackbar`, `TrSideMenu`, `TrExpandableSideMenu`, `TrAppBar`) permanecem in-place com `@Deprecated`. A execução ocorre em 4 ondas incrementais acompanhadas da reorganização do catálogo `example/` em 8 categorias temáticas + `Especializados` e 52 páginas com abas sincronizadas via `GoRouter` (`?tab=`).

---

## 3. Arquitetura da Solução

### 3.1 Visão Geral

```text
┌──────────────────────────────────────────────────────────────────────────────┐
│                         Aplicação Consumidora / example/                     │
│  MaterialApp / MaterialApp.router (GoRouter)                                 │
│  ├─ theme: TrTheme.light()  │  darkTheme: TrTheme.dark()                     │
│  └─ localizationsDelegates: [TrLocalizations.delegate, ...]                  │
└───────────────────────────────────────┬──────────────────────────────────────┘
                                        │ consome package:trama_ui/trama_ui.dart
┌───────────────────────────────────────▼──────────────────────────────────────┐
│                           Pacote trama_ui (lib/)                             │
│                                                                              │
│  ┌─────────────────────┐  ┌──────────────────────┐  ┌─────────────────────┐  │
│  │ Tokens & Tema       │  │ Iconografia & Helps  │  │ Localização (i18n)  │  │
│  │ TrTheme / TrTokens  │  │ TrIcons / TrIcon     │  │ TrLocalizations     │  │
│  │ TrColors/Spacing/.. │  │ Máscaras BR (CPF/..) │  │ (pt_BR default, en) │  │
│  └──────────┬──────────┘  └──────────┬───────────┘  └──────────┬──────────┘  │
│             └────────────────────────┼─────────────────────────┘             │
│                                      ▼                                       │
│  ┌────────────────────────────────────────────────────────────────────────┐  │
│  │                    Camada de Componentes (lib/src/components/)         │  │
│  │  ┌──────────────────────────────────────────────────────────────────┐  │  │
│  │  │ _internal/ (LocalDate, LocalTime, Range, WidgetState, Focus/...) │  │  │
│  │  └───────────────────────────────┬──────────────────────────────────┘  │  │
│  │  Onda 1: Foundation (4) + Layout (3) + Feedback (2)         [9]       │  │
│  │  Onda 2: Overlay (8) + Tile (4) + Data Presentation (8)     [20]      │  │
│  │  Onda 3: Form (17)  ──► consome Foundation, Overlay, Helps  [17]      │  │
│  │  Onda 4: Navigation (6) ──► consome Foundation, Overlay     [6]       │  │
│  │  _legacy/: TrLegacy* (@Deprecated) + legados sem colisão (@Deprecated) │  │
│  └────────────────────────────────────────────────────────────────────────┘  │
└──────────────────────────────────────────────────────────────────────────────┘
```

### 3.2 Componentes / Telas

| Tela / Widget | Responsabilidade | Camada |
|---------------|------------------|--------|
| `_internal/` (`TrLocalDate`, `TrLocalTime`, `TrDateRange`, helpers de foco/portal/estado) | Primitivas utilitárias puras em Dart SDK + `intl` substituindo `sugar`/`collection` do `forui` | UI / Util |
| `TrLocalizations` + `TrLocalizationsDelegate` | Rótulos localizados (`pt_BR` padrão + `en`) para calendário, paginação, seletores, campos de data/hora e acessibilidade | UI / i18n |
| **Onda 1 — Foundation (4)**: `TrCollapsible`, `TrFocusedOutline`, `TrPortal`, `TrTappable` | Primitivas estruturais de colapso animado, anel de foco acessível, posicionamento em overlay (`OverlayPortal`) e superfície clicável com estados | UI |
| **Onda 1 — Layout (3)**: `TrDivider`, `TrResizable`, `TrScaffold` (+ `TrFixedBottomBar`, `TrScrollController`) | Divisores, painéis redimensionáveis e estrutura base de tela preservando barra inferior fixa | UI |
| **Onda 1 — Feedback (2)**: `TrAlert`, `TrProgress` | Alertas contextuais (default/destructive/warning/success) e indicadores de progresso linear/circular/determinado | UI |
| **Onda 2 — Overlay (8)**: `TrContextMenu`, `TrDialog`, `TrSheet`, `TrPersistentSheet`, `TrPopover`, `TrPopoverMenu`, `TrTooltip`, `TrToast` | Sobreposições posicionadas (via `TrPortal`), modais com focus trap, folhas modais/persistentes, tooltips e toasts empilháveis | UI |
| **Onda 2 — Tile (4)**: `TrTile`, `TrTileGroup`, `TrSelectTileGroup`, `TrSelectMenuTile` | Linhas listáveis clicáveis, grupos com divisores automáticos e tiles selecionáveis/menu | UI |
| **Onda 2 — Data Presentation (8)**: `TrAccordion`, `TrAvatar`, `TrBadge`, `TrCalendar`, `TrCard`, `TrItem`, `TrItemGroup`, `TrLineCalendar` | Acordeões, avatares com fallback, badges, calendário mensal e linear, cartões e itens agrupados | UI |
| **Onda 3 — Form (17)**: `TrAutocomplete`, `TrButton`, `TrCheckbox`, `TrDateField`, `TrLabel`, `TrPicker`, `TrRadio`, `TrMultiSelect`, `TrOtpField`, `TrSelect`, `TrSelectGroup`, `TrSlider`, `TrSwitch`, `TrTextField`, `TrTextFormField`, `TrTimeField`, `TrTimePicker` | Controles de formulário completos integrados a `FormField`, preservando factories BR (`TrTextField.cpf`, `.phone`, `.email`, `.cpfOrCnpj`, `.password`), `TrButton(isLoading)` e busca/grupos em seletores | UI |
| **Onda 4 — Navigation (6)**: `TrBottomNavigationBar`, `TrBreadcrumb`, `TrHeader`, `TrPagination`, `TrSidebar`, `TrTabs` | Navegação inferior, migalhas de pão, cabeçalhos, paginação, barra lateral colapsável e abas | UI |
| **Transição (`_legacy/` + in-place)**: `TrLegacyButton`, `TrLegacyCard`, `TrLegacyScaffold`, `TrLegacyTextField`, `TrLegacyBottomNavigationBar`, `TrLegacyPagination`, `TrChosen`, `TrSelectionGroup`, `TrTopSnackbar`, `TrSideMenu`, `TrExpandableSideMenu`, `TrAppBar` | Compatibilidade durante período de transição com `@Deprecated` apontando o substituto canônico | UI / Legacy |
| **Catálogo (`example/`)**: `DocumentationShellPage`, `AppRoutes`/`RouteMapping`, `getMenuSections`, `TrComponentDocPage` (helper compartilhado opcional de abas) + 52 páginas `*_page.dart` com subpastas | Menu lateral reorganizado (8 grupos + `Especializados`), roteamento `GoRouter` com `?tab=<id>`, alternância claro/escuro e abas `Visão Geral` + específicas + `Código` + `Acessibilidade` | UI / Example |

### 3.3 Camadas e Interações

1. **Resolução de Tema e Estilo (unidirecional, zero estado global extra)**:
   - `Widget.build(context)` lê `final theme = TrTheme.of(context);` (fallback garantido para `TrColors.light()`/`TrColors.dark()` conforme `Theme.of(context).brightness`).
   - Cada componente calcula `final effectiveStyle = widget.style ?? Tr<Componente>Style.inherit(theme);` (ou `widget.style?.call(Tr<Componente>Style.inherit(theme))` quando suportar builder de delta).
   - Cores semânticas (`primary`, `secondary`, `surface`, `onSurface`, `outline`, `error`, `success`, `warning`, `disabled`, `scrim`), tipografia (`TrTypography`), espaçamentos (`TrSpacing`), raios (`TrBorderRadius`), sombras (`TrShadows`) e ícones (`TrIcons`/`TrIcon`) fluem diretamente dos tokens existentes.
2. **Composição entre Ondas (grafo acíclico de dependências)**:
   - `_internal/` + `TrLocalizations` → **Onda 1** (`Foundation`, `Layout`, `Feedback`) → **Onda 2** (`Overlay` usa `TrPortal`/`TrTappable`/`TrFocusedOutline`; `Tile` e `Data Presentation` usam `TrTappable`/`TrDivider`/`TrCollapsible`) → **Onda 3** (`Form` usa `TrPopover`, `TrItem`/`TrItemGroup`, `TrCalendar`, `TrPicker`, `TrLabel`, `TrTappable`, `lib/src/helps/`) → **Onda 4** (`Navigation` usa `TrTappable`, `TrFocusedOutline`, `TrPopover`, `TrCollapsible`, `TrDivider`).
3. **Fluxo no Catálogo `example/`**:
   - `main.dart` mantém `ThemeMode` em `StatefulWidget` raiz e fornece `GoRouter` (`createAppRouter`) com `ShellRoute` envolvendo `DocumentationShellPage`.
   - `DocumentationShellPage` carrega `getMenuSections(...)` em `menu_model.dart`, mapeia `itemId ↔ routePath` via `RouteMapping` e renderiza o conteúdo na página do componente.
   - Cada `<componente>_page.dart` sincroniza `TabController` com `GoRouterState.of(context).uri.queryParameters['tab']`, renderizando os widgets da subpasta `<componente>/` (`*_overview.dart`, abas específicas, `*_code.dart`, `*_accessibility.dart`).

### 3.4 Visão em Árvore

```text
trama_ui/
├── NOTICE                                                          [N]
├── pubspec.yaml                                                    [R]
├── lib/
│   ├── trama_ui.dart                                               [M]
│   └── src/
│       ├── theme/tr_theme.dart                                     [R]
│       ├── tokens/                                                 [R]
│       ├── iconography/                                            [R]
│       ├── helps/                                                  [R]
│       ├── localization/
│       │   ├── localization.dart                                   [N]
│       │   └── tr_localizations.dart                               [N]
│       └── components/
│           ├── components.dart                                     [M]
│           ├── _internal/
│           │   ├── internal.dart                                   [N]
│           │   ├── tr_local_date.dart                              [N]
│           │   ├── tr_local_time.dart                              [N]
│           │   ├── tr_date_range.dart                              [N]
│           │   ├── tr_widget_state_helpers.dart                    [N]
│           │   └── tr_focus_and_portal_helpers.dart                [N]
│           ├── _legacy/
│           │   ├── legacy.dart                                     [N]
│           │   ├── tr_legacy_button.dart                           [N]
│           │   ├── tr_legacy_card.dart                             [N]
│           │   ├── tr_legacy_scaffold.dart                         [N]
│           │   ├── tr_legacy_text_field.dart                       [N]
│           │   ├── tr_legacy_bottom_navigation_bar.dart            [N]
│           │   └── tr_legacy_pagination.dart                       [N]
│           ├── collapsible/                                        [N] (Onda 1 - Foundation)
│           ├── focused_outline/                                    [N] (Onda 1 - Foundation)
│           ├── portal/                                             [N] (Onda 1 - Foundation)
│           ├── tappable/                                           [N] (Onda 1 - Foundation)
│           ├── divider/                                            [N] (Onda 1 - Layout)
│           ├── resizable/                                          [N] (Onda 1 - Layout)
│           ├── scaffold/                                           [N] (Onda 1 - Layout)
│           ├── alert/                                              [N] (Onda 1 - Feedback)
│           ├── progress/                                           [N] (Onda 1 - Feedback)
│           ├── context_menu/                                       [N] (Onda 2 - Overlay)
│           ├── dialog/                                             [N] (Onda 2 - Overlay)
│           ├── sheet/                                              [N] (Onda 2 - Overlay)
│           ├── persistent_sheet/                                   [N] (Onda 2 - Overlay)
│           ├── popover/                                            [N] (Onda 2 - Overlay)
│           ├── popover_menu/                                       [N] (Onda 2 - Overlay)
│           ├── tooltip/                                            [N] (Onda 2 - Overlay)
│           ├── toast/                                              [N] (Onda 2 - Overlay)
│           ├── tile/                                               [N] (Onda 2 - Tile)
│           ├── tile_group/                                         [N] (Onda 2 - Tile)
│           ├── select_tile_group/                                  [N] (Onda 2 - Tile)
│           ├── select_menu_tile/                                   [N] (Onda 2 - Tile)
│           ├── accordion/                                          [N] (Onda 2 - Data Presentation)
│           ├── avatar/                                             [N] (Onda 2 - Data Presentation)
│           ├── badge/                                              [N] (Onda 2 - Data Presentation)
│           ├── calendar/                                           [N] (Onda 2 - Data Presentation)
│           ├── card/                                               [N] (Onda 2 - Data Presentation)
│           ├── item/                                               [N] (Onda 2 - Data Presentation)
│           ├── item_group/                                         [N] (Onda 2 - Data Presentation)
│           ├── line_calendar/                                      [N] (Onda 2 - Data Presentation)
│           ├── autocomplete/                                       [N] (Onda 3 - Form)
│           ├── button/                                             [N] (Onda 3 - Form)
│           ├── checkbox/                                           [N] (Onda 3 - Form)
│           ├── date_field/                                         [N] (Onda 3 - Form)
│           ├── label/                                              [N] (Onda 3 - Form)
│           ├── picker/                                             [N] (Onda 3 - Form)
│           ├── radio/                                              [N] (Onda 3 - Form)
│           ├── multi_select/                                       [N] (Onda 3 - Form)
│           ├── otp_field/                                          [N] (Onda 3 - Form)
│           ├── select/                                             [N] (Onda 3 - Form)
│           ├── select_group/                                       [N] (Onda 3 - Form)
│           ├── slider/                                             [N] (Onda 3 - Form)
│           ├── switch/                                             [N] (Onda 3 - Form)
│           ├── text_field/                                         [M] (Onda 3 - Form)
│           ├── text_form_field/                                    [N] (Onda 3 - Form)
│           ├── time_field/                                         [N] (Onda 3 - Form)
│           ├── time_picker/                                        [N] (Onda 3 - Form)
│           ├── bottom_navigation_bar/                              [N] (Onda 4 - Navigation)
│           ├── breadcrumb/                                         [N] (Onda 4 - Navigation)
│           ├── header/                                             [N] (Onda 4 - Navigation)
│           ├── pagination/                                         [M] (Onda 4 - Navigation)
│           ├── sidebar/                                            [N] (Onda 4 - Navigation)
│           ├── tabs/                                               [N] (Onda 4 - Navigation)
│           ├── tr_chosen.dart                                      [M] (@Deprecated)
│           ├── tr_selection_group.dart                             [M] (@Deprecated)
│           ├── tr_app_bar.dart                                     [M] (@Deprecated)
│           ├── top_snackbar/tr_top_snackbar.dart                   [M] (@Deprecated)
│           └── side_menu/                                          [M] (@Deprecated)
├── example/
│   ├── pubspec.yaml                                                [R]
│   ├── lib/
│   │   ├── main.dart                                               [M]
│   │   ├── app_router.dart                                         [M]
│   │   ├── shell_page.dart                                         [M]
│   │   ├── data/models/menu_model.dart                             [M]
│   │   └── presentation/
│   │       ├── widgets/
│   │       │   ├── documentation_widgets.dart                      [R]
│   │       │   ├── do_and_dont_widgets.dart                        [R]
│   │       │   └── component_doc_tabs_scaffold.dart                [N]
│   │       └── pages/
│   │           ├── pages.dart                                      [M]
│   │           ├── foundation/   (<4>_page.dart + <4>/)            [N]
│   │           ├── layout/       (<3>_page.dart + <3>/)            [N]
│   │           ├── feedback/     (<2 novos>_page.dart + existentes)[M]
│   │           ├── overlay/      (<8>_page.dart + <8>/)            [N]
│   │           ├── tile/         (<4>_page.dart + <4>/)            [N]
│   │           ├── data_presentation/ (<8>_page.dart + <8>/)       [N]
│   │           ├── form/         (<17>_page.dart + <17>/)          [N]
│   │           ├── navigation/   (<6>_page.dart + <6>/)            [M]
│   │           ├── specialized/  (páginas de exclusivos de domínio)[N]
│   │           └── inputs/chosen_page.dart + chosen/               [R]
│   └── test/
│       ├── catalog_menu_and_routes_test.dart                       [N]
│       ├── component_pages_tabs_test.dart                          [N]
│       └── catalog_e2e_flow_test.dart                              [N]
└── test/
    ├── widget_test.dart                                            [M]
    ├── helpers/test_app.dart                                       [N]
    ├── theme/component_styles_inherit_test.dart                    [N]
    ├── accessibility/wcag_aa_components_test.dart                  [N]
    ├── compliance/
    │   ├── legacy_deprecation_audit_test.dart                      [N]
    │   └── license_and_autonomy_test.dart                          [N]
    └── components/
        ├── internal/local_date_time_and_l10n_test.dart             [N]
        ├── controllers_state_test.dart                             [N]
        ├── catalog_52_theme_matrix_test.dart                       [N]
        ├── waves_1_2_interactions_test.dart                        [N]
        ├── wave_3_forms_interaction_test.dart                      [N]
        ├── wave_4_navigation_test.dart                             [N]
        ├── legacy_transition_test.dart                             [N]
        └── preserved_legacy_features_test.dart                     [N]
```

Legenda: `[N]` Novo &nbsp; `[M]` Modificado &nbsp; `[R]` Referência

### 3.5 Arquivos a Criar

| Arquivo | Descrição | Camada |
|---------|-----------|--------|
| `NOTICE` | Atribuição formal da licença MIT do `duobaseio/forui` + commit SHA exato de referência | Compliance |
| `lib/src/localization/tr_localizations.dart` e `localization.dart` | Delegate de localização (`pt_BR` padrão + `en`) e strings para calendários, paginação, busca, erros e a11y | UI / i18n |
| `lib/src/components/_internal/{internal,tr_local_date,tr_local_time,tr_date_range,tr_widget_state_helpers,tr_focus_and_portal_helpers}.dart` | Utilitários internos puros em Dart SDK + `intl` sem novas dependências | UI / Util |
| `lib/src/components/_legacy/{legacy,tr_legacy_button,tr_legacy_card,tr_legacy_scaffold,tr_legacy_text_field,tr_legacy_bottom_navigation_bar,tr_legacy_pagination}.dart` | Preservação das 6 classes legadas com colisão anotadas com `@Deprecated` apontando o substituto | UI / Legacy |
| `lib/src/components/<componente>/{<componente>.dart,tr_<componente>.dart,tr_<componente>_style.dart[,tr_<componente>_controller.dart]}` (50 diretórios novos + evolução de `text_field/` e `pagination/`) | Implementação dos 52 componentes das 4 ondas (Onda 1: 9, Onda 2: 20, Onda 3: 17, Onda 4: 6), cada um com barrel, widget, estilo derivado de `TrTheme` e controller quando stateful | UI |
| `example/lib/presentation/widgets/component_doc_tabs_scaffold.dart` | Scaffold reutilizável de abas sincronizadas via `GoRouter` (`?tab=<id>`) espelhando `chosen_page.dart` | UI / Example |
| `example/lib/presentation/pages/<grupo>/<componente>_page.dart` + subpasta `<componente>/{<comp>_overview.dart,[especificas],<comp>_code.dart,<comp>_accessibility.dart}` (52 páginas + subpastas) | Documentação interativa e testável de cada um dos 52 componentes nos 8 grupos (`foundation`, `layout`, `feedback`, `overlay`, `tile`, `data_presentation`, `form`, `navigation`) | UI / Example |
| `example/lib/presentation/pages/specialized/` | Reorganização/ponte para páginas dos componentes exclusivos de domínio (`DataTable`, `Timeline`, `PDF Viewer`, `ProductCard`, etc.) | UI / Example |
| `test/helpers/test_app.dart` + 11 arquivos de suíte em `test/` e 3 arquivos em `example/test/` | Cobertura dos 28 casos de teste (`CT-001` a `CT-028`) definidos na Seção 18 | Testes |

### 3.6 Arquivos a Modificar

| Arquivo | Modificação | Motivo |
|---------|-------------|--------|
| `lib/trama_ui.dart` | Exportar `src/localization/localization.dart` e manter barrel limpo com todos os novos componentes e `_legacy/` | Expor API pública unificada do pacote |
| `lib/src/components/components.dart` | Exportar os 52 barrels `lib/src/components/<componente>/<componente>.dart` e `_legacy/legacy.dart`; remover exports diretos substituídos pelos novos canônicos | Registrar os 52 componentes sem colisão de símbolos |
| `lib/src/components/text_field/tr_text_field.dart` e `lib/src/components/pagination/tr_pagination.dart` | Evoluir para o padrão `Tr<Comp>Style.inherit(TrTheme)` preservando factories BR (`cpf`, `phone`, `email`, `cpfOrCnpj`, `password`) e movendo implementações antigas para `_legacy/` | Substituição limpa com preservação de recursos úteis (RN-03) |
| `lib/src/components/{tr_chosen.dart,tr_selection_group.dart,tr_app_bar.dart,top_snackbar/tr_top_snackbar.dart,side_menu/tr_side_menu.dart,side_menu/tr_expandable_side_menu.dart}` | Adicionar anotação `@Deprecated('Use Tr<Substituto>...')` nas classes públicas sem colisão | Período de transição formal (CA-03) |
| `lib/src/components/{tr_button.dart,tr_card.dart,tr_scaffold.dart,tr_bottom_navigation_bar.dart}` | Migrar implementações legadas para `_legacy/tr_legacy_*.dart` e direcionar/substituir pelos diretórios canônicos `button/`, `card/`, `scaffold/`, `bottom_navigation_bar/` | Evitar colisão de símbolos mantendo compatibilidade de transição |
| `example/lib/main.dart` | Registrar `TrLocalizations.delegate` e `GlobalMaterialLocalizations`/`GlobalWidgetsLocalizations`/`GlobalCupertinoLocalizations` (ou suporte `pt_BR`/`en`) no `MaterialApp.router` | Habilitar localização dos componentes no catálogo |
| `example/lib/data/models/menu_model.dart` | Substituir grupos legados (`botoes`, `inputs`, `containers`, `listas`) pelos 8 grupos temáticos + `especializados`, alocando os 52 novos componentes e realocando os exclusivos | Taxonomia unificada do menu lateral (RN-04, CA-05, CA-06) |
| `example/lib/app_router.dart` | Cadastrar rotas dos 52 componentes em `AppRoutes`, `RouteMapping` e `GoRoute`s (corrigindo o slug acentuado `'paginação'` → `'paginacao'`) | Navegação e deep-links `?tab=` para todos os 52 componentes (CA-05, CA-07) |
| `example/lib/shell_page.dart` | Conectar `getMenuSections` atualizado e suporte compacto (drawer/menu responsivo) | Navegação desktop e compacta no catálogo (CA-05, CA-08) |
| `example/lib/presentation/pages/pages.dart` | Exportar páginas novas e reorganizadas | Barrel interno de páginas do `example/` |
| `test/widget_test.dart` | Atualizar testes de `TrCard`/`TrButton` e adicionar caso `CT-006` (fallback de `TrTheme.of(context)`) | Garantir continuidade da suíte existente |

### 3.7 Arquivos de Referência (somente leitura)

| Arquivo | Motivo da Consulta |
|---------|--------------------|
| `AGENTS.md` | Convenções do projeto, comando de testes (`flutter test`) e lint (`flutter analyze`) |
| `README.md` | Convenções de prefixo `Tr*`, `TrTokens` e `TrTheme.of(context)` |
| `pubspec.yaml` e `example/pubspec.yaml` | Inventário de dependências existentes (proibido adicionar `forui` ou dependências pesadas novas) |
| `lib/src/theme/tr_theme.dart` e `lib/src/tokens/*.dart` | Contrato completo de tokens consumido por `Tr<Comp>Style.inherit(TrTheme)` |
| `lib/src/iconography/*.dart` | Ícones canônicos `TrIcons`/`TrIcon` usados nos 52 componentes |
| `lib/src/helps/**/*.dart` | Máscaras e formatters brasileiros (`TrBrazilDocumentMasks`, `TrBrazilPhoneTextInputFormatter`, `TrBrazilCpfCnpjFormatter`) a preservar em `TrTextField` |
| `example/lib/presentation/pages/inputs/chosen_page.dart` e `chosen/*.dart` | Modelo estrutural e visual de página documental com abas (`?tab=`), `Visão Geral`, `Código` e `Acessibilidade` |
| `example/lib/presentation/widgets/{documentation_widgets,do_and_dont_widgets}.dart` | Blocos visuais reutilizáveis nas páginas de documentação |

---

## 4. Fluxos de Interface

### 4.1 Mapa de Telas / Rotas

| Rota (`example/`) | Tela / Página | Acesso | Descrição |
|-------------------|---------------|--------|-----------|
| `/inicio`, `/como-usar`, `/tokens`, `/principios` | Introdução (`HomePage`, etc.) | Público | Seção introdutória existente preservada |
| `/cores`, `/tipografia`, `/espacamento`, `/bordas`, `/sombras` | Fundamentos (`Theme`) | Público | Páginas de tokens existentes preservadas |
| `/catalogo-icones`, `/botao-icone` | Iconografia | Público | Catálogo de ícones e `TrIconButton` preservados |
| `/foundation/{collapsible,focused-outline,portal,tappable}` | 4 páginas de **Foundation** (Onda 1) | Público | Páginas com abas (`?tab=overview\|variants\|code\|accessibility`) |
| `/layout/{divider,resizable,scaffold}` (+ `/layout/grade-layout`, `/layout/grade-visualizacao`) | 3 páginas de **Layout** (Onda 1) + exclusivos de layout | Público | Páginas com abas; `Scaffold` documenta também `TrFixedBottomBar` |
| `/feedback/{alert,progress}` (+ `/feedback/esqueleto`, `/feedback/estado-vazio`) | 2 páginas de **Feedback** (Onda 1) + exclusivos (`Skeleton`, `EmptyState`) | Público | Páginas com abas e demos ao vivo em claro/escuro |
| `/overlay/{context-menu,dialog,sheet,persistent-sheet,popover,popover-menu,tooltip,toast}` | 8 páginas de **Overlay** (Onda 2) | Público | Demos interativos de abertura/fechamento, posicionamento e focus trap |
| `/tile/{tile,tile-group,select-tile-group,select-menu-tile}` | 4 páginas de **Tile** (Onda 2) | Público | Listas, divisores, seleção única/múltipla e menus em tile |
| `/data-presentation/{accordion,avatar,badge,calendar,card,item,item-group,line-calendar}` (+ `/data-presentation/carrossel`, `/data-presentation/chip-categoria`) | 8 páginas de **Data Presentation** (Onda 2) + exclusivos com encaixe natural | Público | Interações de calendário, acordeão, cartões e itens |
| `/form/{autocomplete,button,checkbox,date-field,label,picker,radio,multi-select,otp-field,select,select-group,slider,switch,text-field,text-form-field,time-field,time-picker}` (+ `/form/campo-busca`) | 17 páginas de **Form** (Onda 3) + `SearchField` | Público | Demos com validação `Form`, máscaras BR (`TextField`) e busca/grupos (`Select`/`MultiSelect`) |
| `/navigation/{bottom-navigation-bar,breadcrumb,header,pagination,sidebar,tabs}` (+ `/navigation/indicador-passos`) | 6 páginas de **Navigation** (Onda 4) + `StepIndicator` | Público | Navegação inferior, trilhas, paginação (slug `pagination` sem acento), sidebar e abas |
| `/especializados/{data-table,timeline,pdf-viewer,exemplos}` | Seção **Especializados** e **Exemplos** | Público | Componentes exclusivos de negócio do `trama_ui` |

### 4.2 Navegação e Deep Links

- **Solução**: `GoRouter` (`go_router: ^14.8.1`) já utilizado em `example/lib/app_router.dart`, com `ShellRoute` envolvendo `DocumentationShellPage`.
- **Deep links de abas**: toda página de componente aceita query parameter `?tab=<id>` (padrão de `chosen_page.dart`), com IDs canônicos obrigatórios `overview`, `code`, `accessibility` e IDs específicos conforme o componente (ex.: `variants`, `single`, `multiple`, `groups`, `masks`).
- **Fallback determinístico**:
  - Query param `?tab=` ausente, vazio ou desconhecido faz fallback seguro para índice `0` (`overview` — `Visão Geral`) sem lançar `RangeError`.
  - Rotas inexistentes redirecionam com segurança via `errorBuilder` / fallback do `GoRouter` para `HomePage` (`/inicio`).
- **Menu responsivo**: em larguras `>= 900px`, sidebar lateral fixa colapsável; em larguras `< 900px` (mobile/compacto), acesso via `Drawer` no cabeçalho mantendo todas as categorias navegáveis.

---

## 5. Comportamento Visual e Estados da UI

### 5.1 Estados por Tela / Componente

| Tela / Componente | Loading | Sucesso | Erro | Vazio | Offline |
|-------------------|---------|---------|------|-------|---------|
| **Controles de Ação** (`TrButton`, `TrTappable`, `TrTile`) | `TrButton(isLoading: true)` exibe indicador de progresso com cor contrastante e bloqueia `onPressed` | Estados `default`, `hovered`, `pressed`, `focused` (com `TrFocusedOutline`) e `disabled` via `Tr<Comp>Style` | Variante `destructive` usando `TrColors.error`/`onError` | N/A | N/A (UI pura) |
| **Campos de Formulário** (`TrTextField`, `TrTextFormField`, `TrDateField`, `TrTimeField`, `TrOtpField`, `TrAutocomplete`, `TrSelect`, `TrMultiSelect`) | Estado de carregamento opcional no prefixo/sufixo ou lista de sugestões (`TrAutocomplete`) | Borda/texto ativos com `TrColors.primary`/`onSurface`, valor preenchido e seleção destacada | Borda e texto auxiliar em `TrColors.error` via `FormField` validator ou propriedade `error` | Placeholder em `TrColors.onSurfaceVariant`; listas filtradas sem match exibem mensagem localizada de `TrLocalizations` | N/A (UI pura) |
| **Overlays & Feedback** (`TrDialog`, `TrSheet`, `TrPersistentSheet`, `TrPopover`, `TrToast`, `TrAlert`, `TrProgress`) | `TrProgress` indeterminado ou determinado (`0.0..1.0`) | Exibição na camada de overlay (`TrPortal`/modal route) com `TrColors.scrim` quando modal e `TrShadows` | `TrAlert` e `TrToast` variante destrutiva/erro usando `TrColors.errorContainer`/`onErrorContainer`/`error` | Toast/popover sem conteúdo fecha/descarta graciosamente | N/A (UI pura) |
| **Dados & Navegação** (`TrAccordion`, `TrCalendar`, `TrLineCalendar`, `TrCard`, `TrPagination`, `TrSidebar`, `TrTabs`, `TrBreadcrumb`) | N/A (consumidor pode combinar com `TrSkeleton` já existente) | Seleção ativa destacada com `TrColors.primary`/`primaryContainer`, datas desabilitadas em `TrColors.disabled` | N/A (limites de página/índice bloqueados com segurança) | Grupos vazios (`TrItemGroup`, `TrTileGroup`) renderizam container sem divisores órfãos | N/A (UI pura) |
| **Páginas do Catálogo `example/`** | Renderização imediata síncrona (dados estáticos locais) | Barra de abas + playground interativo + alternância instantânea `TrTheme.light()`/`TrTheme.dark()` | Query `?tab=` inválida cai em `Visão Geral`; rota inválida cai em `HomePage` | Busca vazia nos demos de `TrSelect`/`TrAutocomplete` exibe estado vazio localizado | 100% funcional offline (sem chamadas de rede) |

### 5.2 Transições e Feedback Visual

- **Animações nativas Flutter**: `AnimationController` + `CurvedAnimation` / `AnimatedContainer` / `SizeTransition` para `TrCollapsible`, `TrAccordion`, `TrDialog`, `TrSheet`, `TrPopover`, `TrTooltip`, `TrToast`, `TrSwitch`, `TrCheckbox`, `TrTabs` — respeitando `MediaQuery.disableAnimationsOf(context)` (acessibilidade para movimento reduzido).
- **Feedback de toque e foco**: `TrTappable` gerencia estados `hovered`, `pressed`, `focused` e `disabled` com bounce/escala opcional e `HapticFeedback.selectionClick()` opcional em mobile; `TrFocusedOutline` desenha anel de foco apenas em navegação por teclado/foco visível (`FocusHighlightMode.traditional` ou configurável).
- **Alternância claro/escuro**: `TrTheme.lerp` já implementado em `lib/src/theme/tr_theme.dart` garante transição suave de cores e estilos ao alternar `ThemeMode` no `MaterialApp`.

---

## 6. Gestão de Estado

### 6.1 Solução Escolhida

**`ChangeNotifier` e `ValueNotifier` nativos do Flutter** — zero dependência de gerenciadores externos (sem BLoC, Riverpod, Provider ou GetX) na biblioteca `trama_ui`, garantindo máxima portabilidade para qualquer app consumidor independentemente da arquitetura de estado adotada por ele.

### 6.2 Estrutura de Controllers (`ChangeNotifier` / `ValueNotifier`)

| Controller | Estado Gerenciado | Eventos / Ações |
|------------|-------------------|-----------------|
| `TrAccordionController` | `Set<int>` de índices expandidos + `min`/`max` permitidos | `toggle(index)`, `expand(index)`, `collapse(index)` |
| `TrSelectController<T>` / `TrMultiSelectController<T>` | Valor selecionado (`T?`) ou conjunto (`Set<T>`) + filtro de busca | `select(value)`, `toggle(value)`, `clear()`, `dispose()` |
| `TrAutocompleteController` | `TextEditingController` + popover de sugestões | `select(option)`, `clear()` |
| `TrCalendarController` / `TrLineCalendarController` | `TrLocalDate` selecionada ou `TrDateRange` + mês exibido | `select(date)`, `nextMonth()`, `previousMonth()` |
| `TrDateFieldController` / `TrTimeFieldController` | `TrLocalDate?` / `TrLocalTime?` sincronizado com input textual | `setValue()`, `clear()`, validação de parse |
| `TrPickerController` / `TrTimePickerController` | Índices ativos das rodas (`FixedExtentScrollController` internos) | `jumpTo()`, `animateTo()`, `value` |
| `TrPopoverController` / `TrTooltipController` | Estado visível/oculto (`bool`) + animação do `OverlayPortalController` | `show()`, `hide()`, `toggle()` |
| `TrResizableController` | Proporções normalizadas (`List<double>` somando `1.0`) + `minExtent` | `resize(index, delta)`, `reset()` |
| `TrSliderController` | Valor contínuo ou intervalo (`min..max`, `step`, seleção) | `setValue()`, `increment()`, `decrement()` |
| `TrTabsController` / `TrPaginationController` | Índice/página atual (`int`) + total de itens | `select(index)`, `next()`, `previous()` |
| `TrSidebarController` | Estado expandido/recolhido + grupos abertos | `toggle()`, `toggleGroup(id)` |

> **Ciclo de vida obrigatório**: quando o consumidor não passa controller externo, o widget cria um controller interno e chama `dispose()` automaticamente no `State.dispose()`; quando passado externamente, o consumidor mantém a posse do ciclo de vida.

### 6.3 Persistência de Estado

**N/A** — `trama_ui` é uma biblioteca puramente de UI sem camada de persistência local (`SharedPreferences`/`Hive`/`SQLite`). No `example/`, o estado de `ThemeMode` e abas vive em memória e na URL do `GoRouter`.

---

## 7. Integração com APIs

### 7.1 Endpoints Consumidos

**N/A** — biblioteca de Design System puramente visual e interativa; nenhum dos 52 componentes nem o catálogo `example/` realizam chamadas HTTP ou consomem endpoints externos.

### 7.2 Contratos / DTOs

**N/A** — sem DTOs de rede. Os dados de exemplo no catálogo `example/` utilizam fixtures estáticas em memória.

### 7.3 Cliente HTTP

**N/A** — sem cliente HTTP.

---

## 8. Sincronização de Dados (Offline-First)

### 8.1 Estratégia de Sincronização

**N/A** — não há sincronização com servidor remoto; tanto os componentes quanto o catálogo `example/` operam 100% localmente/offline por natureza.

### 8.2 Banco Local

**N/A** — sem banco de dados local.

### 8.3 Resolução de Conflitos

**N/A** — sem sincronização de dados.

### 8.4 Versionamento de Schema Local

**N/A** — sem schema de banco local.

---

## 9. Integração com Hardware

### 9.1 Capacidades Necessárias

**N/A** — nenhum dos 52 componentes incorporados acessa câmera, Bluetooth, GPS, biometria, NFC ou impressora (apenas `HapticFeedback` padrão do Flutter SDK quando habilitado em interações táteis, que não requer permissão de runtime).

### 9.2 Plugins / SDKs

**N/A** — nenhum plugin de hardware é adicionado por esta feature.

### 9.3 Configurações Específicas

**N/A** — nenhuma alteração necessária em `Info.plist` ou `AndroidManifest.xml`.

---

## 10. Gerenciamento de Erros

| Tipo | Origem | Tratamento UI | Fallback |
|------|--------|---------------|----------|
| **Validação de formulário** | `FormField.validator` em `TrTextFormField`, `TrDateField`, `TrTimeField`, `TrOtpField`, `TrSelect`, `TrCheckbox` | Mensagem inline abaixo do campo + borda em `TrColors.error` | Mantém valor digitado para correção do usuário sem perder foco |
| **Parse inválido de data/hora/máscara** | Entrada malformada em `TrDateField`, `TrTimeField`, `TrTextField.cpf/phone/cpfOrCnpj` ou `TrLocalDate`/`TrLocalTime` | Máscaras descartam caracteres não numéricos/excedentes; `TrDateField`/`TrTimeField` exibem erro localizado sem emitir objeto inválido | `TrLocalDate`/`TrLocalTime` lançam `ArgumentError`/`RangeError` em construções programáticas inválidas |
| **Tema ausente no `BuildContext`** | App consumidor não registrou `TrTheme` em `ThemeData.extensions` | `TrTheme.of(context)` resolve fallback automático alinhado ao `Brightness` ativo | Nunca retorna `null` nem lança `NullCheckOperator` |
| **Locale não suportado** | `TrLocalizations` consultado sob locale fora de `pt_BR`/`en` | Fallback transparente para `pt_BR` | Rótulos em português brasileiro sem exceção |
| **Limites de controller / rota inválida (`example/`)** | Índices fora de faixa em controllers; `?tab=` desconhecido ou rota inexistente no `GoRouter` | Controllers aplicam `RangeError`/`AssertionError` ou clamp conforme contrato; `?tab=` inválido abre `Visão Geral`; rota inválida abre `HomePage` | Estado permanece íntegro sem crash de UI |

> Sem acoplamento a SDKs de error tracking (Sentry/Crashlytics) — responsabilidade exclusiva do app consumidor.

---

## 11. Segurança

### 11.1 Storage Seguro

**N/A** — a biblioteca não armazena tokens, credenciais ou dados pessoais (PII).

### 11.2 Detecção de Ambiente Inseguro

**N/A** — biblioteca de componentes de UI; políticas de root/jailbreak pertencem ao app consumidor.

### 11.3 Comunicação

**N/A** — sem comunicação de rede.

### 11.4 Validação de Input

- `TrTextField.password` mantém `obscureText: true` por padrão, `autocorrect: false` e `enableSuggestions: false`, com alternância explícita pelo usuário.
- `TrOtpField` aceita filtragem configurável (padrão numérico via `FilteringTextInputFormatter.digitsOnly`) e suporte a colagem segura de código completo.
- Factories brasileiras (`TrTextField.cpf`, `.phone`, `.cpfOrCnpj`, `.email`) reutilizam os formatters determinísticos de `lib/src/helps/` evitando entrada fora do padrão esperado.

---

## 12. Performance

### 12.1 Métricas Alvo

- **Cold start**: sem impacto mensurável (zero I/O ou inicialização pesada no boot; inicialização lazy de `TrLocalizations` e estilos).
- **Frame budget**: manter **60fps / 120fps** (< 16ms / < 8ms por frame) em animações de `TrCollapsible`, `TrAccordion`, `TrSheet`, `TrPopover`, `TrCalendar` e scroll de listas (`TrTileGroup`, `TrItemGroup`, `TrSelect`).
- **Uso de memória**: descarte obrigatório de todos os `AnimationController`, `FocusNode`, `TextEditingController`, `ScrollController` e `Timer` (especialmente em `TrToast` e `TrTooltip`) em `State.dispose()` — zero memory leaks ou timers pendentes em testes.
- **Battery**: animações executadas apenas durante transições ativas (sem tickers infinitos fora de `TrProgress` indeterminado visível).

### 12.2 Estratégias

- **Construção enxuta de estilos**: evitar alocação desnecessária fora de `build`, utilizando `const` em valores padrão de tokens e `TrTheme.of(context)` direto (lookup O(1) em `ThemeData.extensions`).
- **Virtualização em listas longas**: `TrSelect`, `TrMultiSelect`, `TrAutocomplete`, `TrPicker` e `TrLineCalendar` utilizam builders lazy (`ListView.builder` / `SliverList` / `ListWheelScrollView.useDelegate`) para grandes conjuntos de opções.
- **Overlays sob demanda**: `TrPortal`, `TrPopover`, `TrTooltip` e `TrContextMenu` usam `OverlayPortal` nativo do Flutter — o conteúdo do overlay só é montado quando visível.
- **Zero dependências externas novas**: preserva tempo de compilação e tree-shaking nativo do Dart.

### 12.3 Tamanho do App

- **Tree-shaking natural**: cada componente reside em pasta própria (`lib/src/components/<componente>/`) sem registros globais obrigatórios no `TrTheme`, permitindo que o compilador Dart elimine em builds release qualquer componente não importado/utilizado pelo app consumidor.

---

## 13. Internacionalização (i18n)

### 13.1 Idiomas Suportados

- **Default**: Português Brasileiro (`pt_BR`)
- **Adicionais**: Inglês (`en`)

### 13.2 Solução

- **`TrLocalizations` (`lib/src/localization/tr_localizations.dart`)** + `TrLocalizationsDelegate` integrado a `Localizations.of<TrLocalizations>(context, TrLocalizations)` com fallback determinístico para `TrLocalizationsPtBr` quando o delegate não estiver registrado ou o locale não for suportado.
- Utiliza `intl: ^0.20.2` (já presente no `pubspec.yaml`) para formatação de nomes de meses, dias da semana e padrões regionais de data/hora.
- Rótulos cobertos: meses/dias abreviados (`TrCalendar`, `TrLineCalendar`), botões de paginação (`Anterior`/`Próxima` × `Previous`/`Next`), placeholder e estado vazio de busca (`TrSelect`, `TrMultiSelect`, `TrAutocomplete`), mensagens padrão de erro de data/hora inválida (`TrDateField`, `TrTimeField`), rótulos semânticos de fechar/expandir/recolher (`TrDialog`, `TrSheet`, `TrAccordion`, `TrToast`).

### 13.3 Considerações Regionais

- **Datas e horas**: `pt_BR` usa `dd/MM/yyyy` e formato 24h por padrão; `en` usa `MM/dd/yyyy` e suporta 12h/24h configurável em `TrTimeField`/`TrTimePicker`.
- **RTL**: componentes utilizam `EdgeInsetsDirectional`, `AlignmentDirectional` e `TextDirection` via `Directionality.of(context)` sempre que aplicável.
- **Tamanhos de string**: layouts estruturais (`TrHeader`, `TrTile`, `TrButton`, `TrAlert`, `TrDialog`) aplicam `Expanded`/`Flexible` e `TextOverflow.ellipsis` ou quebra controlada para tolerar `TextScaler` até `2.0x` em viewports estreitos (`320px`).

---

## 14. Acessibilidade (a11y)

### 14.1 Padrão Alvo

**WCAG 2.1 AA** + conformidade nativa com leitores de tela **TalkBack (Android)**, **VoiceOver (iOS/macOS)** e navegação por teclado em Web/Desktop.

### 14.2 Práticas Aplicadas

- **Semântica explícita**: todos os controles interativos expõem `Semantics` com papel e estado (`button`, `toggled`, `checked`, `selected`, `enabled`, `label`, `hint`, `liveRegion` para `TrAlert` e `TrToast`).
- **Foco e teclado**: `TrFocusedOutline` aplicado a controles focáveis, `FocusTraversalGroup` em grupos (`TrTileGroup`, `TrSelectGroup`, `TrTabs`, `TrPagination`), **focus trap** via `FocusScope` em modais (`TrDialog`, `TrSheet`) e fechamento por tecla `Escape` em overlays dismissíveis.
- **Área mínima de toque**: controles interativos respeitam área mínima de `44x44pt` (iOS) / `48x48dp` (Android) ou área expandida de hit-test sem comprometer o visual compacto.
- **Contraste e escala de fonte**: todos os pares texto/fundo respeitam contraste mínimo WCAG AA (4.5:1 texto normal, 3:1 texto grande/controles) em `TrTheme.light()` e `TrTheme.dark()`, sem overflow sob `TextScaler.linear(2.0)`.
- **Movimento reduzido**: animações respeitam `MediaQuery.disableAnimationsOf(context)`.

### 14.3 Auditoria

- **Automatizada em testes**: `flutter_test` com `tester.ensureSemantics()`, `meetsGuideline(androidTapTargetGuideline)` e `meetsGuideline(textContrastGuideline)` (cobertos em `CT-023` e `CT-024`).
- **Documental obrigatória**: aba `Acessibilidade` em cada uma das 52 páginas do `example/` detalhando atalhos de teclado, papéis semânticos e boas práticas (usando `do_and_dont_widgets.dart`).

---

## 15. Feature Flags

### 15.1 Solução

**N/A** — biblioteca de Design System sem mecanismo de feature flags em runtime. A liberação gradual ocorre via versionamento e entregas incrementais nas 4 ondas.

### 15.2 Flags Envolvidas

| Flag | Propósito | Escopo | Default |
|------|-----------|--------|---------|
| N/A | Nenhuma flag de runtime aplicável | — | — |

---

## 16. Mapeamento de User Stories para Definições Técnicas

| User Story (PRD) | Definição Técnica | Componentes / Telas Envolvidos |
|------------------|-------------------|--------------------------------|
| **US-01** (52 componentes nas 8 categorias) | Port dos 52 componentes em `lib/src/components/<nome_componente>/` organizados em 4 ondas, apoiados por `_internal/` e `TrLocalizations`, exportados em `lib/src/components/components.dart` e `lib/trama_ui.dart` | Todos os 52 componentes `Tr*` + `_internal/` + `TrLocalizations` |
| **US-02** (Adaptação integral a tema claro/escuro e tokens) | Padrão `Tr<Componente>Style.inherit(TrTheme)` consumindo `TrTheme.of(context)` (`TrColors`, `TrTypography`, `TrSpacing`, `TrBorderRadius`, `TrShadows`) + `TrIcons`, com override opcional via parâmetro `style` | Todas as 52 classes `Tr<Comp>Style` + `lib/src/theme/tr_theme.dart` |
| **US-03** (Transição dos ~10 legados + preservação de recursos extras) | Classes com colisão preservadas em `lib/src/components/_legacy/tr_legacy_*.dart` com `@Deprecated`; sem colisão anotadas in-place com `@Deprecated`; recursos extras (`TrTextField.cpf/phone/email/cpfOrCnpj/password`, `TrFixedBottomBar`, `TrButton.isLoading`, busca/grupos em `TrSelect`/`TrMultiSelect`) incorporados aos novos canônicos | `_legacy/*`, `TrChosen`, `TrSelectionGroup`, `TrTopSnackbar`, `TrSideMenu`, `TrExpandableSideMenu`, `TrAppBar`, `TrTextField`, `TrScaffold`, `TrButton`, `TrSelect`, `TrMultiSelect` |
| **US-04** (Menu lateral reorganizado nas 8 categorias + Especializados) | Refatoração de `menu_model.dart`, `app_router.dart` (incluindo correção do slug `paginacao`) e `shell_page.dart` substituindo grupos legados pelos 8 grupos temáticos + `Especializados`, mantendo `Introdução`, `Fundamentos`, `Iconografia` e `Exemplos` | `example/lib/data/models/menu_model.dart`, `example/lib/app_router.dart`, `example/lib/shell_page.dart` |
| **US-05** (Páginas documentais com abas adaptativas completas) | Scaffold reutilizável `ComponentDocTabsScaffold` (espelhando `chosen_page.dart`) sincronizado com `?tab=<id>` + 52 páginas `*_page.dart` e subpastas com `Visão Geral`, específicas, `Código` e `Acessibilidade` | `example/lib/presentation/widgets/component_doc_tabs_scaffold.dart` + 52 páginas em `example/lib/presentation/pages/<8 grupos>/` |
| **US-06** (Homologação interativa de estados, tema e acessibilidade) | Playgrounds ao vivo em cada `*_overview.dart`, toggle global claro/escuro em `DocumentationShellPage`, conformidade WCAG 2.1 AA (`Semantics`, `TrFocusedOutline`, focus trap, hit area >= 44/48dp) | `example/lib/main.dart`, `shell_page.dart`, abas `*_overview.dart` e `*_accessibility.dart`, `TrFocusedOutline` |
| **US-07** (Entrega e validação em 4 ondas incrementais) | Sequenciamento acíclico em 4 ondas (9 → 20 → 17 → 6 componentes), com validação gate de matriz de tema (`CT-007`), abas (`CT-021`) e auditoria em filesystem (`CT-025`) ao término de cada onda | Onda 1 (`Foundation`+`Layout`+`Feedback`), Onda 2 (`Overlay`+`Tile`+`Data Presentation`), Onda 3 (`Form`), Onda 4 (`Navigation`) |
| **US-08** (Atribuição formal e autonomia sem `forui`) | Criação do arquivo `NOTICE` na raiz com licença MIT + commit SHA de referência de `duobaseio/forui`; zero dependência `forui` em `pubspec.yaml` e `example/pubspec.yaml`; auditoria automatizada em `CT-025`/`CT-026` | `NOTICE`, `pubspec.yaml`, `example/pubspec.yaml`, `lib/src/components/_internal/` |

---

## 17. Dependências Externas

| Tipo | Nome | Versão | Plataforma (iOS/Android/Cross) | Motivo |
|------|------|--------|-------------------------------|--------|
| Framework | `flutter` / Dart SDK | `sdk: ^3.11.4` | Cross (iOS, Android, Web, Desktop) | Framework base (já existente) |
| i18n | `intl` | `^0.20.2` | Cross | Formatação de datas/horas/nomes em `TrLocalizations` e `Calendar`/`DateField`/`TimeField` (já existente em `pubspec.yaml`) |
| Máscaras | `mask_text_input_formatter` | `^2.9.0` | Cross | Preservação das máscaras BR em `TrTextField` via `lib/src/helps/` (já existente em `pubspec.yaml`) |
| Iconografia | `phosphor_flutter` / `font_awesome_flutter` / `flutter_svg` | já fixadas em `pubspec.yaml` | Cross | Sistema `TrIcons`/`TrIcon` já existente no projeto |
| Navegação (`example/`) | `go_router` | `^14.8.1` | Cross | Rotas e query params `?tab=` do catálogo `example/` (já existente em `example/pubspec.yaml`) |
| Testes | `flutter_test` | SDK | Cross | Execução de testes unitários, de widget, integração e acessibilidade (já existente) |

> **Restrição aplicada**: **zero** novas dependências externas adicionadas ao `pubspec.yaml` ou `example/pubspec.yaml`.

---

## 18. Estratégia de Testes

> **Resumo**: 28 casos de teste | Unitários: 6 | Componente/Widget: 11 | Acessibilidade (Widget): 2 | Integração: 7 | E2E: 2
> **Padrão**: `flutter_test` (SDK nativo) no pacote raiz (`test/`) e no showcase (`example/test/`), seguindo os 7 gates de `agent-spec-testing-best-practices` (`invariant_first`, `owning_layer`, `real_execution`, `failure_means_fix_production`, `no_snapshot_without_contract`, `no_self_set_mock_assertion`, `negative_companion`). Convenção: `*_test.dart`, helper compartilhado `test/helpers/test_app.dart` (Builder/Object Mother). JSON lossless persistido em `docs/specs/features/componentes-forui/v1/_run/test-cases.json`.

### Rastreabilidade: Critérios de Aceite → Testes

| CA (PRD) | Descrição Resumida | Testes |
|----------|--------------------|--------|
| CA-01 | Todos os 52 componentes presentes, operacionais e nomeados com prefixo `Tr*` nas 8 categorias | CT-001, CT-002, CT-003, CT-004, CT-007, CT-008, CT-009, CT-010, CT-011, CT-012, CT-013, CT-014 |
| CA-02 | Alternância claro/escuro e customização de tokens atualizam todos os 52 componentes sem divergência | CT-005, CT-006, CT-007, CT-008, CT-027 |
| CA-03 | Componentes legados substituídos continuam funcionais com `@Deprecated` indicando o substituto | CT-015, CT-016 |
| CA-04 | Recursos extras úteis dos legados preservados nos novos canônicos sem regressão | CT-017, CT-018 |
| CA-05 | Menu lateral do catálogo exibe os 8 grupos temáticos + seções complementares com os 52 componentes | CT-019, CT-020, CT-027, CT-028 |
| CA-06 | Componentes exclusivos alocados na categoria natural ou na seção `Especializados` | CT-019, CT-020 |
| CA-07 | Cada uma das 52 páginas possui abas obrigatórias (`Visão Geral`, `Código`, `Acessibilidade`) + `?tab=` | CT-021, CT-022, CT-027, CT-028 |
| CA-08 | Interações ao vivo, estados, claro/escuro e acessibilidade WCAG 2.1 AA verificáveis no catálogo | CT-009, CT-010, CT-011, CT-012, CT-013, CT-014, CT-021, CT-023, CT-024, CT-027, CT-028 |
| CA-09 | Cada onda entrega 100% dos componentes (9, 20, 17, 6) com tema e página documental antes de dependentes | CT-001, CT-002, CT-003, CT-004, CT-007, CT-008, CT-009, CT-010, CT-011, CT-012, CT-013, CT-014, CT-021, CT-025 |
| CA-10 | Atribuição formal em `NOTICE` com licença/commit SHA e zero dependência `forui` no pacote | CT-025, CT-026 |

> **Cenários não cobertos deliberadamente**:
> - *Golden tests pixel-a-pixel dos 52 componentes em todas as plataformas*: excluído pelo Gate 5 (flakiness entre Skia/Impeller/OS); fidelidade visual validada via asserções determinísticas em tokens resolvidos de `TrTheme` (`CT-005`, `CT-007`) e guidelines de contraste/layout (`CT-008`, `CT-023`).
> - *Execução em emuladores/dispositivos físicos via `integration_test`/Patrol*: `example/pubspec.yaml` ainda não declara `integration_test`; `CT-027` e `CT-028` executam o app completo em memória com `GoRouter` real e ficam prontos para promoção a `example/integration_test/`.
> - *Verificação estática de tipos, lint e warnings de `@Deprecated`*: coberta pelo compilador Dart e `flutter analyze` (`flutter_lints: ^6.0.0`).
>
> **Recomendações do QA**:
> - Criar `test/helpers/test_app.dart` encapsulando `MaterialApp` com `TrTheme.light()`/`dark()`, `TrLocalizations.delegate` e tema customizado para eliminar boilerplate nas 4 ondas.
> - Rodar `CT-007`/`CT-008`, `CT-021` e `CT-025` como gate obrigatório ao final de cada onda (9 → 29 → 46 → 52).
> - Corrigir o slug acentuado pré-existente `AppRoutes.pagination = 'paginação'` → `'paginacao'` na Onda 1.
> - Opcionalmente adicionar `integration_test` (`sdk: flutter`) em `example/pubspec.yaml` na Onda 4 para promover `CT-027`/`CT-028` a navegador/emulador no CI.

---

### 18.1 Testes Unitários (e Componente / Acessibilidade)

#### Utilitários Internos & i18n: `TrLocalDate` / `TrLocalTime` / `TrLocalizations` (`test/components/internal/local_date_time_and_l10n_test.dart`)

Mock: Nenhum (lógica pura Dart SDK + `intl`).

| CT | Teste | CA | Objetivo | Input | Expected | Mock | Setup (caminho legítimo) |
|----|-------|----|----------|-------|----------|------|--------------------------|
| CT-001 | `local_date_time_and_l10n_valid_operations` | CA-01, CA-09 | `LocalDate`, `LocalTime` e `TrLocalizations` executam operações calendáricas/horárias e produzem rótulos determinísticos em `pt_BR` e `en` sem dependências externas | `LocalDate(2024,2,28)+1d`, `LocalDate(2026,12,31)+1d`, `LocalTime(8,30)` vs `23:59`, locales `pt_BR`/`en` | `2024-02-29`, `2027-01-01`, `compareTo < 0`, rótulos `'Anterior'/'Próxima'` (`pt_BR`) e `'Previous'/'Next'` (`en`) | — | — |
| CT-002 | `local_date_time_and_l10n_rejects_invalid_and_fallbacks` | CA-01, CA-09 | `LocalDate`, `LocalTime` e ranges rejeitam valores inválidos com erro explícito e `TrLocalizations` aplica fallback para `pt_BR` em locale não suportado | `2026-02-29`, `2026-13-01`, `24:00`, `12:60`, range `start > end`, locale `fr_FR` | `ArgumentError`/`RangeError` em cada construção inválida; `fr_FR` retorna rótulos idênticos a `pt_BR` | — | — |

#### Controllers Nativos (`ChangeNotifier` / `ValueNotifier`) (`test/components/controllers_state_test.dart`)

Mock: Nenhum (listeners contadores in-memory).

| CT | Teste | CA | Objetivo | Input | Expected | Mock | Setup (caminho legítimo) |
|----|-------|----|----------|-------|----------|------|--------------------------|
| CT-003 | `controllers_valid_state_transitions_and_notifications` | CA-01, CA-09 | Todo controller transiciona de estado deterministicamente e notifica listeners exatamente uma vez por mutação efetiva | Mutações válidas em `TrAccordionController`, `TrSelectController`, `TrMultiSelectController`, `TrCalendarController`, `TrTabsController`, `TrResizableController`, `TrPaginationController` | Estados finais exatos (`max:1` fecha índice 0, proporções somam `1.0`, etc.) e contagem exata de notificações | — | — |
| CT-004 | `controllers_reject_out_of_bounds_and_noop_mutations` | CA-01, CA-09 | Controllers bloqueiam índices fora de faixa, proporções abaixo de `minExtent` e mutações idempotentes sem notificações espúrias | `index: -1/3` em `TrTabsController(3)`, páginas `0/6` em `TrPaginationController(5)`, `delta: 0.95`, reaplicação de valor igual | Erro/clamp estrito mantendo limites válidos; soma de proporções `== 1.0`; `0` notificações em no-ops | — | — |

#### Estilos & Tema: `Tr<Comp>Style.inherit(TrTheme)` (`test/theme/component_styles_inherit_test.dart` e `test/widget_test.dart`)

Mock: Nenhum (`TrTheme.light()`, `TrTheme.dark()` e `ThemeData` reais).

| CT | Teste | CA | Objetivo | Input | Expected | Mock | Setup (caminho legítimo) |
|----|-------|----|----------|-------|----------|------|--------------------------|
| CT-005 | `component_styles_inherit_from_tr_theme_and_override` | CA-02 | Cada `Tr<Comp>Style.inherit(TrTheme)` deriva cores, tipografia, espaçamento, raios e sombras do `TrTheme` e prioriza override via `copyWith`/`style` | Amostra das 8 categorias sob `TrTheme.light()`, `TrTheme.dark()`, `customTheme(primary: 0xFF0EA5E9, radiusMd: 20)` e override `0xFF10B981` | Cores light != dark batendo com `TrColors`; `customTheme` refletido integralmente; override altera apenas campo sobrescrito | — | — |
| CT-006 | `tr_theme_of_context_fallbacks_without_extension` | CA-02 | Renderizar componentes `Tr*` sob `ThemeData` padrão sem extensão `TrTheme` nunca lança exceção e aplica fallback alinhado ao `Brightness` | `MaterialApp(theme: ThemeData.light())` e `ThemeData.dark()` com `TrAlert`, `TrCard`, `TrButton`, `TrTabs` | `tester.takeException() == null`; `surface` coincide com `TrColors.light().surface` / `TrColors.dark().surface` | — | — |

#### Widget: Matriz dos 52 Componentes & Layout (`test/components/catalog_52_theme_matrix_test.dart`)

| CT | Teste | CA | Objetivo | Input | Expected | Setup (caminho legítimo) |
|----|-------|----|----------|-------|----------|--------------------------|
| CT-007 | `catalog_52_components_render_and_react_to_theme_switch` | CA-01, CA-02, CA-09 | Todos os 52 componentes das 4 ondas (9+20+17+6) montam sem exceção e respondem dinamicamente a `light`, `dark` e `primary: 0xFFE11D48` | Matriz parametrizada dos 52 widgets `Tr*` × 3 temas | 52/52 montados sem exceção; cores efetivas alternam entre `TrColors.light()`/`TrColors.dark()` e refletem `0xFFE11D48` | — |
| CT-008 | `composite_components_no_overflow_on_320px_2x_scale` | CA-01, CA-02, CA-09 | Componentes compostos não sofrem `RenderFlex overflow` sob viewport `320x568` e `TextScaler.linear(2.0)` | `TrScaffold`, `TrHeader`, `TrCard`, `TrTile`, `TrTileGroup`, `TrItem`, `TrBottomNavigationBar`, `TrBreadcrumb`, `TrDialog`, `TrSheet`, `TrAlert` com rótulos longos | `0` erros em `FlutterError.onError` (`RenderFlex overflowed`) em light e dark | — |

#### Widget: Interações das Ondas 1–4 (`test/components/waves_1_2_interactions_test.dart`, `wave_3_forms_interaction_test.dart`, `wave_4_navigation_test.dart`)

| CT | Teste | CA | Objetivo | Input | Expected | Setup (caminho legítimo) |
|----|-------|----|----------|-------|----------|--------------------------|
| CT-009 | `waves_1_2_foundation_and_overlays_lifecycle` | CA-01, CA-08, CA-09 | Primitivas Foundation e Overlays abrem na camada correta e fecham via ação explícita, clique fora ou `Escape` | Tap/longPress em `TrTappable`, expandir `TrCollapsible`, abrir/fechar `TrDialog`, `TrSheet`, `TrPopover`, `TrToast` | Callbacks `1x`; altura de `TrCollapsible` alterna; overlays removidos (`findsNothing`) após fechamento | — |
| CT-010 | `waves_1_2_disabled_non_dismissible_and_safe_dispose` | CA-01, CA-08, CA-09 | Primitivas desabilitadas bloqueiam callbacks, modais não-dismissíveis resistem ao scrim/`Escape` e descarte com overlays ativos não gera erro | `TrTappable(onPress: null)`, `TrDialog(barrierDismissible: false)`, descarte de árvore com `TrPopover`/`TrToast` ativos | `0` callbacks; modal permanece montado; `0` timers pendentes ou exceções no dispose | — |
| CT-011 | `wave_3_forms_valid_input_and_validation` | CA-01, CA-08, CA-09 | Componentes de formulário da Onda 3 propagam valores válidos aos controllers e aprovam `FormState.validate()` | `'Maria Silva'`, OTP `'482910'`, data `'15/06/2026'`, hora `'14:30'`, autocomplete `'Flut'` → `'Flutter'`, toggles | `validate() == true`; `onCompleted('482910')`; `LocalDate(2026,6,15)`; `LocalTime(14,30)`; `'Flutter'` selecionado | — |
| CT-012 | `wave_3_forms_rejects_invalid_and_blocks_disabled` | CA-01, CA-08, CA-09 | Campos inválidos reprovam `FormState.validate()` com `TrColors.error` e controles desabilitados ignoram interação | Campo vazio obrigatório, `'99/99/9999'`, `'29:99'`, `'ABC!@#'` no OTP, tap em `TrCheckbox`/`TrSwitch` desabilitados | `validate() == false`; erro em `TrColors.light().error`; sem emissão de data/hora/OTP inválidos; desabilitados permanecem `false` | — |
| CT-013 | `wave_4_navigation_components_interactions` | CA-01, CA-08, CA-09 | Os 6 componentes de navegação da Onda 4 atualizam seleção/conteúdo e emitem índice/página exatos | Tap em `TrBottomNavigationBar`, `TrTabs`, `TrPagination`, `TrBreadcrumb`, `TrHeader`, `TrSidebar` | Emissão de índice `2`, aba `1`, páginas `1 -> 2 -> 4`, callback de breadcrumb/header e colapso do sidebar | — |
| CT-014 | `wave_4_navigation_boundaries_and_disabled_items` | CA-01, CA-08, CA-09 | Navegação bloqueia páginas `< 1` ou `> totalPages` e impede seleção de abas desabilitadas | `'Anterior'` na pág. 1, `'Próxima'` na pág. 3/3, tap em aba desabilitada, re-seleção do item 0 | `onPageChanged` não chamado nas bordas; índice ativo inalterado sem exceção | — |

#### Widget: Transição de Legados e Recursos Extras Preservados (`test/components/legacy_transition_test.dart`, `preserved_legacy_features_test.dart`)

| CT | Teste | CA | Objetivo | Input | Expected | Setup (caminho legítimo) |
|----|-------|----|----------|-------|----------|--------------------------|
| CT-015 | `legacy_12_symbols_remain_exported_and_functional` | CA-03 | Todos os 12 símbolos legados (6 `TrLegacy*` + 6 sem colisão) permanecem exportados em `package:trama_ui/trama_ui.dart` e operacionais | Montagem e interação básica nos 12 legados em light e dark | 12/12 compilam, renderizam sem exceção e disparam callbacks | — |
| CT-017 | `preserved_legacy_features_in_canonical_components` | CA-04 | Novos canônicos preservam máscaras BR (`cpf`, `cpfOrCnpj`, `phone`, `password` toggle), `TrFixedBottomBar`, `TrButton.isLoading` e busca/grupos em `TrSelect`/`TrMultiSelect` | `'12345678901'`, `'12345678000199'`, `'11987654321'`, toggle senha, `TrFixedBottomBar`, busca `'Man'` em grupos | `'123.456.789-01'`, `'12.345.678/0001-99'`, `'(11) 98765-4321'`, `obscureText` alterna, callbacks positivos/negativos e filtro por grupo | — |
| CT-018 | `preserved_legacy_features_invalid_inputs_and_loading_lock` | CA-04 | Máscaras descartam caracteres/excedentes inválidos, `isLoading: true` bloqueia cliques e busca sem match exibe estado vazio localizado | `'abc123456789019999'`, `'123456780001998888'`, tap com `isLoading: true`, busca `'zzzz-inexistente'` | CPF/CNPJ truncados corretamente; `0` chamadas em `onPressed`; mensagem vazia de `TrLocalizations('pt_BR')` | — |

#### Acessibilidade (Widget): WCAG 2.1 AA (`test/accessibility/wcag_aa_components_test.dart`)

| CT | Teste | CA | Objetivo | Input | Expected | Setup (caminho legítimo) |
|----|-------|----|----------|-------|----------|--------------------------|
| CT-023 | `wcag_aa_semantics_focus_outline_tap_target_and_contrast` | CA-08 | Controles interativos das 8 categorias expõem `Semantics` válidos, `TrFocusedOutline` via `Tab`, área de toque e contraste AA em light/dark | `TrButton`, `TrTappable`, `TrCheckbox`, `TrSwitch`, `TrRadio`, `TrSelect`, `TrTabs`, `TrBottomNavigationBar`, `TrAccordion`, `TrTile` com `tester.ensureSemantics()` | Aprovação em `androidTapTargetGuideline` e `textContrastGuideline` (light e dark); papéis/estados semânticos e `TrFocusedOutline` visível | — |
| CT-024 | `disabled_controls_skip_focus_and_modals_trap_focus` | CA-08 | Controles desabilitados são pulados pelo `Tab` com `isEnabled == false` e `TrDialog`/`TrSheet` retêm foco internamente | `5x LogicalKeyboardKey.tab` sobre controles desabilitados e com `TrDialog` aberto | Nenhum desabilitado recebe `primaryFocus`; `SemanticsFlag.isEnabled == false`; foco permanece estritamente dentro do diálogo | — |

---

### 18.2 Testes de Integração

#### Auditoria em Filesystem Real: Depreciação, Licença `NOTICE`, Autonomia e Completude das Ondas (`test/compliance/legacy_deprecation_audit_test.dart`, `test/compliance/license_and_autonomy_test.dart`)

Setup: Leitura real do workspace via `dart:io` (`real_execution_boundary: filesystem`) e fixtures temporárias em `Directory.systemTemp` limpas em `addTearDown`.

| CT | Teste | CA | Objetivo | Fluxo | Validação | Setup (caminho legítimo) |
|----|-------|----|----------|-------|-----------|--------------------------|
| CT-016 | `legacy_symbols_declare_deprecated_with_replacement` | CA-03 | Todo símbolo legado substituído em `lib/src/components/` declara `@Deprecated` citando explicitamente o novo substituto `Tr*` | Ler arquivos-fonte reais dos 12 legados via `dart:io File` → validar regex de `@Deprecated` + nome do substituto | 12/12 símbolos aprovados; ausência falha listando arquivo e símbolo infrator | — |
| CT-025 | `workspace_compliance_notice_no_forui_and_wave_parity` | CA-09, CA-10 | Workspace real possui `NOTICE` com licença + commit SHA, zero dependência/import `forui` e 100% dos diretórios/páginas das ondas concluídas | Ler `NOTICE`, `pubspec.yaml`, `example/pubspec.yaml`, varrer `lib/**/*.dart` e conferir diretórios/páginas das 4 ondas (9+20+17+6) | `0` violações; licença + SHA presentes; `0` referências `forui:` / `package:forui/`; contagem exata por onda | — |
| CT-026 | `compliance_auditor_flags_missing_notice_and_forui_usage` | CA-10 | Auditor de conformidade reprova explicitamente workspaces sem `NOTICE`/SHA, com `forui:` no `pubspec.yaml` ou com `import 'package:forui/...'` | Criar 3 fixtures corrompidas em `Directory.systemTemp` → executar auditor | Violações explícitas `MISSING_NOTICE_OR_SHA`, `FORBIDDEN_PUBSPEC_DEPENDENCY` e `FORBIDDEN_FORUI_IMPORT` retornadas | — |

#### Integração de Rotas e Catálogo `example/`: `GoRouter` + `menu_model.dart` + 52 Páginas (`example/test/catalog_menu_and_routes_test.dart`, `example/test/component_pages_tabs_test.dart`)

Setup: `createAppRouter` real + `getMenuSections` real + `DocumentationShellPage` em `example/test/`.

| CT | Teste | CA | Objetivo | Fluxo | Validação | Setup (caminho legítimo) |
|----|-------|----|----------|-------|-----------|--------------------------|
| CT-019 | `catalog_menu_taxonomy_8_groups_52_components_and_exclusives` | CA-05, CA-06 | Menu lateral exibe as 8 categorias temáticas + 5 seções complementares com os 52 novos componentes e exclusivos alocados corretamente | Montar `DocumentationShellPage` com `GoRouter` real → inspecionar seções e itens | Contagens exatas (4, 3, 2, 8, 4, 8, 17, 6); `Skeleton`/`EmptyState` em `Feedback`, `CarouselSlider` em `Data Presentation`, `DataTable`/`Timeline`/`PDF Viewer` em `Especializados` | — |
| CT-020 | `catalog_routes_integrity_no_legacy_groups_and_unknown_fallback` | CA-05, CA-06 | Zero grupos legados obsoletos (`botoes`, `inputs`, `containers`, `listas`), zero IDs duplicados, mapeamento bidirecional íntegro sem acentos e fallback em rota desconhecida | Auditar `getMenuSections`/`RouteMapping` → navegar para `/componente-que-nao-existe` | `0` grupos proibidos; `0` duplicatas; 100% mapeado sem acentos; fallback seguro para `HomePage` | — |
| CT-021 | `all_52_component_pages_tabs_and_query_param_sync` | CA-07, CA-08, CA-09 | Todas as 52 páginas exibem `Visão Geral`, `Código` e `Acessibilidade`, respeitam deep-link `?tab=accessibility` e sincronizam a URL ao trocar de aba | Para cada uma das 52 rotas: abrir `?tab=accessibility` → tocar em `Código` → tocar em `Visão Geral` | 52/52 abrem na aba solicitada e sincronizam `?tab=code` e `?tab=overview` sem exceção | — |
| CT-022 | `component_pages_invalid_tab_query_fallbacks_to_overview` | CA-07 | Query `?tab=` desconhecida ou vazia faz fallback determinístico para a primeira aba (`Visão Geral`, índice 0) sem `RangeError` | Navegar com `?tab=inexistente`, `?tab=`, `?tab=123&extra=foo` em páginas das 4 ondas | `tester.takeException() == null`; aba índice `0` (`Visão Geral`) ativa | — |

---

### 18.3 Testes End-to-End (E2E)

#### Fluxo: Jornada completa no catálogo desktop — menu lateral → componente → interação ao vivo → tema claro/escuro → abas (CT-027)
- **Framework**: `flutter_test` com `GoRouter` e app raiz completo (`example/test/catalog_e2e_flow_test.dart`, pronto para promoção a `example/integration_test/`)
- **CA**: CA-02, CA-05, CA-07, CA-08
- **Objetivo**: Um avaliador navegando pelo app `example/` localiza um componente no menu lateral, interage com o playground ao vivo, alterna claro/escuro vendo atualização imediata e navega pelas abas `Código` e `Acessibilidade` com URL sincronizada.
- **Pré-condições**: App raiz do `example/` montado em viewport `1280x800` iniciando em `/inicio` no modo claro.
- **Passos**:
  1. Expandir a categoria `Form` no menu lateral e selecionar `Select`.
  2. Interagir com o exemplo ao vivo na aba `Visão Geral` selecionando uma opção.
  3. Acionar o botão de alternância de tema no cabeçalho (`claro → escuro`).
  4. Navegar para a aba `Código` e depois para a aba `Acessibilidade`.
- **Validações**: Seleção atualizada na UI; `Theme.of(context).brightness == Brightness.dark` e cor de fundo igual a `TrColors.dark().background`; URLs sincronizadas para `?tab=code` e `?tab=accessibility` sem exceções.

#### Fluxo: Jornada em viewport compacto (360×640) com aba inválida, troca de tema com modal aberto e rota inexistente (CT-028)
- **Framework**: `flutter_test` com `GoRouter` e app raiz completo (`example/test/catalog_e2e_flow_test.dart`)
- **CA**: CA-05, CA-07, CA-08
- **Objetivo**: Em viewport compacto (`360x640`), o catálogo mantém navegação funcional, tolera `?tab=` inválida, suporta alternância de tema com modal aberto sem overflow/crash e recupera-se de rota inexistente.
- **Pré-condições**: Superfície configurada para `Size(360, 640)` (`devicePixelRatio = 1.0`, restaurada em `addTearDown`).
- **Passos**:
  1. Abrir o app `example/` em `360x640` na URL `/overlay/dialog?tab=nao-existe`.
  2. Confirmar fallback em `Visão Geral` sem overflow e abrir o exemplo ao vivo de `TrDialog`.
  3. Alternar o tema `claro → escuro` e fechar o diálogo via botão/`Escape`.
  4. Abrir menu compacto e navegar para `/rota-desconhecida`.
- **Validações**: Zero erros de `RenderFlex overflow` em `FlutterError.onError`; diálogo abre/fecha preservando tema ativo; rota desconhecida redireciona para `HomePage`.

---

### 18.4 Cenários de Erro (Resumo Consolidado)

| Cenário | CA | Objetivo | Trigger | UI / Comportamento Esperado | Referência |
|---------|----|----------|---------|------------------------------|------------|
| Data/hora/range inválidos e locale desconhecido | CA-01, CA-09 | Garantir validação estrita de `_internal/` e fallback de i18n | `2026-02-29`, `24:00`, `start > end`, `fr_FR` | `ArgumentError`/`RangeError` nas construções inválidas; fallback para rótulos `pt_BR` | CT-002 |
| Índices fora de faixa em controllers | CA-01, CA-09 | Impedir corrupção de estado em controllers nativos | `index: -1/3`, página `0/6`, `delta: 0.95` | Rejeição/clamp estrito e `0` notificações em no-ops | CT-004 |
| `ThemeData` sem extensão `TrTheme` | CA-02 | Evitar `NullCheckOperator` em apps sem setup de `TrTheme` | `MaterialApp(theme: ThemeData.light()/dark())` | Fallback automático para `TrColors.light()`/`dark()` sem exceção | CT-006 |
| Viewport estreito + escala 2.0x | CA-01, CA-02 | Prevenir overflow em acessibilidade e telas pequenas | `320x568` + `TextScaler.linear(2.0)` | Zero `RenderFlex overflowed` | CT-008 |
| Controles desabilitados / modal não-dismissível / dispose abrupto | CA-01, CA-08 | Impedir ações indevidas e leaks de overlay/timer | Tap desabilitado, scrim em modal bloqueado, troca da árvore raiz | `0` callbacks; modal mantido; `0` timers pendentes | CT-010, CT-012, CT-014 |
| Entradas malformadas em máscaras e loading | CA-04 | Preservar integridade de máscaras BR e bloqueio de clique | Letras/excedentes em CPF/CNPJ; tap com `isLoading: true` | Truncamento correto; `0` invocações; estado vazio localizado em busca | CT-018 |
| Query `?tab=` ou rota inexistente no catálogo | CA-05, CA-07 | Evitar `RangeError` e telas quebradas em deep-links | `?tab=inexistente`, `/rota-desconhecida` | Fallback para aba `0` (`Visão Geral`) e `HomePage` | CT-020, CT-022, CT-028 |
| Ausência de `NOTICE`/SHA ou vazamento de `forui` | CA-10 | Garantir conformidade legal e autonomia do pacote | Fixture sem `NOTICE`, `forui:` no `pubspec.yaml` ou `import 'package:forui/...'` | Auditor retorna violações explícitas reprovando o build | CT-026 |

---

## 19. Riscos Técnicos

| Risco | Probabilidade | Impacto | Mitigação |
|-------|---------------|---------|-----------|
| **Complexidade de portar utilitários de calendário/data sem `sugar`** (`Calendar`, `LineCalendar`, `DateField`, `TimeField`, `TimePicker`) | Média | Alto | Criar `lib/src/components/_internal/` (`TrLocalDate`, `TrLocalTime`, `TrDateRange`) já na Onda 1 com cobertura unitária rigorosa (`CT-001`, `CT-002`) antes de iniciar a Onda 2/3. |
| **Posicionamento de overlays (`TrPortal`, `TrPopover`, `TrTooltip`, `TrContextMenu`) em Web/Mobile/Desktop com scroll e teclado virtual** | Média | Alto | Construir `TrPortal` sobre `OverlayPortal` + `CompositedTransformTarget`/`Follower` + cálculo de flip/shift contra `MediaQuery.viewInsets`, validando em `CT-009`/`CT-010` e `CT-028`. |
| **Fadiga de escopo e deriva de estilo ao longo dos 52 componentes e 52 páginas no `example/`** | Alta | Médio | Fixar `ComponentDocTabsScaffold` e o molde de `Tr<Comp>Style.inherit(TrTheme)` na Onda 1; executar `CT-007`/`CT-021`/`CT-025` como gate obrigatório ao final de cada onda. |
| **Quebra silenciosa em consumidores ou páginas existentes do `example/` durante migração dos ~10 legados** | Média | Médio | Migrar legados com colisão para `_legacy/tr_legacy_*.dart` + `@Deprecated`, atualizar usos internos do `example/` por onda e validar com `CT-015`/`CT-016`/`CT-017`. |
| **Conflito de nomes de rotas ou encoding de URL no `example/`** (ex.: slug legado `'paginação'` com acento) | Baixa | Baixo | Padronizar todos os slugs em ASCII kebab-case sem acento (`pagination` → `'paginacao'` ou `/navigation/pagination`), protegido por `CT-020`. |

---

## 20. Observações Técnicas

### ADRs Aplicáveis nesta Feature

- **Sem ADRs ativas no projeto** (`docs/adr/` ainda não existe).

### Candidatos a ADR Detectados (FASE 4B — Critérios Canônicos C1–C5)

> Apenas sinalizados para decisão do usuário via `/agent-spec-adr-create` — nenhuma ADR foi criada automaticamente.

1. **Candidato a ADR confirmado (5/5) — Arquitetura de estilização `Tr<Componente>Style.inherit(TrTheme)` + Camada `Foundation`**
   - **Tags**: `architecture`, `ui`
   - **C1 (transversal)**: Aplica-se aos 52 componentes desta iniciativa e a todo futuro componente do `trama_ui`.
   - **C2 (tag-alvo)**: Enquadra-se em `architecture` e `ui`.
   - **C3 (custo de reversão alto)**: Migrar posteriormente para 52 campos centralizados em `TrTheme` ou múltiplas `ThemeExtension` exigiria refactor amplo em todos os widgets e no contrato de `TrTheme`.
   - **C4 (surpreendente sem contexto)**: Leitor familiarizado com `forui` (`FThemeData`) perguntará por que os estilos individuais derivam sob demanda via `.inherit(TrTheme)` em vez de viverem como campos em `TrTheme`.
   - **C5 (trade-off real)**: Alternativas reais rejeitadas — inflar `TrTheme` com 52 propriedades (degrada `copyWith`/`lerp` e tree-shaking) ou criar `ThemeExtension` por categoria (aumenta complexidade de configuração no consumidor).

2. **Candidato a ADR confirmado (5/5) — Política de transição e depreciação de componentes legados (`_legacy/TrLegacy*` vs. `@Deprecated` in-place)**
   - **Tags**: `architecture`, `cross-cutting`
   - **C1 (transversal)**: Define a política oficial de evolução sem quebra imediata para o pacote inteiro.
   - **C2 (tag-alvo)**: Enquadra-se em `architecture` e `cross-cutting`.
   - **C3 (custo de reversão alto)**: Afeta a API pública exportada em `lib/trama_ui.dart` e a migração dos consumidores.
   - **C4 (surpreendente sem contexto)**: Explica por que alguns legados vivem em `_legacy/tr_legacy_*.dart` enquanto outros (`TrChosen`, `TrAppBar`, `TrTopSnackbar`) permanecem nos arquivos originais com `@Deprecated`.
   - **C5 (trade-off real)**: Alternativas reais rejeitadas — construtores `.legacy()` poluindo classes canônicas ou entrypoint separado `legacy.dart` que quebraria imports existentes imediatamente.

3. **Candidato a ADR confirmado (5/5) — Independência de dependências externas no port do `forui` (`_internal/` + `TrLocalizations` sobre Dart SDK e `intl`)**
   - **Tags**: `architecture`, `build`
   - **C1 (transversal)**: Estabelece diretriz de zero dependências pesadas adicionais para primitivas de data/hora/i18n na biblioteca.
   - **C2 (tag-alvo)**: Enquadra-se em `architecture` e `build`.
   - **C3 (custo de reversão alto)**: Trocar `TrLocalDate`/`TrLocalTime` internos por `sugar` (ou o inverso) alteraria assinaturas públicas de 5+ componentes de data/hora.
   - **C4 (surpreendente sem contexto)**: Quem comparar com o código de `duobaseio/forui` estranharia a ausência do pacote `sugar` e o diretório `_internal/`.
   - **C5 (trade-off real)**: Alternativa real rejeitada — adicionar `sugar`, `meta` e `collection` no `pubspec.yaml` para acelerar o port à custa de acoplamento a dependências externas.

### Diferenças Multiplataforma (iOS / Android / Web / Desktop)

- **Hover e cursor**: `TrTappable` exibe cursor `SystemMouseCursors.click` e estados `hovered` em Web/Desktop, mantendo feedback tátil adequado em iOS/Android.
- **Scroll e Picker**: `TrPicker` e `TrTimePicker` suportam gesto de arraste por toque (mobile) e roda do mouse/setas de teclado (Web/Desktop).
- **Menus contextuais**: `TrContextMenu` dispara via botão direito em Web/Desktop e long-press em iOS/Android.
- **Snapshot de referência**: o commit SHA exato de `https://github.com/duobaseio/forui.git` (e a cópia integral do texto da licença MIT) será registrado em `NOTICE` na primeira task da Onda 1.

---

## 21. Checklist Final

- [x] Variante registrada (`mobile`) na seção 1
- [x] Plataformas alvo definidas (Multiplataforma: iOS + Android + Web + Desktop)
- [x] TECH_SPEC cobre todo o PRD (todas as US-01 a US-08 mapeadas na seção 16)
- [x] Resumo técnico claro e objetivo (seção 2)
- [x] Arquitetura, telas e camadas definidas (seções 3–4)
- [x] Estados da UI por tela/componente (seção 5)
- [x] Solução de gestão de estado e estrutura de controllers (`ChangeNotifier`/`ValueNotifier`) (seção 6)
- [x] APIs consumidas e cliente HTTP marcados N/A com justificativa (seção 7)
- [x] Estratégia offline-first marcada N/A com justificativa (seção 8)
- [x] Integrações de hardware marcadas N/A com justificativa (seção 9)
- [x] Gerenciamento de erros mapeado (seção 10)
- [x] Segurança e validação de input documentadas (seção 11)
- [x] Performance: frame budget, memória, tree-shaking (seção 12)
- [x] i18n: `pt_BR` padrão + `en` via `TrLocalizations` + `intl` (seção 13)
- [x] a11y: WCAG 2.1 AA, Semantics, `TrFocusedOutline`, hit area, auditoria (seção 14)
- [x] Feature flags marcadas N/A com justificativa (seção 15)
- [x] Dependências externas listadas com plataforma e política de zero adições (seção 17)
- [x] Estratégia de testes via `agent-spec-qa-test-generator` integrada (seção 18, 28 CTs, rastreabilidade CA-01..CA-10, JSON persistido em `_run/test-cases.json`)
- [x] Riscos técnicos identificados com mitigações (seção 19)
- [x] Observações técnicas, ADRs aplicáveis e 3 candidatos a ADR (5/5) registrados (seção 20)
- [x] Arquivos envolvidos listados — árvore + criar/modificar/referência (seções 3.4–3.7)
- [x] Comentários `<!-- LLM-ONLY: ... -->` removidos do arquivo final
- [x] Pronto para geração das TASKS

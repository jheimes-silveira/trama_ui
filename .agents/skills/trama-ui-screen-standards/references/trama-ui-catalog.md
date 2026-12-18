# Catálogo Oficial e Fechado — `trama_ui` (v0.3.0)

> **Regra estrita:** Este documento é a **allowlist** oficial de recursos disponíveis no pacote `trama_ui` v0.3.0 (`pub.dev/packages/trama_ui`). Ao criar ou revisar telas com a skill `trama-ui-screen-standards`, **SOMENTE** utilize símbolos listados aqui (além de primitivos estruturais puros de layout do Flutter como `Row`, `Column`, `Expanded`, `Flexible`, `Padding`, `SizedBox`, `Wrap`, `Stack`, `LayoutBuilder`, `SingleChildScrollView`, `ConstrainedBox`, `Center`, `Align`).
>
> **Proibido:** Inventar widgets `Tr*` ausentes desta lista ou usar qualquer widget `TrLegacy*`.

---

## 1. Shell, Navegação e Estrutura de Página

| Componente | Uso Canônico | Controlador / Tipos Auxiliares |
|---|---|---|
| `TrAdminShell` | Shell administrativo completo (sidebar colapsável + header + área segura de conteúdo + notificações flutuantes) | `TrAdminShellConfig`, `TrAdminShellMenuItem`, `TrAdminShellMenuSection`, `TrAdminShellMenuSpacer`, `TrAdminShellSidebarBuilderResult` |
| `TrAutoContentSafeArea` / `TrContentSafeArea` / `TrShellContentBounds` | Delimita o conteúdo dentro da área segura do shell (considerando sidebar expandida/colapsada) | `TrAdminShellContentInsets` |
| `TrSafeOverlayStack` / `TrShellOverlayWrapper` | Envolve conteúdo para overlays/toolbars respeitarem os limites do shell | `TrGlobalShellConfig`, `TrGlobalShellManager` |
| `TrScaffold` | Scaffold estrutural de página (`header`, `child`/`body`, `sidebar`, `footer`, `appBar`/`appBars`, `fixedBottomBar`, `bottomNavigationBar`, `drawer`, `endDrawer`) | `TrScaffoldStyle`, `TrScrollController` |
| `TrSidebar` | Sidebar responsiva com busca (`Ctrl+K`), grupos recolhíveis, sub-menu (`panel` ou `inline`), CTA principal, utilitários, assistente (`Ctrl+J`) e perfil com menu | `TrSidebarController`, `TrSidebarGroup`, `TrSidebarItem`, `TrSidebarAction`, `TrSidebarUserProfile`, `TrSidebarProfileMenuItem`, `TrSidebarLabels`, `TrSidebarShortcuts`, `TrSidebarStyle`, `TrSidebarCatalog` |
| `TrSideMenu` / `TrExpandableSideMenu` | Menu lateral simplificado/expansível quando não usar o `TrSidebar` completo | `TrSideMenuMenuItem`, `TrSideMenuSectionItem`, `TrSideMenuSpacerItem`, `TrMenuItem`, `TrMenuSection` |
| `TrAppBar` | Barra superior de página com `title`, `subtitle`, `breadcrumbs`, `actions`, `leading`, suporte a sliver (`asSliver`) | `TrAppBarBreadcrumb`, `TrAppBarBehavior` |
| `TrHeader` | Cabeçalho superior enxuto (layout raiz com título à esquerda + sufixos, ou aninhado centralizado) | `TrHeaderAction`, `TrHeaderStyle` |
| `TrBreadcrumb` | Trilha hierárquica com colapso automático via `TrPopover` | `TrBreadcrumbItem`, `TrBreadcrumbStyle` |
| `TrBottomNavigationBar` | Navegação inferior para mobile com safe area e `TrIcon` | `TrBottomNavigationBarItem`, `TrBottomNavigationBarStyle` |
| `TrFixedBottomBar` | Barra de ações fixa no rodapé (ex.: formulários mobile/desktop) | `TrFixedBottomBarStyle` (`row`, `column`) |
| `TrTabs` | Navegação por abas com indicador animado e suporte a teclado | `TrTabsController`, `TrTabEntry`, `TrTabsStyle` |
| `TrStepIndicator` | Indicador de etapas / wizard | `TrStepState` |

---

## 2. Layout, Superfícies e Agrupamento

| Componente | Uso Canônico | Controlador / Tipos Auxiliares |
|---|---|---|
| `TrCard` / `TrCard.raw` | Container de superfície com borda, `title`, `subtitle`, `image`, `child`, `onTap` interativo | `TrCardStyle` |
| `TrResizable` | Container multipainel com alças divisoras arrastáveis e acessíveis (ideal para Split-View / Chat) | `TrResizableController`, `TrResizableStyle` |
| `TrItem` / `TrItemGroup` | Item de lista/menu (`prefix`, `title`, `subtitle`, `details`, `suffix`) e grupo com `TrDivider` automático | `TrItemStyle`, `TrItemGroupStyle` |
| `TrTile` / `TrTileGroup` | Tile interativo sobre `TrTappable` e grupo com borda e divisores automáticos | `TrTileStyle`, `TrTileGroupStyle` |
| `TrAccordion` | Seções expansíveis empilhadas | `TrAccordionController`, `TrAccordionItem`, `TrAccordionStyle` |
| `TrCollapsible` | Animação suave de expandir/recolher sem overflow | `TrCollapsibleStyle` |
| `TrDivider` | Separador horizontal ou vertical tematizado | `TrDividerStyle` |
| `TrLayoutGrid` / `TrGridView` / `TrPagedGridView` / `TrSliverPagedGridView` | Grids estruturados e paginados | `TrPaginationState`, `TrPaginationLoadRequest`, `TrPaginationLoadDropped` |
| `TrListHorizontal` | Lista horizontal padronizada | — |
| `TrTappable` / `TrFocusedOutline` | Primitiva interativa acessível (hover, pressed, focused, disabled, Enter/Space) e anel de foco | `TrTappableStyle`, `TrFocusedOutlineStyle` |

---

## 3. Botões, Ações e Ícones

| Componente | Uso Canônico | Variantes / Auxiliares |
|---|---|---|
| `TrButton` | Botão canônico com `label`, `variant`, `prefix`, `suffix`, `isLoading`, `height`, `mainAxisSize` | `TrButtonVariant`: `primary`, `secondary`, `destructive`, `outline`, `ghost`, `text` · `TrButtonStyle` |
| `TrButton.icon` | Botão compacto somente ícone estilizado com `TrButtonVariant` | `TrButtonVariant`, `TrButtonStyle` |
| `TrIconButton` | Botão de ícone com hit target acessível | — |
| `TrIcon` | Renderizador oficial de ícones (Phosphor Icons) | `TrIcons`, `TrIconData` |

---

## 4. Formulários e Entradas de Dados

| Componente | Uso Canônico | Auxiliares / Factories |
|---|---|---|
| `TrLabel` | Wrapper de campo com `label`, `description`, `error` e `child` | `TrLabelAxis`, `TrLabelState`, `TrLabelStyle` |
| `TrTextField` / `TrTextFormField` | Campo de texto tematizado com `clearable`, `prefixBuilder`, `suffixBuilder`, `showPasswordVisibilityToggle` e integração com `Form` | Factories prontas: `TrTextField.email`, `TrTextField.password`, `TrTextField.cpf`, `TrTextField.cpfOrCnpj`, `TrTextField.phone` · Formatters: `TrBrazilDocumentMasks`, `TrBrazilCpfCnpjTextInputFormatter`, `TrBrazilPhoneTextInputFormatter` |
| `TrSearchField` | Campo de busca otimizado para toolbars e listas | — |
| `TrOtpField` | Campo segmentado de código OTP (padrão 6 dígitos, paste automático) | `TrOtpFieldStyle` |
| `TrSelect` / `TrSelectFormField` | Dropdown de seleção única com busca opcional e seções | `TrSelectController`, `TrSelectOption`, `TrSelectSection`, `TrSelectStyle` |
| `TrMultiSelect` / `TrMultiSelectFormField` | Dropdown de seleção múltipla com chips removíveis e limites min/max | `TrMultiSelectController`, `TrMultiSelectStyle` |
| `TrAutocomplete` | Input com sugestões filtradas em tempo real via `TrPopover` | `TrAutocompleteController`, `TrAutocompleteStyle` |
| `TrChosen` (`TrChosenSingle` / `TrChosenMultiple`) | Seletor avançado com busca, grupos e tamanhos | `TrChosenOption`, `TrChosenSize` |
| `TrSelectGroup` / `TrSelectionGroup` | Grupo de opções com `TrRadio` (única) ou `TrCheckbox` (múltipla) | `TrSelectGroupController`, `TrSelectGroupItem`, `TrSelectGroupMode`, `TrSelectionItem` |
| `TrSelectTileGroup` / `TrSelectMenuTile` | Seleção baseada em tiles ou menu popover ancorado | `TrSelectTile`, `TrSelectTileGroupController`, `TrSelectMenuTileOption` |
| `TrCheckbox` / `TrCheckboxFormField` | Caixa de seleção acessível com `TrLabel` | `TrCheckboxStyle` |
| `TrRadio` | Botão de rádio mutuamente exclusivo | `TrRadioStyle` |
| `TrSwitch` / `TrSwitchFormField` | Controle booleano de alternância | `TrSwitchStyle` |
| `TrSlider` | Controle deslizante contínuo ou discreto | `TrSliderController`, `TrSliderStyle` |
| `TrDateField` / `TrTimeField` | Entrada de data (`dd/MM/yyyy`) e horário (`HH:mm`) com popover e validação | `TrLocalDate`, `TrLocalTime`, `TrDateRange`, `TrDateFieldController`, `TrTimeFieldController` |
| `TrCalendar` / `TrLineCalendar` / `TrPicker` / `TrTimePicker` / `TrMonthNavigation` | Calendários (único, múltiplo, intervalo) e seletores de roleta | `TrCalendarController`, `TrSingleCalendarController`, `TrMultipleCalendarController`, `TrRangeCalendarController`, `TrCalendarViewMode` |
| `TrFilePicker` | Seletor de arquivos do DS | — |

---

## 5. Dados, Tabelas, Dashboards e Visualização

| Componente | Uso Canônico | Auxiliares |
|---|---|---|
| `TrListPageTemplate<T>` | Template completo de página de listagem (AppBar + KPIs + filtros + busca + tabela/cards responsivos + paginação + empty/loading) | `TrListPaginationState`, `TrListPageSkeleton` |
| `TrDataTable` | Tabela de dados com ordenação, seleção, colunas customizadas e coluna de ações | `TrDataTableColumn`, `TrDataTableActionColumn`, `TrDataTableAction`, `TrDataTableHeaderCell`, `TrDataTableSortConfig`, `TrDataTableSelectionMode` (`none`, `single`, `multiple`), `TrDataTableSortState` |
| `TrListItemCard` | Card de item para adaptação mobile de linhas de tabela | `TrListItemMetadata` |
| `TrPagination` | Barra de paginação (1..totalPages) | `TrPaginationController`, `TrPaginationStyle` |
| `TrKpiCard` | Card de métrica/KPI para dashboards | — |
| `TrCapacityProgressBar` | Barra de capacidade/uso de recurso | — |
| `TrAvatar` | Avatar circular com imagem, iniciais de fallback e placeholder | `TrAvatarStyle` |
| `TrBadge` | Pílula compacta de status/categoria/contador | `TrBadgeVariant` (`primary`, `secondary`, `destructive`, `outline`), `TrBadgeStyle` |
| `TrTimeline` / `TrAuditTimeline` | Linha do tempo de eventos ou auditoria | `TrTimelineItem`, `TrAuditFieldLog`, `TrAuditAction`, `TrAuditActorType` |
| `TrScheduler` | Agenda completa (Dia, Semana, Mês, Agenda) | `TrSchedulerController`, `TrSchedulerEventsController`, `TrSchedulerEvent`, `TrSchedulerViewType` |
| `TrJsonView` | Editor/visualizador JSON em árvore e texto | `TrJsonViewController`, `TrJsonViewMode`, `TrJsonViewTheme` |
| `TrHtmlText` | Renderização segura de texto com HTML | `trHtmlResolveMarkupSource`, `trHtmlStripTags` |
| `TrCarouselSlider` / `TrCategories` | Carrossel e navegação hierárquica em chips | `TrCategoryItemChip`, `TrCategoryModelView` |
| `TrDocumentViewer` / `TrImageViewer` / `TrPdfViewer` | Visualizadores fullscreen de documentos, imagens e PDFs | — |

---

## 6. Overlays, Modais, Sheets e Feedback

| Componente / Função | Uso Canônico | Variantes / Auxiliares |
|---|---|---|
| `TrDialog` + `showTrDialog` | Diálogo modal com confinamento de foco, `Escape` e layout de ações | Constructors: `TrDialog.adaptive`, `TrDialog.horizontal`, `TrDialog.vertical`, `TrDialog.raw` · `TrDialogStyle` |
| `TrSheet` + `showTrSheet` | Drawer/Sheet modal ancorado em qualquer borda da tela | `TrSheetSide`: `top`, `bottom`, `left`, `right` · `TrSheetStyle` |
| `TrPersistentSheet` + `showTrPersistentSheet` | Sheet não-modal (permite interação simultânea com a tela) | `TrPersistentSheetController`, `TrPersistentSheetStyle` |
| `TrPopover` / `TrPopoverMenu` / `TrContextMenu` | Superfícies ancoradas (flip/shift automático, `Escape`, clique fora) | `TrPopoverController`, `TrPopoverStyle`, `TrPopoverMenuStyle`, `TrContextMenuStyle`, `TrPortal`, `TrPortalController` |
| `TrTooltip` | Dica flutuante por hover/long-press | `TrTooltipController`, `TrTooltipStyle` |
| `TrAlert` | Banner inline de feedback contextual com `Semantics(liveRegion: true)` | `TrAlertVariant`: `default_`, `destructive`, `warning`, `success` · `TrAlertStyle` |
| `TrToast` + `TrToaster` + `showTrToast` | Notificações empilháveis estilo Sonner | `TrToastVariant`: `default_`, `success`, `warning`, `destructive` · Factories: `TrToast.success`, `TrToast.warning`, `TrToast.destructive` |
| `TrTopSnackbar` / `TrOverlayNotificationManager` | Feedback no topo ou gerenciado globalmente | `TrOverlayNotificationType`, `TrOverlayNotificationData` |
| `TrEmptyState` | Estado vazio padronizado (ícone, título, descrição, ação opcional) | — |
| `TrProgress` | Indicador de progresso determinado ou indeterminado | `TrProgressVariant`: `linear`, `circular` · `TrProgressStyle` |
| `TrSkeleton` / `TrListPageSkeleton` / `TrRefreshIndicator` | Estados de carregamento e pull-to-refresh | — |

---

## 7. Componentes PROIBIDOS em Telas Novas (Legado / Específicos de Domínio)

- **Legado (NUNCA usar em código novo):**
  - `TrLegacyButton`, `TrLegacyButtonVariant`
  - `TrLegacyCard`
  - `TrLegacyScaffold`
  - `TrLegacyTextField`
  - `TrLegacyPagination`, `TrLegacyPaginationVariant`
  - `TrLegacyBottomNavigationBar`, `TrLegacyBottomNavigationBarItem`, `TrLegacyBottomNavigationBarType`
- **Widgets específicos de domínio alheio (use somente se o projeto pertencer ao respectivo domínio):**
  - `TrBlockedEnterpriseBanner`, `TrEnterpriseStatusBadge`, `TrTrialExpirationWarning`, `TrProductCard`, `TrProductGridItem`, `TrProductImageEmpty`, `TrProductDescriptionWebView`.

# Guia Prático: Web vs Mobile, Tabelas e Novos Recursos (`trama_ui` v0.3.0)

> **Regra invariável:** Todos os exemplos abaixo consomem **exclusivamente** os tokens dinâmicos do tema corrente (`TrTheme.of(context)`) e componentes oficiais do `trama_ui` v0.3.0. Qualquer customização de cores, espaçamentos, bordas, sombras ou tipografia feita no `TrTheme` do projeto é refletida automaticamente na Web e no Mobile.

---

## 1. Exemplos Práticos: Web/Desktop vs Mobile

### 1.1. Shell de Navegação Responsivo (Web Dual-Sidebar → Mobile Drawer + Bottom Bar)

O `TrSidebar` já adapta a apresentação entre desktop e mobile (`mobileBreakpoint`, `mobilePresentationEnabled`, `primaryDestinationIds` e `primaryAction`).

- **Web/Desktop (`> TrBreakpoints.desktop`):** `TrAdminShell` + `TrSidebar(subMenuMode: TrSidebarSubMenuMode.panel)` exibe sidebar primária + sub-sidebar contextual do módulo, busca (`Ctrl+K`), utilitários e `primaryAction` no rodapé da sidebar.
- **Mobile (`< TrBreakpoints.mobile`):** O `TrSidebar` adapta para apresentação mobile (com destinos principais em `primaryDestinationIds` e `primaryAction` como botão de destaque na barra inferior) ou combina com `TrScaffold` + `TrBottomNavigationBar`.

```dart
Widget buildAppShell(BuildContext context, {required Widget page}) {
  final width = MediaQuery.sizeOf(context).width;
  final isMobile = TrBreakpoints.isMobile(width);

  if (isMobile) {
    return TrScaffold(
      appBar: TrAppBar(
        title: currentPageTitle,
        actions: [
          TrButton.icon(
            icon: TrIcon(TrIcons.search),
            variant: TrButtonVariant.ghost,
            onPressed: onOpenSearch,
          ),
          TrButton.icon(
            icon: TrIcon(TrIcons.plus),
            variant: TrButtonVariant.primary,
            onPressed: onCreatePrimary,
          ),
        ],
      ),
      body: page,
      bottomNavigationBar: TrBottomNavigationBar(
        currentIndex: currentTabIndex,
        onTap: onTabSelected,
        items: mobileNavItems, // List<TrBottomNavigationBarItem>
      ),
    );
  }

  return TrAdminShell(
    sidebarBuilder: (context, result) => TrSidebar(
      controller: sidebarController,
      currentDestinationId: currentRouteId,
      onDestinationSelected: onNavigate,
      subMenuMode: TrSidebarSubMenuMode.panel,
      searchEnabled: true,
      primaryAction: TrSidebarAction(
        label: 'Novo registro',
        icon: TrIcons.plus,
        onPressed: onCreatePrimary,
      ),
      groups: sidebarGroups,
      profile: userProfile,
      profileMenuItems: profileMenuItems,
      onProfileItemPressed: onProfileAction,
    ),
    headerBuilder: (context) => TrAppBar(
      title: currentPageTitle,
      actions: desktopToolbarActions,
    ),
    content: TrAutoContentSafeArea(child: page),
  );
}
```

### 1.2. Listagem Responsiva: `TrDataTable` (Web) → `TrListItemCard` (Mobile)

**Opção A — Rápida e padronizada (`TrListPageTemplate<T>`):**
Use como primeira escolha para telas CRUD padrão (já inclui AppBar, KPIs, filtros, busca, troca automática desktop/mobile, skeleton, empty state e paginação):

```dart
TrListPageTemplate<Contact>(
  title: 'Contatos',
  kpis: [
    TrKpiCard(/* ... */),
  ],
  searchController: searchCtrl,
  onSearchChanged: onSearch,
  searchHintText: 'Buscar contatos',
  actions: [
    TrButton(
      label: 'Exportar',
      variant: TrButtonVariant.outline,
      onPressed: onExport,
    ),
    TrButton(
      label: 'Adicionar',
      variant: TrButtonVariant.primary,
      onPressed: onAddContact,
    ),
  ],
  fetchData: loadContacts,
  itemBuilder: (item, ds) => buildDesktopRow(item, ds),
  mobileItemBuilder: (item, ds) => TrListItemCard(
    title: item.name,
    subtitle: item.email,
    leading: TrAvatar(/* iniciais ou foto */),
    badge: TrBadge(
      label: item.statusLabel,
      variant: TrBadgeVariant.secondary,
    ),
    metadata: [
      TrListItemMetadata(label: 'Telefone', value: item.phone),
      TrListItemMetadata(
        label: 'Status',
        value: item.statusLabel,
        valueColor: ds.colors.success,
      ),
    ],
    onTap: () => onOpenDetails(item),
  ),
  emptyTitle: 'Nenhum contato encontrado',
  emptyDescription: 'Adicione o primeiro contato para começar.',
  emptyActionLabel: 'Adicionar contato',
  emptyAction: onAddContact,
)
```

**Opção B — Controle fino com `TrDataTable` + `TrListItemCard` + `TrBreakpoints`:**

```dart
Widget buildResponsiveList(BuildContext context, List<Contact> contacts) {
  final theme = TrTheme.of(context);
  return LayoutBuilder(
    builder: (context, constraints) {
      final isDesktop = TrBreakpoints.isDesktop(constraints.maxWidth);

      if (!isDesktop) {
        if (isLoading) return const TrListPageSkeleton();
        if (contacts.isEmpty) {
          return TrEmptyState(
            title: 'Nenhum contato encontrado',
            description: 'Toque no botão abaixo para cadastrar.',
          );
        }
        return TrRefreshIndicator(
          onRefresh: onRefresh,
          child: ListView.separated(
            padding: EdgeInsets.all(theme.spacing.md),
            itemCount: contacts.length,
            separatorBuilder: (_, __) => SizedBox(height: theme.spacing.sm),
            itemBuilder: (context, index) {
              final item = contacts[index];
              return TrListItemCard(
                title: item.name,
                subtitle: item.email,
                leading: TrAvatar(/* ... */),
                badge: TrBadge(label: item.stage, variant: TrBadgeVariant.outline),
                metadata: [
                  TrListItemMetadata(label: 'Telefone', value: item.phone),
                  TrListItemMetadata(label: 'Criado em', value: item.createdAt),
                ],
                onTap: () => onOpenDetails(item),
              );
            },
          ),
        );
      }

      // Web / Desktop: TrDataTable + Bulk Action Bar no TrSafeOverlayStack
      return TrSafeOverlayStack(
        child: Column(
          children: [
            Expanded(
              child: TrDataTable<Contact>(
                rows: contacts,
                isLoading: isLoading,
                selectionMode: TrDataTableSelectionMode.multiple,
                onSelectionChanged: onSelectionChanged,
                sortConfig: sortConfig,
                onSortChanged: onSortChanged,
                rowTap: (row) => onOpenDetails(row),
                loadingBuilder: () => const TrListPageSkeleton(),
                emptyState: const TrEmptyState(
                  title: 'Nenhum dado encontrado',
                ),
                columns: [
                  TrDataTableColumn<Contact>(
                    field: 'name',
                    title: 'Nome',
                    flex: 2,
                    cellBuilder: (context, row, ds) => Row(
                      children: [
                        TrAvatar(/* ... */),
                        SizedBox(width: ds.spacing.xs),
                        Expanded(
                          child: Text(
                            row.name,
                            style: ds.typography.bodyMedium.copyWith(
                              color: ds.colors.onSurface,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TrDataTableColumn<Contact>(
                    field: 'phone',
                    title: 'Telefone',
                    width: 160,
                  ),
                  TrDataTableColumn<Contact>(
                    field: 'status',
                    title: 'Status',
                    width: 140,
                    cellBuilder: (context, row, ds) => TrBadge(
                      label: row.statusLabel,
                      variant: TrBadgeVariant.secondary,
                    ),
                  ),
                ],
                actionsColumn: TrDataTableActionColumn<Contact>(
                  title: 'Ações',
                  width: 120,
                  actions: [
                    TrDataTableAction(
                      key: 'edit',
                      icon: TrIcons.pencil.icon,
                      tooltip: 'Editar',
                    ),
                    TrDataTableAction(
                      key: 'delete',
                      icon: TrIcons.remove.icon,
                      tooltip: 'Excluir',
                      isDestructive: true,
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(theme.spacing.md),
              child: TrPagination(controller: paginationController),
            ),
          ],
        ),
      );
    },
  );
}
```

### 1.3. Ação de Formulário / Filtros: Web vs Mobile

- **Web/Desktop:** Formulários rápidos abrem em `showTrDialog` (`TrDialog.adaptive`, `maxWidth: 540`); filtros avançados abrem em `showTrSheet(side: TrSheetSide.right)`.
- **Mobile:** Filtros e formulários rápidos abrem em `showTrSheet(side: TrSheetSide.bottom, showDragHandle: true)`; formulários de página inteira usam `TrScaffold(fixedBottomBar: TrFixedBottomBar(...))`:

```dart
TrScaffold(
  appBar: TrAppBar(title: 'Novo contato', showBackButton: true),
  body: SingleChildScrollView(
    padding: EdgeInsets.all(theme.spacing.md),
    child: formContent,
  ),
  fixedBottomBar: TrFixedBottomBar(
    style: TrBreakpoints.isMobile(MediaQuery.sizeOf(context).width)
        ? TrFixedBottomBarStyle.column
        : TrFixedBottomBarStyle.row,
    textPositive: 'Salvar',
    onPressedPositive: onSave,
    isLoadingPositive: isSaving,
    textNegative: 'Cancelar',
    onPressedNegative: isSaving ? null : onCancel,
  ),
)
```

---

## 2. Recomendações Completas para Uso de Tabelas (`TrDataTable`)

1. **Escolha do Componente:**
   - Use **`TrListPageTemplate<T>`** como padrão para listagens CRUD completas (já resolve KPIs, busca, filtros, desktop/mobile e estados).
   - Use **`TrDataTable<T>`** diretamente quando precisar de seleção múltipla com Bulk Action Bar, layout full-bleed customizado ou múltiplas tabelas dentro de `TrTabs`.
2. **Design de Colunas (`TrDataTableColumn<T>`):**
   - **Densidade legível:** mantenha de **5 a 8 colunas principais** visíveis por padrão no desktop; mova campos secundários para a Tela de Detalhes (Arquétipo 6).
   - **Dimensionamento:** use `flex` para colunas de texto variável (`Nome`, `Descrição`) e `width` fixo para colunas previsíveis (`Status`, `Data`, `Telefone`, `Ações`).
   - **Alinhamento (`textAlign`):** texto à esquerda (`TextAlign.left`), valores numéricos/monetários à direita (`TextAlign.right`), badges/datas curtas à esquerda ou centro conforme consistência do módulo.
   - **Tema dinâmico no `cellBuilder`:** sempre use o parâmetro `TrTheme ds` recebido em `cellBuilder(context, row, ds)` para `ds.colors`, `ds.typography`, `ds.spacing` e `ds.borderRadius`.
3. **Coluna de Ações (`TrDataTableActionColumn<T>`):**
   - Sempre na **última coluna à direita** com `title: 'Ações'`.
   - Limite de **2 a 4 ícones diretos** (`TrDataTableAction` com `tooltip` obrigatório). Se houver mais de 4 ações por linha, exiba apenas as 2 principais + um `TrPopoverMenu` (`...`) ou `TrContextMenu` (clique direito).
   - Mantenha ícones neutros em repouso (`isDestructive` aplicado com moderação/hover, sem poluir a tabela inteira com blocos vermelhos).
4. **Seleção e Ações em Lote (`TrDataTableSelectionMode`):**
   - `none`: listagens de leitura/consulta.
   - `single`: seletores ou master-detail.
   - `multiple`: listagens operacionais; ao selecionar `>= 1` linha, revele a **Bulk Action Bar** flutuante no rodapé central (`TrSafeOverlayStack` + `TrCard` com `shadows.lg`).
5. **Degradação Mobile Obrigatória:**
   - Abaixo de `TrBreakpoints.mobile` (`< 600px`), **nunca** force `TrDataTable` com scroll horizontal como experiência principal — renderize `TrListItemCard` com:
     - `title` (identificador principal), `subtitle` (dado secundário), `leading` (`TrAvatar` ou `TrIcon`), `badge` (`TrBadge` de status) e **no máximo 2 a 4 `TrListItemMetadata`**.
6. **Estados e Paginação Obrigatórios:**
   - Sempre conecte `isLoading` + `loadingBuilder: () => const TrListPageSkeleton()`, `emptyState: TrEmptyState(...)` e `TrPagination` + `TrPaginationController` (ou `TrPagedGridView` para scroll infinito em grades).

---

## 3. Como Criar Novos Recursos e Disponibilizá-los em Tela

### 3.1. Construindo Novos Componentes de Domínio (Composição 100% `trama_ui`)

Quando a feature exigir um bloco visual novo (ex.: card de resumo de plano, item de timeline customizado, barra de filtros), **nunca crie widgets estilizados do zero com Material cru nem cores/espaçamentos fixos**. Componha exclusivamente com primitivos do `trama_ui` + `TrTheme.of(context)`:

- **Superfícies:** `TrCard` / `TrCard.raw` (com `theme.colors.surface`, `theme.borderRadius.md`, `theme.borderWidth` e `theme.colors.outlineVariant`).
- **Interatividade acessível:** `TrTappable` (já provê hover, pressed, focused, disabled, `TrFocusedOutline`, teclado e `Semantics`).
- **Listas agrupadas:** `TrItemGroup` + `TrItem` ou `TrTileGroup` + `TrTile` (já inserem `TrDivider` automaticamente).
- **Menus e detalhes flutuantes:** `TrPopover`, `TrPopoverMenu`, `TrContextMenu`, `TrTooltip`.
- **Feedbacks:** `TrAlert`, `TrBadge`, `TrProgress`, `showTrToast`.

```dart
/// Exemplo de novo componente de domínio composto 100% com trama_ui
/// e totalmente reativo ao TrTheme corrente do projeto.
class FeatureSummaryTile extends StatelessWidget {
  const FeatureSummaryTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.statusLabel,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final String statusLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    return TrCard(
      onTap: onTap,
      padding: EdgeInsets.all(theme.spacing.md),
      child: Row(
        children: [
          TrIcon(TrIcons.squaresFour, color: theme.colors.primary),
          SizedBox(width: theme.spacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.typography.titleSmall),
                SizedBox(height: theme.spacing.xxs),
                Text(
                  subtitle,
                  style: theme.typography.bodySmall.copyWith(
                    color: theme.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: theme.spacing.xs),
          TrBadge(label: statusLabel, variant: TrBadgeVariant.secondary),
        ],
      ),
    );
  }
}
```

### 3.2. Matriz de Disponibilização: Onde Expor Cada Novo Recurso na Tela

Use esta tabela de decisão sempre que adicionar uma nova funcionalidade, módulo ou ação ao sistema:

| Tipo de Novo Recurso | Onde Fica Disponível na **Web / Desktop** | Onde Fica Disponível no **Mobile** | Como Abre o Fluxo |
|---|---|---|---|
| **Novo Módulo / Área Principal** | Novo `TrSidebarGroup` ou `TrSidebarItem` na `TrSidebar` (com sub-rotas em `TrSidebarSubMenuMode.panel`) | Item no drawer da `TrSidebar`; se for uma das 3–5 áreas mais usadas, promover para `primaryDestinationIds` / `TrBottomNavigationBarItem` | Navegação na área de conteúdo do shell |
| **Nova Ação Global Transversal** (ex.: *Criar rápido*, *Assistente IA*) | `primaryAction: TrSidebarAction(...)` no rodapé da sidebar (com atalho via `TrSidebarShortcuts`) ou `utilities` | Renderizado automaticamente como botão de destaque na barra inferior pelo `TrSidebar`, ou em `TrAppBar.actions` | `showTrDialog` / `showTrSheet` / overlay dedicado |
| **Novo CTA de Criação da Página** (ex.: *Adicionar contato*) | **Extrema direita da `TrAppBar`/toolbar** (`TrButton(variant: TrButtonVariant.primary)`) | `TrButton.icon` / `TrHeaderAction` na `TrAppBar` ou CTA fixo em `TrFixedBottomBar` | Ver regra de complexidade abaixo |
| **Nova Ação Secundária da Página** (ex.: *Importar*, *Exportar*, *Filtros*) | À esquerda do CTA primário na toolbar (`ghost` para filtros/colunas, `outline` para ações secundárias) | Botão de ícone (`TrButton.icon`) na `TrAppBar` que abre `showTrSheet(side: TrSheetSide.bottom)` ou `TrPopoverMenu` | Inline / `TrPopover` / `TrSheet` |
| **Nova Ação sobre um Registro** (ex.: *Duplicar*, *Arquivar*, *Ver histórico*) | `TrDataTableActionColumn` (até 4 ícones com `TrTooltip`); se > 4, agrupar em `TrPopoverMenu` (`...`) ou `TrContextMenu` | Toque no `TrListItemCard` abre detalhes; ações extras em `TrListItemCard.actions` ou `showTrSheet(side: TrSheetSide.bottom)` | Ação imediata + `showTrToast`, ou `showTrDialog` se destrutiva |
| **Nova Seção de Detalhes de um Registro** | Nova aba `TrTabEntry` dentro do `TrTabs` do workspace (Arquétipo 6) ou novo card na sidebar de propriedades | Nova aba no `TrTabs` empilhado abaixo do header da entidade | Troca de aba sem sair do contexto |

### 3.3. Regra de Complexidade: Dialog vs Sheet vs Página Dedicada

Ao expor um novo fluxo de criação ou edição na tela, escolha o container pelo volume de campos e contexto:

1. **1 a 5 campos (criação rápida / edição pontual / confirmação):**
   - Web e Mobile: `showTrDialog` com `TrDialog.adaptive` (`maxWidth: 400` para confirmação; `maxWidth: 540` para formulário). No mobile, opcionalmente `showTrSheet(side: TrSheetSide.bottom, showDragHandle: true)` quando houver listas/seletores.
2. **Filtros avançados, preview lateral ou edição contextual (sem perder a lista de vista):**
   - Web: `showTrSheet(side: TrSheetSide.right)`.
   - Mobile: `showTrSheet(side: TrSheetSide.bottom, showDragHandle: true)`.
3. **Fluxo complexo (6+ campos, múltiplas seções, abas, anexos, histórico ou relacionamentos):**
   - Web e Mobile: **Página dedicada** dentro do shell (Arquétipo 6 ou 7) com `TrAppBar(breadcrumbs: [...])` na Web e `showBackButton: true` + `TrFixedBottomBar` no Mobile.

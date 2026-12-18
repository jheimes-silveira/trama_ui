# Blueprints de Telas — `trama_ui` (v0.3.0)

Cada blueprint abaixo traduz um arquétipo real de interface SaaS para **100% `trama_ui`**, respeitando rigorosamente layout, posicionamento de botões, responsividade via `TrBreakpoints` e **100% dos tokens dinâmicos do tema corrente (`final theme = TrTheme.of(context);`)** — garantindo que qualquer customização de cores, espaçamentos, raios de borda, sombras ou tipografia definida no projeto seja herdada automaticamente.

---

## 1. App Shell (Dual-Sidebar + Área Segura)

**Estrutura:**
- `TrAdminShell` organiza sidebar fixa/colapsável à esquerda + header + área de conteúdo delimitada.
- `TrSidebar` usa `subMenuMode: TrSidebarSubMenuMode.panel` no desktop para reproduzir a navegação em dois níveis (sidebar primária + sub-sidebar do módulo), com busca global (`Ctrl+K`), assistente (`Ctrl+J`), barra de utilitários e menu de perfil no rodapé.

```dart
TrAdminShell(
  sidebarBuilder: (context, result) => TrSidebar(
    controller: sidebarController,
    currentDestinationId: currentRouteId,
    onDestinationSelected: onNavigate,
    subMenuMode: TrSidebarSubMenuMode.panel,
    searchEnabled: true,
    searchShortcutLabel: 'Ctrl+K',
    assistantLabel: 'Falar com a IA',
    assistantShortcutLabel: 'Ctrl+J',
    onAssistantToggle: onToggleAssistant,
    showCollapseButton: true,
    groups: sidebarGroups, // List<TrSidebarGroup> com TrSidebarItem
    utilities: sidebarUtilities,
    onUtilityPressed: onUtilityPressed,
    profile: userProfile, // TrSidebarUserProfile
    profileMenuItems: profileMenuItems, // Perfil, Tema Claro/Escuro, Sair
    onProfileItemPressed: onProfileAction,
  ),
  headerBuilder: (context) => TrAppBar(
    title: pageTitle,
    subtitle: pageSubtitle,
    actions: pageToolbarActions, // Busca -> Ghost -> Outline -> Primary (extrema direita)
  ),
  content: TrAutoContentSafeArea(
    child: activePageContent,
  ),
)
```

---

## 2. Tela de Autenticação / Login (Split-Screen Responsivo)

**Regras visuais:**
- **Desktop (`TrBreakpoints.isDesktop(width)`):** Split 50/50 — painel esquerdo institucional (`colors.primaryContainer` ou superfície da marca) + painel direito em `colors.surface` com formulário centralizado (`maxWidth: 360`).
- **Mobile/Tablet:** Coluna única centralizada com padding `spacing.lg`.
- **Ordem vertical do formulário:** Título (`typography.headlineSmall`) → Subtítulo (`typography.bodySmall`, `colors.onSurfaceVariant`) → `spacing.lg` → `TrTextField.email` → `spacing.sm` → `TrTextField.password(showPasswordVisibilityToggle: true)` → Link `Esqueci minha senha` (`TrButton(variant: TrButtonVariant.text)`) alinhado à **direita** → `spacing.md` → `TrButton(variant: TrButtonVariant.primary, isLoading: isSubmitting)` **full-width** (`mainAxisSize: MainAxisSize.max`) → Rodapé discreto centralizado com `TrIcon` + `typography.labelSmall`.

```dart
TrScaffold(
  backgroundColor: theme.colors.surface,
  body: LayoutBuilder(
    builder: (context, constraints) {
      final isDesktop = TrBreakpoints.isDesktop(constraints.maxWidth);
      final form = Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: Padding(
            padding: EdgeInsets.all(theme.spacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Bem-vindo', style: theme.typography.headlineSmall),
                SizedBox(height: theme.spacing.xxs),
                Text(
                  'Faça login para continuar',
                  style: theme.typography.bodySmall.copyWith(
                    color: theme.colors.onSurfaceVariant,
                  ),
                ),
                SizedBox(height: theme.spacing.lg),
                TrTextField.email(controller: emailCtrl, label: 'E-mail'),
                SizedBox(height: theme.spacing.sm),
                TrTextField.password(
                  controller: passwordCtrl,
                  label: 'Senha',
                  showPasswordVisibilityToggle: true,
                ),
                SizedBox(height: theme.spacing.xs),
                Align(
                  alignment: Alignment.centerRight,
                  child: TrButton(
                    label: 'Esqueci minha senha',
                    variant: TrButtonVariant.text,
                    onPressed: onForgotPassword,
                  ),
                ),
                SizedBox(height: theme.spacing.md),
                TrButton(
                  label: 'Entrar',
                  variant: TrButtonVariant.primary,
                  mainAxisSize: MainAxisSize.max,
                  isLoading: isSubmitting,
                  onPressed: onSubmit,
                ),
              ],
            ),
          ),
        ),
      );
      if (!isDesktop) return form;
      return Row(
        children: [
          Expanded(child: brandBanner),
          Expanded(child: form),
        ],
      );
    },
  ),
)
```

---

## 3. Dashboard / Início (KPIs + Grid de Widgets)

**Regras visuais:**
- **Sem sub-sidebar:** usa a largura integral do canvas (`colors.background`).
- **Topo:** Saudação + título à esquerda; seletor de período (`TrSelect` ou `TrBadge`) + botão refresh (`TrButton.icon`, `TrButtonVariant.ghost`) à direita.
- **Faixa de KPIs:** `TrKpiCard` em linha (6 colunas no desktop amplo, 3 no tablet, 2 no mobile), gap `spacing.sm` ou `spacing.md`.
- **Widgets operacionais:** `TrCard` em grid de 2 ou 3 colunas no desktop (1 coluna no mobile). Cada card tem header com `TrIcon` + `typography.titleSmall` à esquerda e `TrButton(label: 'Ver mais', variant: TrButtonVariant.text)` à direita.
- **Estado vazio de widget:** `TrEmptyState` compacto dentro do `TrCard`.

---

## 4. Split-View / Chat / Master-Detail

**Regras visuais:**
- Use **`TrResizable`** com `TrResizableController` para os painéis (Lista de Conversas à esquerda + Canvas da Conversa à direita), permitindo redimensionamento acessível por mouse e teclado.
- **Topo da coluna de lista:** `TrSearchField` expandido + `TrButton.icon(variant: TrButtonVariant.ghost)` para *Nova conversa* (que abre `TrPopover` ou `showTrDialog`).
- **Sub-barra de lista:** Contador em `TrBadge` + ordenação via `TrSelect` / `TrPopoverMenu`.
- **Lista de itens:** `TrItem` ou `TrTile` com `TrAvatar` em `prefix`, nome em `title`, prévia em `subtitle`, horário/contador em `details`/`suffix`.
- **Canvas vazio (nenhum item selecionado):** `TrEmptyState` centralizado.

---

## 5. Listagem / Tabela / CRUD

**Preferencial (alto nível):** `TrListPageTemplate<T>`, que já encapsula AppBar, KPIs opcionais (`TrKpiCard`), filtros, `TrSearchField`, lista responsiva (tabela desktop / `TrListItemCard` mobile), `TrEmptyState`, `TrListPageSkeleton` e paginação.

**Customizado (quando precisar de controle fino):**
- **Topbar:**
  - Esquerda: `title` (`typography.titleLarge`) + `TrBadge(variant: TrBadgeVariant.secondary)` com total.
  - Direita (ordem obrigatória): `TrSearchField` → botões `TrButtonVariant.ghost` (*Período*, *Filtros*, *Colunas*) → botão `TrButtonVariant.outline` (*Gerenciar cargos* / *Exportar*) → **`TrButton(variant: TrButtonVariant.primary)`** (*Adicionar*).
- **Corpo Desktop (`TrBreakpoints.isDesktop`):** `TrDataTable` (full-bleed ou dentro de `TrCard`) com `TrDataTableActionColumn` sempre como **última coluna à direita** usando ações icon-only neutras em repouso com `TrTooltip`.
- **Seleção em Lote (Bulk Action Bar):** Envolva o conteúdo em `TrSafeOverlayStack`. Quando `selectedIds.isNotEmpty`, renderize no rodapé central (`Align(alignment: Alignment.bottomCenter)` com padding `spacing.md`) um `TrCard` elevado (`shadows.lg`) contendo:
  - `TrBadge` com contador (`1 item selecionado`) → `TrDivider` vertical → ações em lote (`TrButtonVariant.ghost`) → `TrDivider` vertical → `TrButton(label: 'Excluir', variant: TrButtonVariant.destructive)` → `TrButton.icon` (`X` para limpar seleção).
- **Corpo Mobile (`TrBreakpoints.isMobile`):** Lista de `TrListItemCard` com `TrListItemMetadata`.
- **Rodapé:** `TrPagination` alinhado ao centro ou direita, separado por `spacing.md`.

---

## 6. Detalhes / Perfil de Registro (2 Colunas + Tabs)

**Quando usar:** Ao clicar em um registro da listagem para visualizar histórico, relacionamentos e editar propriedades sem perder o shell principal (`TrAdminShell` / `TrSidebar`).

- **Topbar (`TrAppBar`):**
  - Esquerda: `breadcrumbs: [TrAppBarBreadcrumb(label: 'Contatos', onTap: onBack), TrAppBarBreadcrumb(label: 'Dados do contato')]`.
  - Direita: ações contextuais em `TrButtonVariant.outline` (ex.: `Seguir`).
- **Corpo (`LayoutBuilder` + `TrBreakpoints`):**
  - **Desktop:** `Row` (ou `TrResizable`) com:
    1. **Sidebar de Propriedades (`SizedBox(width: 300)` + borda direita `colors.outlineVariant`, scroll independente):**
       - Header da entidade: `TrAvatar` + `typography.titleMedium` + subtítulo `colors.onSurfaceVariant` + linha de ações rápidas `TrButtonVariant.outline`.
       - Campos editáveis (`TrTextFormField`, `TrSelectFormField`, `TrMultiSelectFormField`). Ao detectar alterações pendentes (*dirty state*), exibir `TrButton(label: 'Salvar alterações', variant: TrButtonVariant.primary, mainAxisSize: MainAxisSize.max, isLoading: isSaving)`.
       - `TrDivider` + seções expansíveis (`TrAccordion` / `TrCollapsible`).
    2. **Workspace Principal (`Expanded`):**
       - `TrTabs` horizontal (`Visão geral`, `Histórico`, `Arquivos`, etc.) usando `TrTabsController`.
       - Sub-toolbar da aba ativa com título à esquerda e ações `TrButtonVariant.ghost` à direita.
       - Grid de 2 colunas com `TrKpiCard` / `TrCard` (ou `TrAuditTimeline` / `TrTimeline` na aba de histórico).
  - **Mobile/Tablet:** Empilha o Header/Propriedades acima do `TrTabs` em `SingleChildScrollView`.

---

## 7. Formulários, Configurações, Modais, Confirmações e Sheets

### 7.1. Formulário / Configurações em Página
- **Topbar:** Título + subtítulo à esquerda; status de auto-save (`TrBadge` ou `TrIcon` com `colors.success`) **ou** ações em `TrFixedBottomBar` (`[Cancelar]` ghost à esquerda, `[Salvar]` primary à direita).
- **Corpo:** Um ou mais `TrCard` sobre `colors.background`, padding interno `spacing.lg`, campos organizados em grid responsivo (3 colunas desktop / 2 tablet / 1 mobile) com gap `spacing.md`, sempre usando `TrTextFormField`, `TrSelectFormField`, `TrMultiSelectFormField`, `TrCheckboxFormField`, `TrSwitchFormField`, `TrDateField`, `TrTimeField`.
- **Validação:** Não desabilite o botão de submit preventivamente; dispare `formKey.currentState!.validate()` no submit para destacar erros em `colors.error` abaixo dos campos inválidos.

### 7.2. Modal de Formulário (`showTrDialog` + `TrDialog`)
- Largura padrão: `constraints: const BoxConstraints(maxWidth: 540)`.
- Use `TrDialog.adaptive` (ações horizontais alinhadas à direita no desktop; empilhadas no mobile).
- **Ordem obrigatória das ações (com estado de loading):**
  1. `TrButton(label: 'Cancelar', variant: TrButtonVariant.ghost, enabled: !isSaving, onPressed: ...)`
  2. `TrButton(label: 'Adicionar', variant: TrButtonVariant.primary, isLoading: isSaving, onPressed: ...)`
- **Pós-submit:** Feche o modal e dispare `showTrToast` com `TrToast.success(title: 'Registro criado com sucesso!', showCloseButton: true)`.

### 7.3. Modal de Confirmação Destrutiva (`showTrDialog` + `TrDialog`)
- Largura compacta: `constraints: const BoxConstraints(maxWidth: 400)`.
- Layout direto e sem ruído:
  - `title`: nomeia explicitamente o alvo (ex.: `Deletar Contato X?`).
  - `body`: descreve de forma clara o impacto irreversível.
  - `actions`:
    1. `TrButton(label: 'Cancelar', variant: TrButtonVariant.ghost, enabled: !isDeleting, onPressed: ...)`
    2. `TrButton(label: 'Confirmar', variant: TrButtonVariant.destructive, isLoading: isDeleting, onPressed: ...)` (ou `TrButtonVariant.primary` se o app adotar a variante minimalista consistente).
- **Pós-exclusão:** Feche o modal, atualize a lista (exibindo `TrEmptyState` se zerar) e dispare `showTrToast` com `TrToast.success(title: 'Registro excluído com sucesso!', showCloseButton: true)`.

### 7.4. Drawer Lateral / Bottom Sheet (`showTrSheet` + `TrSheet`)
- Use `TrSheetSide.right` no desktop para painéis de filtro avançado ou detalhes rápidos sem sair da página; `TrSheetSide.bottom` no mobile com `showDragHandle: true`.
- Mesmo padrão de rodapé: `[Limpar / Cancelar]` (`ghost`) à esquerda, `[Aplicar / Salvar]` (`primary`) à direita.

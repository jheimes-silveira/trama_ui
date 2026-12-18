---
name: trama-ui-screen-standards
description: >-
  Padroniza a criação, revisão e refatoração de telas Flutter usando exclusivamente
  os recursos, componentes e tokens reais do Design System trama_ui (pub.dev/packages/trama_ui).
  Define arquitetura de layout, shell, arquétipos de tela, posicionamento e hierarquia de botões,
  uso semântico de cores, tipografia, espaçamentos, bordas e elevação — inspirado em padrões SaaS
  de alta densidade (referência Dehut) e totalmente ajustável via TrTheme (light/dark/white-label).
  Use SEMPRE que o usuário pedir para criar, desenhar, padronizar, estruturar ou revisar telas,
  layouts, formulários, tabelas, dashboards, modais ou componentes Flutter com trama_ui.
---

# Padronização de Telas — Trama UI (`trama_ui`)

Esta skill governa a criação e revisão de interfaces Flutter com **padrão visual SaaS de alta densidade, limpo, previsível e acessível**, utilizando **EXCLUSIVAMENTE** os componentes, tokens, enums e helpers disponíveis no pacote [`trama_ui`](https://pub.dev/packages/trama_ui) (v0.3.0+).

> **Regra de Ouro (Trama-UI-Only & Tema Corrente Dinâmico):**
> 1. Nunca invente classes `Tr*` que não existam no catálogo oficial e nunca substitua componentes do `trama_ui` por equivalentes Material crus.
> 2. **Respeite sempre o `TrTheme` corrente do projeto host:** nunca faça hardcode de cores, espaçamentos, raios de borda, espessuras de borda, sombras ou estilos de texto, e **nunca use `TrTokens.space*`, `TrTokens.radius*`, `TrTokens.color*`, `TrTokens.text*` ou `TrTokens.shadow*` em telas**, pois valores estáticos ignoram temas personalizados (white-label, densidade compacta/confortável, light/dark).
> 3. **Toda decisão visual em tela deve ser expressa exclusivamente pelos tokens dinâmicos de `TrTheme.of(context)`** (`colors`, `spacing`, `borderRadius`, `typography`, `shadows`, `borderWidth`). Não altere nem sobrescreva o `TrTheme` do projeto a menos que o usuário peça explicitamente.

---

## Documentação de Referência (Consulte sob demanda)

- **Allowlist completa de componentes, enums e helpers reais do `trama_ui`:** [references/trama-ui-catalog.md](./references/trama-ui-catalog.md)
- **Tabela completa de tokens (`TrTheme` / `TrTokens`) e guia de tema dinâmico Light/Dark:** [references/tokens-and-theme-guide.md](./references/tokens-and-theme-guide.md)
- **Blueprints estruturais Flutter para os 7 arquétipos de tela:** [references/screen-blueprints.md](./references/screen-blueprints.md)
- **Exemplos completos Web vs Mobile, guia de tabelas (`TrDataTable`) e matriz de disponibilização de novos recursos:** [references/web-mobile-tables-and-features.md](./references/web-mobile-tables-and-features.md)

---

## Fluxo Obrigatório de Criação/Revisão de Tela

Siga esta sequência exata ao projetar, implementar ou auditar qualquer tela:

### Passo 1 — Classificar o Arquétipo da Tela
Identifique qual dos 7 arquétipos canônicos a tela implementa e escolha a estrutura oficial correspondente no `trama_ui`:

| Arquétipo | Quando usar | Componentes Base Obrigatórios (`trama_ui`) |
|---|---|---|
| **1. App Shell (Dual-Sidebar)** | Estrutura global de sistemas SaaS/Admin com módulos e sub-rotas | `TrAdminShell` + `TrSidebar` (`subMenuMode: TrSidebarSubMenuMode.panel`) + `TrScaffold` + `TrAutoContentSafeArea` |
| **2. Autenticação / Login** | Telas públicas de entrada, recuperação de senha, OTP | `TrScaffold` + `TrBreakpoints` (split 50/50 no desktop, coluna única no mobile) + `TrTextField.email` / `TrTextField.password` / `TrOtpField` + `TrButton` |
| **3. Dashboard / Visão Geral** | Métricas, KPIs, resumos operacionais e listas curtas | `TrScaffold` + `TrHeader`/`TrAppBar` + `TrKpiCard` + `TrCard` + `TrTabs` + `TrEmptyState` |
| **4. Split-View / Chat / Master-Detail** | Painéis simultâneos (lista à esquerda + detalhe/conversa à direita) | `TrResizable` + `TrResizableController` + `TrSearchField` + `TrItem`/`TrTile` + `TrPopover` |
| **5. Listagem / Tabela / CRUD** | Gestão de registros, filtros, busca, ordenação, ações em lote e paginação | `TrListPageTemplate<T>` (ou `TrDataTable` desktop + `TrListItemCard` mobile) + `TrSafeOverlayStack` (bulk bar) + `TrPagination` + `TrSearchField` + `TrBadge` + `TrEmptyState` |
| **6. Detalhes / Perfil de Registro** | Visualização e edição profunda de 1 registro preservando o shell | `TrAppBar` com `breadcrumbs` + 2 colunas (`Row`/`TrResizable`): sidebar fixa de propriedades (~300px) à esquerda + workspace com `TrTabs`, `TrKpiCard` e `TrAuditTimeline` à direita |
| **7. Formulário / Configurações / Modal / Sheet** | Cadastro, edição, preferências, fluxos auxiliares e confirmações | Página: `TrCard` + `TrLabel` + `TrTextFormField`/`TrSelect`/`TrSwitch` · Modal: `showTrDialog` (`TrDialog.adaptive`) · Drawer lateral/inferior: `showTrSheet` (`TrSheet`) |

Consulte os esqueletos completos em [references/screen-blueprints.md](./references/screen-blueprints.md).

---

### Passo 2 — Definir Layout, Shell e Responsividade

1. **Fonte única de breakpoints:** Use sempre `TrBreakpoints` (`mobile` < 600px, `tablet` 600–900px, `desktop` > 900px) via `TrBreakpoints.isMobile(width)`, `TrBreakpoints.isTablet(width)`, `TrBreakpoints.isDesktop(width)` ou `TrBreakpoints.getDeviceType(width)`.
2. **Hierarquia de Navegação (Dual-Sidebar):**
   - Use `TrSidebar` configurado com `TrSidebarSubMenuMode.panel` (desktop/web) para exibir a barra lateral primária + sub-navegação contextual do módulo, exatamente como no padrão SaaS de referência.
   - Ative recursos nativos da `TrSidebar` quando aplicável: `searchEnabled: true` (`Ctrl+K`), `profile` + `profileMenuItems`, `utilities`, `primaryAction` e `assistantLabel` (`Ctrl+J`).
   - Em mobile (`< TrBreakpoints.mobile`), o `TrSidebar` adapta automaticamente sua apresentação ou combina com `TrBottomNavigationBar`.
3. **Cabeçalho de Página (Topbar):**
   - Use `TrAppBar` ou `TrHeader` com altura compacta e borda inferior via `TrDivider` ou `colors.outlineVariant`.
   - **Esquerda:** Título da página (`typography.titleLarge`, negrito/destaque) + opcionalmente `TrBadge` contador (ex.: `Contatos [12]`) ou subtítulo (`typography.bodySmall` com `colors.onSurfaceVariant`).
   - **Regra de Breadcrumb:** Em telas raiz de módulo (onde o Dual-Sidebar já comunica o contexto), **não** exiba breadcrumb. Em telas de **Detalhes / Sub-nível** (ex.: `Contatos / Dados do contato`), use `TrAppBar(breadcrumbs: [TrAppBarBreadcrumb(...)])` ou `TrBreadcrumb` à esquerda para permitir retorno rápido à listagem.
   - **Direita:** Controles da página em linha única horizontal.
4. **Superfície e Contenção:**
   - Respeite limites do shell com `TrAutoContentSafeArea` / `TrContentSafeArea` / `TrSafeOverlayStack`.
   - Telas de formulário/configuração agrupam campos em `TrCard` (grid de até 3 colunas no desktop, 2 no tablet, 1 no mobile) sobre `colors.background`.
   - Telas de tabela podem ser *full-bleed* (`TrDataTable` ocupando toda a largura) ou *em card* (`TrCard` envolvendo `TrDataTable`).

---

### Passo 3 — Padronizar Posicionamento e Hierarquia de Botões

Toda ação deve usar **`TrButton`** (com `TrButtonVariant`) ou **`TrButton.icon` / `TrIconButton`**. Nunca use `ElevatedButton`, `FilledButton`, `OutlinedButton`, `TextButton` ou `TrLegacyButton`.

#### 3.1. Mapa de Variantes (`TrButtonVariant`)
| Variante | Papel Visual | Quando Usar | Limite por Contexto |
|---|---|---|---|
| `TrButtonVariant.primary` | CTA principal preenchido (`colors.primary` + `colors.onPrimary`) | Ação principal da tela, confirmação de modal/formulário, envio de login | **Máx. 1** por topbar, card ou rodapé de modal |
| `TrButtonVariant.secondary` | Destaque moderado (`colors.secondaryContainer`) | Ação de apoio relevante que compete abaixo do CTA primário | 1–2 por contexto |
| `TrButtonVariant.outline` | Borda fina (`colors.outline`), fundo `colors.surface` | Ações secundárias de toolbar (ex.: *Nova Pasta*, *Gerenciar cargos*, *Exportar*) | Livre (agrupado antes do Primary) |
| `TrButtonVariant.ghost` | Sem borda/fundo, hover sutil | Ações utilitárias de toolbar (*Filtros*, *Colunas*), **Cancelar** em modais, ícones de linha de tabela | Livre |
| `TrButtonVariant.text` | Apenas texto acentuado | Links de ação inline (*Ver mais →*, *Esqueci minha senha*, *+ Criar negócio*, *Selecionar*) | Livre |
| `TrButtonVariant.destructive` | Vermelho semântico (`colors.error`) | Confirmação de exclusão ou ação irreversível (preferencialmente dentro de `TrDialog` de confirmação) | Somente em ações destrutivas explícitas |

#### 3.2. Regras Invioláveis de Posicionamento de Botões
1. **Topbar / Toolbar de Página (Esquerda → Direita):**
   - Alinhados à **extrema direita** da barra superior, na ordem fixa:
     `[TrSearchField]` → `[Ações Ghost: Filtros / Colunas]` → `[Ação Outline/Secondary]` → **`[CTA Primary]` (sempre o último à direita)**.
2. **Modais (`TrDialog`) e Sheets (`TrSheet`):**
   - Rodapé alinhado à **direita** (`TrDialog.horizontal` / `TrDialog.adaptive`).
   - Ordem fixa: **`[Cancelar]` (`TrButtonVariant.ghost`) à esquerda** e **`[Confirmar / Salvar / Adicionar]` (`TrButtonVariant.primary` ou `destructive`) à direita**.
   - Em telas mobile estreitas (empilhamento vertical via `TrDialog.vertical` ou `TrFixedBottomBarStyle.column`), o botão **Primary fica no topo** e o **Cancelar abaixo**.
3. **Formulários de Página Cheia:**
   - Preferir auto-save com indicador discreto (`TrIcon` + texto `colors.success`) em configurações simples, **ou** barra inferior fixa (`TrFixedBottomBar`) com `[Cancelar]` (ghost) à esquerda e `[Salvar]` (primary) à direita.
4. **Linhas de Tabela (`TrDataTable`) e Seleção em Lote (Bulk Action Bar):**
   - Coluna `Ações` sempre como **última coluna à direita** (`TrDataTableActionColumn`), usando botões icon-only compactos `TrButtonVariant.ghost` em cor neutra (`colors.onSurfaceVariant`) com `TrTooltip` — **não** pinte ícones de lixeira de vermelho permanente em todas as linhas da tabela.
   - Quando `TrDataTableSelectionMode.multiple` tiver `>= 1` linha selecionada, exiba uma **Bulk Action Bar flutuante centralizada no rodapé** (`TrSafeOverlayStack` + `Align(alignment: Alignment.bottomCenter)` + `TrCard` com `shadows.lg`): `[Contador TrBadge]` | `[Ações em lote ghost]` | `[Excluir destrutivo]` | `[X sair da seleção]`.
5. **Empty States (`TrEmptyState`) e Login:**
   - Empty state: 1 único CTA centralizado abaixo da descrição.
   - Login/Auth: link auxiliar (*Esqueci minha senha*) alinhado à **direita** acima do CTA; botão `Entrar` **full-width** abaixo dos campos.
6. **Loading, Validação e Espaçamento entre Botões:**
   - **Submit-first:** Não desabilite preventivamente o botão primário de formulários esperando preenchimento; valide no submit via `Form` + `TrTextFormField` / `TrSelectFormField` e destaque erros com `colors.error` abaixo de cada campo inválido.
   - **Durante requisição assíncrona:** Desabilite todos os botões do rodapé (`enabled: false` no `Cancelar`) e ative `isLoading: true` no CTA primário (exibindo `TrProgress` circular à esquerda mantendo o texto original).
   - Espaçamento entre botões irmãos: **`spacing.xs` (8px)** em toolbars compactas e rodapés de modal; **`spacing.sm` (12px)** em ações principais espaçadas.

---

### Passo 3.5 — Ciclo de Vida CRUD: Feedbacks, Edição e Confirmação Destrutiva

1. **Toasts Pós-Ação (`TrToaster` + `showTrToast`):**
   - Posição canônica no desktop: **Topo Direito (`Alignment.topRight`)** via `TrToastStyle` no `TrToaster` raiz.
   - Sempre inclua ícone semântico (`TrToast.success`, `TrToast.warning`, `TrToast.destructive`), mensagem curta e `showCloseButton: true`, com auto-dismiss (~3–4s).
2. **Larguras Padronizadas de Modais (`TrDialog`):**
   - **Confirmação / Alerta:** compacto (`maxWidth: 400`).
   - **Formulário médio (criação/edição):** padrão (`maxWidth: 540`).
   - **Edição profunda / Perfil completo:** prefira **Tela de Detalhes em 2 colunas** (Arquétipo 6) ou `TrSheet(side: TrSheetSide.right)` em vez de modal gigante.
3. **Modal de Confirmação de Exclusão:**
   - Layout direto: título nomeando o registro (`Deletar [Nome]?`) + descrição explícita do impacto + footer à direita com `[Cancelar]` (`TrButtonVariant.ghost`) à esquerda e CTA de confirmação à direita.
   - **Variante do CTA de confirmação:** por padrão de segurança no `trama_ui`, use `TrButtonVariant.destructive` (`colors.error` + `colors.onError`). Caso o projeto adote explicitamente a variante minimalista (referência Dehut), pode usar `TrButtonVariant.primary` mantendo `colors.error` restrito a validações e exclusão em lote — mas a escolha deve ser **única e consistente** em todo o app.
4. **Edição Inline em Tela de Detalhes:**
   - Campos editáveis na sidebar de propriedades revelam um botão **`[Salvar alterações]` (`TrButtonVariant.primary`, full-width)** quando há alterações pendentes (*dirty state*), entrando em `isLoading: true` ao persistir e disparando `showTrToast` de sucesso ao concluir.

---

### Passo 4 — Aplicar Tokens Dinâmicos do Tema Corrente (`TrTheme.of(context)`)

**Regra absoluta:** Um projeto que usa `trama_ui` pode ter um `TrTheme` personalizado (cores, tipografia, escala de `spacing`, `borderRadius`, `shadows` e `borderWidth` próprios). Portanto, **toda tela deve ler exclusivamente `TrTheme.of(context)`** e escolher tokens pelo seu **papel semântico**, jamais por suposição de pixels fixos:

```dart
final theme = TrTheme.of(context);
final colors = theme.colors;
final spacing = theme.spacing;
final radius = theme.borderRadius;
final typography = theme.typography;
final shadows = theme.shadows;
final borderWidth = theme.borderWidth;
```

- **Proibido em telas:** usar `TrTokens.color*`, `TrTokens.space*`, `TrTokens.radius*`, `TrTokens.text*` ou `TrTokens.shadow*` — eles são estáticos e **ignoram qualquer customização do tema corrente** (Light/Dark, densidade ou white-label).
- **Exceção única de constante estática:** breakpoints responsivos via `TrBreakpoints.*` (`mobile`, `tablet`, `desktop`).

#### 4.1. Uso Semântico de Cores (`theme.colors`)
- **Canvas da página:** `colors.background` (nunca branco hardcoded; no dark mode adapta automaticamente).
- **Superfícies elevadas / Cards / Modais / Inputs / Tabelas:** `colors.surface`.
- **Superfície secundária / Sidebar / Headers de tabela / Hover leve:** `colors.surfaceVariant` ou `colors.surfaceContainerHighest`.
- **Bordas e divisores (flat design estruturado):** `colors.outlineVariant` (sutil, padrão para cards/tabelas/sidebar) e `colors.outline` (inputs, foco, botões outline), sempre usando `theme.borderWidth`.
- **Hierarquia de texto:**
  - Títulos e texto principal: `colors.onSurface`
  - Subtítulos, labels secundários, placeholders, empty states, ícones inativos: `colors.onSurfaceVariant`
  - Texto sobre CTA primário: `colors.onPrimary`
  - Itens desabilitados: `colors.disabled`
- **Destaque / Seleção ativa:** `colors.primaryContainer` (fundo suave) + `colors.onPrimaryContainer` ou `colors.primary` (indicador/ícone).
- **Estados Semânticos:**
  - Sucesso: `colors.success` / `colors.successContainer` / `colors.onSuccessContainer`
  - Aviso / Pausa: `colors.warning` / `colors.warningContainer` / `colors.onWarningContainer`
  - Erro / Destrutivo: `colors.error` / `colors.errorContainer` / `colors.onErrorContainer`

#### 4.2. Escala Semântica de Espaçamento (`theme.spacing`)
> Os valores efetivos vêm do tema corrente do projeto (podendo ser mais compactos ou mais amplos que o default `TrSpacing.regular()`). Escolha **sempre pelo papel semântico do token**:

| Token (`theme.spacing.*`) | Papel Semântico (Onde Aplicar) |
|---|---|
| `spacing.xxs` | Micro-gaps: entre label e input, entre título e subtítulo de card, padding interno de menus/chips |
| `spacing.xs` | Gap entre botões de toolbar/modal, gap ícone + texto, margem vertical entre itens de sidebar |
| `spacing.sm` | Padding interno de cards densos (KPIs), gap entre campos em grid, padding interno de células |
| `spacing.md` | **Padrão de margem/padding de página**, padding de cards de conteúdo, gap entre cards em grid |
| `spacing.lg` | Separação entre seções distintas da página, padding interno de `TrDialog` / `TrSheet` |
| `spacing.xl` | Respiro em telas de autenticação, empty states de página inteira, grandes blocos |
| `spacing.xxl`–`xxxxl` | Margens hero ou separações estruturais amplas |

#### 4.3. Escala Tipográfica (`theme.typography`)
- **Título Hero / Login:** `typography.headlineSmall` ou `typography.headlineMedium` (bold, `colors.onSurface`).
- **Título de Página (Topbar `h1`):** `typography.titleLarge` (bold, `colors.onSurface`).
- **Título de Seção / Card / Modal (`h2`):** `typography.titleMedium` ou `typography.titleSmall` (`colors.onSurface`).
- **Corpo / Inputs / Itens de Menu / Células:** `typography.bodyMedium` (`colors.onSurface`).
- **Subtítulos / Metadados / Descrições / Empty State:** `typography.bodySmall` (`colors.onSurfaceVariant`).
- **Botões / Labels de Formulário / Headers de Tabela:** `typography.labelLarge` ou `typography.labelMedium`.
- **Badges / Atalhos (`Ctrl+K`) / Captions / Grupos UPPERCASE:** `typography.labelSmall`.

#### 4.4. Bordas (`theme.borderRadius`, `theme.borderWidth`) e Elevação (`theme.shadows`)
- **Identidade Flat Estruturada:** Cards, painéis, tabelas e inputs usam **borda fina (`theme.borderWidth`) com `colors.outlineVariant` e `shadows.none`**.
- **Elevação reservada apenas a camadas flutuantes:**
  - Cards sutis com destaque leve: `shadows.sm`
  - Popovers, menus dropdown (`TrPopoverMenu`, `TrContextMenu`), barras flutuantes: `shadows.md`
  - Modais (`TrDialog`), Sheets (`TrSheet`), Toasts (`TrToast`): `shadows.lg`
- **Raios de borda (sempre dinâmicos via `theme.borderRadius.*`):**
  - Superfícies full-bleed / divisores: `radius.zero`
  - Controles compactos (inputs, botões, itens de menu/sidebar): `radius.xs` ou `radius.sm` (respeitando o que o tema corrente define)
  - Cards, containers de seção e popovers: `radius.md` (ou `radius.sm` em cards compactos)
  - Modais (`TrDialog`) e Sheets (`TrSheet`): `radius.lg` (ou `radius.onlyTop` / `radius.onlyBottom`)
  - Avatares (`TrAvatar`), badges pílula (`TrBadge`) e indicadores circulares: `radius.full`

---

### Passo 5 — Web vs Mobile, Tabelas e Novos Recursos em Tela

Consulte os exemplos de código completos em [references/web-mobile-tables-and-features.md](./references/web-mobile-tables-and-features.md) e siga estas regras obrigatórias:

1. **Tabelas (`TrDataTable` & `TrListPageTemplate`):**
   - Prefira `TrListPageTemplate<T>` para CRUDs padrão; use `TrDataTable<T>` diretamente quando precisar de seleção múltipla com Bulk Action Bar ou controle fino de colunas.
   - **Web/Desktop:** 5–8 colunas principais, `cellBuilder(context, row, ds)` consumindo sempre `ds` (`TrTheme`), `TrDataTableActionColumn` na última coluna à direita (2–4 ícones com `tooltip`; acima disso, agrupe em `TrPopoverMenu`).
   - **Mobile (`< TrBreakpoints.mobile`):** **nunca** force tabela larga com scroll horizontal como padrão primário — degrade automaticamente para `TrListItemCard` + `TrListItemMetadata` + `TrRefreshIndicator`.
2. **Disponibilização de Novos Recursos em Tela (Web vs Mobile):**
   - **Novo módulo:** `TrSidebarGroup` / `TrSidebarItem` (Web: Dual-Sidebar `panel`; Mobile: drawer + `primaryDestinationIds` / `TrBottomNavigationBar`).
   - **Novo CTA global:** `TrSidebarAction` (`primaryAction` na sidebar desktop; botão de destaque na barra inferior mobile).
   - **Novo CTA de criação da página:** extrema direita da `TrAppBar`/toolbar (`TrButtonVariant.primary`) na Web; `TrHeaderAction` / `TrButton.icon` ou `TrFixedBottomBar` no Mobile.
   - **Onde abrir o fluxo:** 1–5 campos → `showTrDialog` (`TrDialog.adaptive`); filtros/detalhe contextual → `showTrSheet(side: TrSheetSide.right)` na Web e `TrSheetSide.bottom` no Mobile; 6+ campos/abas/histórico → Página dedicada com `TrAppBar(breadcrumbs: [...])` na Web e `showBackButton: true` + `TrFixedBottomBar` no Mobile.
3. **Novos Componentes de Domínio:**
   - Componha **exclusivamente** com primitivos do `trama_ui` (`TrCard`, `TrTappable`, `TrItem`/`TrTile`, `TrPopover`, `TrBadge`, `TrIcon`, `TrLabel`, `TrDivider`) lendo `TrTheme.of(context)`.

---

### Passo 5.5 — Adaptação Fiel da Referência para o `trama_ui` (Sem Recursos Inexistentes)

Quando reproduzir a estética de referência (Dehut) ou customizar para outra marca, **nunca** escreva CSS-like customizado ou widgets paralelos fora do DS. Traduza cada padrão assim:

| Padrão Visual de Referência | Implementação Obrigatória no `trama_ui` |
|---|---|
| Dual-Sidebar + Busca `Ctrl+K` + Botão IA `Ctrl+J` + Utilitários + Perfil | `TrAdminShell` + `TrSidebar(subMenuMode: TrSidebarSubMenuMode.panel, searchEnabled: true, ...)` |
| Botão primário com volume/gradiente ciano | `TrButton(variant: TrButtonVariant.primary)` estilizado via `TrTheme.colors.primary` / `onPrimary` (sem gradiente hardcoded fora do tema) |
| Cantos ultra-enxutos (3px / 7px / 14px) e alta densidade | Ajustar `TrBorderRadius` (`xs`/`sm`/`md`/`lg`) e `TrSpacing` diretamente na fábrica `TrTheme.light(...)` / `TrTheme.dark(...)` |
| Modal com backdrop blur (`backdrop-filter`) | `showTrDialog` + `TrDialog.adaptive` usando `colors.scrim` e `shadows.lg` nativos |
| Split-view de Conversas (3 colunas) | `TrResizable` + `TrResizableController` + `TrSearchField` + `TrItemGroup`/`TrItem` |
| Badge de status colorido (ex.: Pausado, Ativo) | `TrBadge(variant: ...)` ou `TrAlert(variant: ...)` usando `TrBadgeVariant` / `TrAlertVariant` |
| Notificações flutuantes (Sonner) | `TrToaster` na raiz do app + `showTrToast(variant: TrToastVariant.*)` |
| Ícones de interface | Exclusivamente `TrIcon(TrIcons.*)` (Phosphor Icons integrado no `trama_ui`) |

---

### Passo 6 — Checklist Obrigatório de Conformidade (Antes de Entregar)

Antes de considerar qualquer tela pronta ou aprovada, valide **todos** os itens abaixo:

- [ ] **Zero invenção:** Todos os widgets `Tr*`, enums e funções usados constam em [references/trama-ui-catalog.md](./references/trama-ui-catalog.md).
- [ ] **Zero legado:** Nenhum componente `TrLegacy*` foi utilizado.
- [ ] **Zero Material cru substituível:** Nenhum `ElevatedButton`, `TextButton`, `OutlinedButton`, `TextField`, `Card`, `AlertDialog`, `DataTable`, `Scaffold`, `AppBar`, `Checkbox`, `Radio`, `Switch`, `Divider`, `SnackBar` ou `Icons.*` foi usado no lugar de seu equivalente `Tr*`.
- [ ] **Zero hardcoding e zero tokens estáticos em telas:** Nenhuma cor literal (`Color(0x...)`, `Colors.*`), nenhum `EdgeInsets` mágico, nenhum `BorderRadius.circular(...)` solto, nenhum `TextStyle(fontSize: ...)` e **nenhum `TrTokens.space*`/`radius*`/`color*`/`text*`/`shadow*`** dentro de telas — 100% consumido dinamicamente via `TrTheme.of(context)`.
- [ ] **Respeito ao tema corrente:** A tela herda automaticamente cores, espaçamentos, bordas, sombras e tipografia do `TrTheme` ativo no projeto host (seja tema padrão, customizado, white-label, light ou dark), sem sobrescrever o tema do projeto.
- [ ] **Botões e ciclo CRUD padronizados:** No máximo 1 `TrButtonVariant.primary` por contexto; CTA sempre à extrema direita em toolbars e modais (`Cancelar` ghost à esquerda, `Confirmar` à direita); validação no submit (sem bloquear CTA preventivamente); `isLoading: true` + `Cancelar` desabilitado durante submit; ações de linha neutras em repouso; Bulk Action Bar centralizada no rodapé quando houver seleção múltipla; `TrDialog` compacto (`maxWidth: 400`) para confirmações e `maxWidth: 540` para formulários.
- [ ] **Responsividade verificada:** Breakpoints tratados exclusivamente via `TrBreakpoints` (`mobile` / `tablet` / `desktop`), com degradação limpa de tabelas para `TrListItemCard` no mobile.
- [ ] **Estados completos:** Loading (`TrSkeleton` / `TrListPageSkeleton` / `TrProgress`), Vazio (`TrEmptyState`), Erro inline (`TrLabel`/`TrTextFormField` com `colors.error` ou `TrAlert(variant: TrAlertVariant.destructive)`) e Sucesso/Feedback (`showTrToast` em `topRight` com `showCloseButton: true`) cobertos.

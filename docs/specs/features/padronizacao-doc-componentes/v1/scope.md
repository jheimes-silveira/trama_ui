# SCOPE -- MiniSpec (Mobile)

> **Variante**: mobile
> **Plataformas**: iOS+Android (cross-platform Flutter, incluindo Desktop/Web para o app `example`)
> **Stack**: Flutter / Dart (`sdk: ^3.11.4`)

## 1. O que está incluído
- [x] **Inventário cruzado** entre `lib/src/components/` (excluindo `_internal`, `_legacy` e utilitários internos de apoio), `example/lib/presentation/pages/` e o menu/roteamento (`example/lib/app_router.dart`, `example/lib/shell_page.dart`, `example/lib/data/models/menu_model.dart`).
- [x] **Padronização em ondas por categoria** aplicando a skill `create-new-componente-doc` (e `create-new-storybook-ds` na 5ª aba) para todos os componentes públicos ativos voltados ao consumidor final:
  - **Onda 1 — `containers`, `layout`, `feedback`**: validar os 9 componentes já 5/5 (`card`, `grid_view`, `layout_grid`, `divider`, `resizable`, `scaffold`, `alert`, `progress`, `top_snackbar`) e padronizar páginas planas (`empty_state`, `skeleton`) quando corresponderem a componentes públicos ativos.
  - **Onda 2 — `data_presentation`**: adicionar `*_storybook.dart` e corrigir desvios críticos em `accordion`, `avatar`, `badge`, `calendar`, `item`, `item_group`, `line_calendar` (e resolver duplicidade de `data_presentation/card` vs `containers/card`).
  - **Onda 3 — `overlay` e `tile`**: adicionar `*_storybook.dart` e corrigir desvios críticos em `context_menu`, `dialog`, `persistent_sheet`, `popover`, `popover_menu`, `sheet`, `toast`, `tooltip`, `select_menu_tile`, `select_tile_group`, `tile`, `tile_group`.
  - **Onda 4 — `form` e `inputs`**: completar abas faltantes (`variants`, `accessibility`, `storybook`) e corrigir desvios críticos em `autocomplete`, `button`, `checkbox`, `date_field`, `label`, `multi_select`, `otp_field`, `picker`, `radio`, `select`, `select_group`, `slider`, `switch`, `text_field`, `text_form_field`, `time_field`, `time_picker`, `chosen`, `input`, `search_field`, `selection_group` (e consolidar páginas soltas de `buttons/` com `form/button`).
  - **Onda 5 — `navigation`, `lists`, `foundation` (apenas `collapsible`) e `specialized`**: adicionar `*_storybook.dart` e padronizar `bottom_navigation_bar`, `breadcrumb`, `header`, `pagination`, `sidebar`, `tabs`, `collapsible`, páginas planas de `navigation`/`lists` e componentes públicos ativos de `specialized` (`data_table`, `document_viewer`, `enterprise_status`, `fading_network_product_image`, `html_text`, `paged_grid_view`, `pdf_viewer`, `product_description_webview`, `product_image_empty`, `side_menu`, `timeline`, etc.).
- [x] **Auditoria e correção do menu inicial e rotas** (`app_router.dart`, `shell_page.dart`, `menu_model.dart`, `documentation_sidebar.dart`): garantir que 100% dos componentes públicos ativos estejam mapeados na categoria correta, sem links quebrados, duplicatas ou páginas órfãs, preservando as categorias atuais.
- [x] **Verificação leve de integridade**: criar teste automatizado em `example/test/catalog_integrity_test.dart` validando que todas as entradas do menu possuem rota válida, sem duplicatas e que os componentes padronizados expõem a estrutura de 5 abas (`ComponentDocTabsScaffold`).

---

## 2. O que está fora do escopo
- [ ] Documentar pastas `_internal` e `_legacy` em `lib/src/components/`.
- [ ] Criar página própria de 5 abas no menu para utilitários auxiliares internos de apoio (`focused_outline`, `portal`, `tappable`).
- [ ] Reescrever integralmente abas (`overview`, `variants`, `code`, `accessibility`) que já estejam conformes ao padrão `create-new-componente-doc` e legíveis nos temas claro/escuro.
- [ ] Reorganizar ou unificar categorias existentes do menu inicial (ex.: fundir `inputs` com `form` ou `containers` com `layout`).
- [ ] Adicionar badges temporários de status/cobertura no menu lateral.
- [ ] Configurar gate bloqueante em CI (GitHub Actions) para validar novos componentes.

---

## 3. Definições Técnicas

### 3.1 Visão em Árvore

```
example/
├── lib/
│   ├── app_router.dart                                          [M]
│   ├── shell_page.dart                                          [M]
│   ├── data/
│   │   └── models/
│   │       └── menu_model.dart                                  [M]
│   └── presentation/
│       ├── widgets/
│       │   ├── component_doc_tabs_scaffold.dart                 [R]
│       │   ├── documentation_sidebar.dart                       [R]
│       │   ├── documentation_widgets.dart                       [R]
│       │   └── do_and_dont_widgets.dart                         [R]
│       └── pages/
│           ├── layout/divider/                                  [R]
│           ├── data_presentation/<componente>/
│           │   ├── <componente>_storybook.dart                  [N]
│           │   └── <componente>_{overview,variants,code,accessibility}.dart [M]
│           ├── overlay/<componente>/
│           │   ├── <componente>_storybook.dart                  [N]
│           │   └── <componente>_{overview,variants,code,accessibility}.dart [M]
│           ├── tile/<componente>/
│           │   ├── <componente>_storybook.dart                  [N]
│           │   └── <componente>_{overview,variants,code,accessibility}.dart [M]
│           ├── form/<componente>/
│           │   ├── <componente>_{variants,accessibility,storybook}.dart [N]
│           │   └── <componente>_{overview,code}.dart            [M]
│           ├── inputs/<componente>/                             [N/M]
│           ├── navigation/<componente>/                         [N/M]
│           ├── lists/<componente>/                              [N/M]
│           ├── foundation/collapsible/
│           │   ├── collapsible_{variants,storybook}.dart        [N]
│           │   └── collapsible_{overview,code,accessibility}.dart [M]
│           ├── feedback/{empty_state,skeleton}/                 [N/M]
│           └── specialized/<componente>/                        [N]
└── test/
    └── catalog_integrity_test.dart                              [N]
```

Legenda: `[N]` Novo &nbsp; `[M]` Modificado &nbsp; `[R]` Referência

### 3.2 Arquivos Envolvidos

| Arquivo | Ação | Descrição |
|---------|------|-----------|
| `example/lib/presentation/pages/<categoria>/<componente>/<componente>_storybook.dart` | criar | Criar a 5ª aba Storybook (seguindo `create-new-storybook-ds`) para todos os componentes públicos ativos que ainda não a possuem (~50+ arquivos divididos nas Ondas 2 a 5). |
| `example/lib/presentation/pages/<categoria>/<componente>/<componente>_{overview,variants,code,accessibility}.dart` | criar / modificar | Criar abas ausentes (ex.: `variants`/`accessibility` em `form/*` e componentes hoje em páginas planas) e corrigir desvios críticos (tema escuro, API atualizada, `DoAndDontList` com exemplos expansíveis, 3+ cenários reais) sem reescrever abas já conformes. |
| `example/lib/presentation/pages/<categoria>/<componente>_page.dart` | criar / modificar | Garantir que a página wrapper de cada componente use `ComponentDocTabsScaffold` expondo exatamente as 5 abas (`Visão Geral`, `Variantes`, `Código`, `Acessibilidade`, `Storybook`). |
| `example/lib/app_router.dart` | modificar | Garantir rotas válidas e únicas para 100% dos componentes públicos ativos, removendo duplicatas ou links quebrados. |
| `example/lib/shell_page.dart` e `example/lib/data/models/menu_model.dart` | modificar | Auditar e atualizar a definição das seções/itens do menu inicial para refletir 100% dos componentes públicos ativos nas categorias existentes. |
| `example/test/catalog_integrity_test.dart` | criar | Teste automatizado verificando unicidade de IDs/rotas do menu, ausência de rotas quebradas e presença das 5 abas padrão nos componentes documentados. |

> **Legenda de Ações:** `criar` | `modificar` | `remover`

### 3.3 Telas / Componentes

- **Design de referência**: —

| Tela / Componente | Rota | Tipo (page/widget/sheet) | Descrição |
|-------------------|------|--------------------------|-----------|
| Onda 1 (`containers`, `layout`, `feedback`) | `components/{containers,layout,feedback}/*` | page (5 abas) | Validar 9 componentes já 5/5 e padronizar `empty_state`/`skeleton` se públicos ativos. |
| Onda 2 (`data_presentation`) | `components/data-presentation/*` | page (5 abas) | Completar Storybook e desvios críticos em 7 componentes + resolver duplicata de `card`. |
| Onda 3 (`overlay`, `tile`) | `components/{overlay,tile}/*` | page (5 abas) | Completar Storybook e desvios críticos em 12 componentes (8 overlay + 4 tile). |
| Onda 4 (`form`, `inputs`) | `components/{form,inputs}/*` | page (5 abas) | Completar abas faltantes (2/5, 3/5 e 4/5 → 5/5) e consolidar `buttons/` com `form/button`. |
| Onda 5 (`navigation`, `lists`, `foundation/collapsible`, `specialized`) | `components/{navigation,lists,foundation,specialized}/*` | page (5 abas) | Completar Storybook em `navigation`, migrar páginas planas de `lists`/`specialized` e completar `collapsible`. |
| Menu Inicial (`DocumentationSidebar` / `ShellPage`) | `/` (`inicio`) | widget/shell | Menu lateral auditado cobrindo 100% dos componentes públicos ativos sem duplicatas ou órfãos. |

### 3.4 Estado / Store

| Store / BLoC | Solução (BLoC/Riverpod/Provider/Redux) | Estado | Persistência |
|--------------|-----------------------------------------|--------|--------------|
| Estado local de playgrounds e storybooks | `StatefulWidget` (`setState`) + `TrStorybookThemeMixin` | Propriedades selecionadas no playground/storybook e alternância de tema claro/escuro | Nenhuma (estado efêmero em memória) |

### 3.5 Integração com APIs (consumo)

N/A — O aplicativo `example` é um catálogo local de documentação de componentes sem consumo de APIs de backend.

### 3.6 Integração com Hardware

N/A — Não há integração direta com hardware (câmera, GPS, biometria). Componentes que exibem PDF/WebView (`pdf_viewer`, `document_viewer`, `product_description_webview`) devem usar preview com fallback seguro quando o ambiente de execução/teste não suportar plataforma nativa.

### 3.7 Sincronização (offline-first)

N/A — Não há banco local nem sincronização offline; todo o conteúdo da documentação é estático no app `example`.

### 3.8 i18n / a11y

- **Idiomas**: Português Brasileiro (`pt-BR`) com acentuação correta em toda a documentação, títulos, descrições e exemplos.
- **Solução i18n**: Texto direto em `pt-BR` (padrão atual do app `example`).
- **Padrão a11y**: WCAG 2.1 AA + VoiceOver/TalkBack.
- **Considerações**:
  - Todas as cores, bordas e tipografias derivadas de `TrTheme.of(context)` garantindo contraste adequado nos temas claro e escuro (nunca usar `RichText` sem cor explícita; preferir `Text.rich` com `ds.colors.onSurface`).
  - Toda aba `*_accessibility.dart` documenta critérios WCAG 2.1 AA (`UsageRule`) e boas práticas (`DoAndDontList`).
  - Toda aba `*_storybook.dart` envolve o preview em `Scaffold(backgroundColor: ds.colors.background)` dentro do device para evitar linhas amarelas de `Text` sem ancestral `Material`.

### 3.9 Feature Flags

N/A — Não há feature flags envolvidas.

### 3.10 Dependências de Pacotes

| Pacote | Versão | Plataforma (iOS/Android/Cross) | Motivo |
|--------|--------|--------------------------------|--------|
| `trama_ui` | `path: ../` | Cross | Biblioteca alvo cujos componentes são documentados (já presente em `example/pubspec.yaml`). |
| `go_router` | `^14.8.1` | Cross | Roteamento do app `example` (já presente). |
| `storybook_ds` | `^1.4.1` | Cross | Renderização da 5ª aba Storybook interativo (já presente). |
| `flutter_test` | SDK | Cross | Execução do teste de integridade `example/test/catalog_integrity_test.dart` (já presente). |

---

## 4. Critérios de Aceite (técnicos)
- [ ] 100% dos componentes de UI públicos ativos voltados ao consumidor final possuem as 5 abas padrão (`overview`, `variants`, `code`, `accessibility`, `storybook`) acessíveis via `ComponentDocTabsScaffold`.
- [ ] Nenhum componente em `_internal`, `_legacy` ou utilitário auxiliar (`focused_outline`, `portal`, `tappable`) foi promovido indevidamente a página de consumidor final no menu.
- [ ] Cada aba `overview` revisada/criada contém Playground Interativo, `DoAndDontList` com exemplos expansíveis e 3+ exemplos em situações reais de aplicação.
- [ ] Cada aba `storybook` segue `create-new-storybook-ds` (3 contextos reais + Isolado, 4–6 cenários prontos, 1 instância do componente alvo, `Scaffold` interno, suporte a tema claro/escuro via `TrStorybookThemeMixin`).
- [ ] 100% dos componentes públicos ativos estão mapeados no menu inicial na categoria correspondente, sem rotas quebradas, duplicatas ou componentes órfãos.
- [ ] `flutter analyze` executado em `example/` retorna **0 issues** ao final de cada onda.
- [ ] `flutter test` executado em `example/` passa com **100% dos testes verdes**, incluindo `example/test/catalog_integrity_test.dart`.

---

## 5. Observações
- **ADRs Aplicáveis nesta Feature**: Sem ADRs ativas no projeto (`docs/adr/` inexistente).
- **Candidatos a ADR**: nenhum (a solução reutiliza integralmente padrões já consolidados no projeto — `layout/divider`, `ComponentDocTabsScaffold`, `storybook_ds` e `go_router`, sem nova decisão arquitetural transversal).
- **Pontos de atenção**:
  - Verificar na Onda 2 a duplicidade entre `example/lib/presentation/pages/containers/card/` (5/5) e `example/lib/presentation/pages/data_presentation/card/` (4/5) para manter uma única fonte canônica no menu.
  - Em componentes que dependem de WebView, PDF ou imagens de rede (`pdf_viewer`, `document_viewer`, `product_description_webview`, `fading_network_product_image`), garantir fallback visual seguro no Storybook e no teste automatizado para não quebrar em ambiente headless.
  - A execução será fatiada em ondas por categoria na etapa de Tasks (`task_plan.md`) para manter diffs revisáveis e validação incremental.

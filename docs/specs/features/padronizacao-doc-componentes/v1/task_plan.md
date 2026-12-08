# TASK PLAN – Padronização da Documentação de Componentes e Auditoria do Menu Inicial

## 1. Identificação
- **Feature**: `padronizacao-doc-componentes` (v1)
- **Intent**: `docs/specs/features/padronizacao-doc-componentes/v1/intent.md`
- **Scope**: `docs/specs/features/padronizacao-doc-componentes/v1/scope.md`
- **Responsável**: `flutter-developer` (executor padrão)
- **Data**: 2026-12-08
- **Status**: Concluído

---

## 2. Objetivo Técnico
Padronizar em ondas incrementais por categoria todos os componentes de UI públicos ativos do `trama_ui` no app `example` segundo o padrão de 5 abas (`create-new-componente-doc` + `create-new-storybook-ds`), auditar e sincronizar 100% do menu inicial e rotas (`app_router.dart`, `shell_page.dart`, `menu_model.dart`), e adicionar a suíte automatizada de integridade `example/test/catalog_integrity_test.dart`.

---

## 3. Macro-Fases (alto nível)
- **Fase 1 – Preparação e Onda 1 (Baseline)**
  - Objetivo: Cruzar inventário de componentes públicos ativos, validar os 9 componentes já 5/5 (`containers`, `layout`, `feedback`) e padronizar `empty_state`/`skeleton`.
  - Tasks: T1
- **Fase 2 – Padronização em Ondas por Categoria (Paralelizável)**
  - Objetivo: Completar as 5 abas padrão (criando os `*_storybook.dart` e abas ausentes, corrigindo desvios críticos) nas categorias restantes em paralelo por diretórios disjuntos.
  - Tasks: T2, T3, T4, T5
- **Fase 3 – Integração do Menu e Verificação de Integridade**
  - Objetivo: Auditar e sincronizar o menu inicial e `GoRouter` (sem duplicatas, órfãos ou utilitários internos) e implementar o teste contínuo de integridade do catálogo.
  - Tasks: T6, T7

---

## 4. Lista de Tasks (visão macro)

| ID | Nome da Task | Arquivo | Fase | Dependências | Pode Rodar em Paralelo? (derivado) | Status |
|----|-------------|---------|------|-------------|------------------------------------|--------|
| T1 | Inventário cruzado e Onda 1 (`containers`, `layout`, `feedback`) | [T1](tasks/T1.md) | Fase 1 | — | Não | Concluído |
| T2 | Onda 2 — Padronização de `data_presentation` | [T2](tasks/T2.md) | Fase 2 | T1 | Sim | Concluído |
| T3 | Onda 3 — Padronização de `overlay` e `tile` | [T3](tasks/T3.md) | Fase 2 | T1 | Sim | Concluído |
| T4 | Onda 4 — Padronização de `form`, `inputs` e incorporação de `buttons/` em `form/button` | [T4](tasks/T4.md) | Fase 2 | T1 | Sim | Concluído |
| T5 | Onda 5 — Padronização de `navigation`, `lists`, `foundation/collapsible` e `specialized` | [T5](tasks/T5.md) | Fase 2 | T1 | Sim | Concluído |
| T6 | Auditoria e atualização do menu inicial e rotas | [T6](tasks/T6.md) | Fase 3 | T2, T3, T4, T5 | Não | Concluído |
| T7 | Teste automatizado de integridade do catálogo | [T7](tasks/T7.md) | Fase 3 | T6 | Não | Concluído |

---

## 5. Ordem de Execução

```
T1 -> [T2 | T3 | T4 | T5] (paralelo) -> T6 -> T7
```

### Grafo de Dependências
| Task | Depende de | Status |
|------|------------|--------|
| T1 | — | Concluído |
| T2 | T1 | Concluído |
| T3 | T1 | Concluído |
| T4 | T1 | Concluído |
| T5 | T1 | Concluído |
| T6 | T2, T3, T4, T5 | Concluído |
| T7 | T6 | Concluído |

---

## 6. Arquivos / Áreas Impactadas (visão consolidada)

| Área | Arquivos | Ação |
|------|----------|------|
| `example/lib/presentation/pages/{containers,layout,feedback}/` | `empty_state/*`, `skeleton/*`, ajustes críticos | criar / modificar |
| `example/lib/presentation/pages/data_presentation/` | `*_storybook.dart` (7), `*_page.dart`, resolução duplicata `card` | criar / modificar |
| `example/lib/presentation/pages/{overlay,tile}/` | `*_storybook.dart` (12), `*_page.dart`, ajustes críticos | criar / modificar |
| `example/lib/presentation/pages/{form,inputs}/` | abas faltantes (17 `form` + `inputs`), incorporação `buttons/` em `form/button` | criar / modificar |
| `example/lib/presentation/pages/{navigation,lists,foundation,specialized}/` | `*_storybook.dart`, `collapsible`, páginas planas + fallback headless | criar / modificar |
| `example/lib/` (roteamento e menu) | `app_router.dart`, `shell_page.dart`, `data/models/menu_model.dart` | modificar |
| `example/test/` | `waves/wave{1..5}_*_test.dart`, `catalog_integrity_test.dart` | criar |

> **Legenda de Ações:** `criar` | `modificar` | `remover`

---

## 7. Critérios de Conclusão Geral
- [x] Todas as 7 tasks (T1–T7) concluídas
- [x] 100% dos componentes públicos ativos voltados ao consumidor final com 5 abas padrão
- [x] 100% do menu inicial e rotas auditados sem duplicatas, órfãos ou links quebrados
- [x] `flutter analyze` em `example/` sem issues no escopo das tasks (restam 21 `info` `deprecated_member_use` pré-existentes em `examples/` = débito D1)
- [x] `flutter test` em `example/` passa com **61/61 testes verdes** (incluindo `catalog_integrity_test.dart`)

---

## 8. Notas para a LLM Executora
- Seguir integralmente `.agents/skills/create-new-componente-doc/SKILL.md` e `.agents/skills/create-new-storybook-ds/SKILL.md`, tomando `example/lib/presentation/pages/layout/divider/` como referência canônica.
- **Nunca** editar `app_router.dart`, `shell_page.dart` ou `menu_model.dart` durante T1–T5 (concentrado em T6 para permitir paralelismo seguro em T2–T5).
- Não reescrever abas já conformes; focar em completar as 5 abas e corrigir desvios críticos (tema escuro, API atualizada, `DoAndDontList` com exemplos expansíveis, cenários reais).
- Excluir `_internal`, `_legacy`, `focused_outline`, `portal` e `tappable` do menu de componentes do consumidor final.
- **Não remover** arquivos de `buttons/`, `example/lib/presentation/pages/examples/*_example_page.dart` ou `data_presentation/card_page.dart` em T1–T5: `app_router.dart`, `menu_model.dart` e `example/lib/presentation/pages.dart` os importam/exportam. A remoção de entradas/rotas duplicadas (e do export órfão em `pages.dart`) é feita em **T6**.
- **Aproveitar as suítes existentes** em vez de duplicar cobertura: `example/test/component_pages_tabs_test.dart` (5 abas de 52 rotas), `catalog_menu_and_routes_test.dart`, `catalog_e2e_flow_test.dart`, `routing/onda1_catalog_integration_test.dart`, `widgets/component_doc_tabs_scaffold_test.dart` e `documentation_sidebar_test.dart`. Estender/reexecutar; as novas `waves/*` e `catalog_integrity_test.dart` devem complementar, não reaproveitar lógica já coberta.
- **Escopo amplo (recomendação)**: T4 (~17 `form` + `inputs`) e T5 (`navigation`/`lists`/`specialized`) são grandes e podem exceder a janela do executor. Se necessário, subdividir internamente por subcategoria para manter diffs atômicos, **sem** alterar a numeração T1–T7 nem as dependências/paralelismo declarados.

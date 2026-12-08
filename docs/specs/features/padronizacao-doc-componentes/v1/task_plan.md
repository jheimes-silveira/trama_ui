# TASK PLAN – Padronização da Documentação de Componentes e Auditoria do Menu Inicial

## 1. Identificação
- **Feature**: `padronizacao-doc-componentes` (v1)
- **Intent**: `docs/specs/features/padronizacao-doc-componentes/v1/intent.md`
- **Scope**: `docs/specs/features/padronizacao-doc-componentes/v1/scope.md`
- **Responsável**: `flutter-developer` (executor padrão)
- **Data**: 2026-12-08
- **Status**: Rascunho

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
| T1 | Inventário cruzado e Onda 1 (`containers`, `layout`, `feedback`) | [T1](tasks/T1.md) | Fase 1 | — | Não | A Fazer |
| T2 | Onda 2 — Padronização de `data_presentation` | [T2](tasks/T2.md) | Fase 2 | T1 | Sim | A Fazer |
| T3 | Onda 3 — Padronização de `overlay` e `tile` | [T3](tasks/T3.md) | Fase 2 | T1 | Sim | A Fazer |
| T4 | Onda 4 — Padronização de `form`, `inputs` e consolidação de `buttons/` | [T4](tasks/T4.md) | Fase 2 | T1 | Sim | A Fazer |
| T5 | Onda 5 — Padronização de `navigation`, `lists`, `foundation/collapsible` e `specialized` | [T5](tasks/T5.md) | Fase 2 | T1 | Sim | A Fazer |
| T6 | Auditoria e atualização do menu inicial e rotas | [T6](tasks/T6.md) | Fase 3 | T2, T3, T4, T5 | Não | A Fazer |
| T7 | Teste automatizado de integridade do catálogo | [T7](tasks/T7.md) | Fase 3 | T6 | Não | A Fazer |

---

## 5. Ordem de Execução

```
T1 -> [T2 | T3 | T4 | T5] (paralelo) -> T6 -> T7
```

### Grafo de Dependências
| Task | Depende de | Status |
|------|------------|--------|
| T1 | — | A Fazer |
| T2 | T1 | A Fazer |
| T3 | T1 | A Fazer |
| T4 | T1 | A Fazer |
| T5 | T1 | A Fazer |
| T6 | T2, T3, T4, T5 | A Fazer |
| T7 | T6 | A Fazer |

---

## 6. Arquivos / Áreas Impactadas (visão consolidada)

| Área | Arquivos | Ação |
|------|----------|------|
| `example/lib/presentation/pages/{containers,layout,feedback}/` | `empty_state/*`, `skeleton/*`, ajustes críticos | criar / modificar |
| `example/lib/presentation/pages/data_presentation/` | `*_storybook.dart` (7), `*_page.dart`, resolução duplicata `card` | criar / modificar |
| `example/lib/presentation/pages/{overlay,tile}/` | `*_storybook.dart` (12), `*_page.dart`, ajustes críticos | criar / modificar |
| `example/lib/presentation/pages/{form,inputs}/` | abas faltantes (17 `form` + `inputs`), consolidação `buttons/` | criar / modificar |
| `example/lib/presentation/pages/{navigation,lists,foundation,specialized}/` | `*_storybook.dart`, `collapsible`, páginas planas + fallback headless | criar / modificar |
| `example/lib/` (roteamento e menu) | `app_router.dart`, `shell_page.dart`, `data/models/menu_model.dart` | modificar |
| `example/test/` | `waves/wave{1..5}_*_test.dart`, `catalog_integrity_test.dart` | criar |

> **Legenda de Ações:** `criar` | `modificar` | `remover`

---

## 7. Critérios de Conclusão Geral
- [ ] Todas as 7 tasks (T1–T7) concluídas
- [ ] 100% dos componentes públicos ativos voltados ao consumidor final com 5 abas padrão
- [ ] 100% do menu inicial e rotas auditados sem duplicatas, órfãos ou links quebrados
- [ ] `flutter analyze` em `example/` retorna **0 issues**
- [ ] `flutter test` em `example/` passa com **100% dos testes verdes** (incluindo `catalog_integrity_test.dart`)

---

## 8. Notas para a LLM Executora
- Seguir integralmente `.agents/skills/create-new-componente-doc/SKILL.md` e `.agents/skills/create-new-storybook-ds/SKILL.md`, tomando `example/lib/presentation/pages/layout/divider/` como referência canônica.
- **Nunca** editar `app_router.dart`, `shell_page.dart` ou `menu_model.dart` durante T1–T5 (concentrado em T6 para permitir paralelismo seguro em T2–T5).
- Não reescrever abas já conformes; focar em completar as 5 abas e corrigir desvios críticos (tema escuro, API atualizada, `DoAndDontList` com exemplos expansíveis, cenários reais).
- Excluir `_internal`, `_legacy`, `focused_outline`, `portal` e `tappable` do menu de componentes do consumidor final.

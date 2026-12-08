# Run Report — Padronização da Documentação de Componentes e Auditoria do Menu Inicial

> Snapshot do run `agent-spec-minispec-run-tasks`. Feature: `padronizacao-doc-componentes` (v1). Concluído em 2026-12-08.

## 1. Resumo do Run

| Task | Nome | Modelo | Arquivos | QA | Tech Review |
|------|------|--------|----------|----|-------------|
| T1 | Inventário cruzado e Onda 1 (`containers`, `layout`, `feedback`) | sonnet | 11 criados, 2 mod | APROVADO_COM_OBSERVACOES | — (gates `[qa]`) |
| T2 | Onda 2 — Padronização de `data_presentation` | sonnet | 8 criados, 21 mod | APROVADO | — (gates `[qa]`) |
| T3 | Onda 3 — Padronização de `overlay` e `tile` | opus | 14 criados, 12 mod | APROVADO | — (gates `[qa]`) |
| T4 | Onda 4 — Padronização de `form`, `inputs` e incorporação de `buttons/` | opus | 37 criados, 36 mod, 8 removidos | APROVADO | — (gates `[qa]`) |
| T5 | Onda 5 — Padronização de `navigation`, `lists`, `foundation/collapsible`, `specialized` | opus | ~99 criados, 14 mod | APROVADO | — (gates `[qa]`) |
| T6 | Auditoria e atualização do menu inicial e rotas | sonnet | 1 criado, 7 mod, 9 removidos | APROVADO (retry 1) | APROVADO_COM_OBSERVACOES |
| T7 | Teste automatizado de integridade do catálogo | sonnet | 0 criados, 2 mod | APROVADO_COM_OBSERVACOES | — (gates `[qa]`) |

**Suíte final**: `flutter test` em `example/` = **61/61 verdes**. `flutter analyze` = 21 `info` pré-existentes (débito D1), 0 erros.

## 2. Débitos Técnicos Não Resolvidos

### D1 · BAIXO · style · T1/T6/T7 · QA
- **Onde**: `example/lib/presentation/pages/examples/{data_table_example_page,example_list_page,examples_page,side_menu_example_page}.dart`
- **Problema**: 21 `info` `deprecated_member_use` (`TrTopSnackbar`→`TrToast`, `TrAppBar`→`TrHeader`, `TrSideMenu`→`TrSidebar`).
- **O que fazer**: migrar as APIs depreciadas numa task de cleanup.

### D2 · BAIXO · naming · T4 · QA
- **Onde**: `example/lib/presentation/pages/inputs/input/` (`input_visao_geral.dart`, `input_codigo.dart`, `input_acessibilidade.dart`)
- **Problema**: nomenclatura fora do padrão `overview/code/accessibility`.
- **O que fazer**: renomear.

### D3 · BAIXO · project_pattern · T6 · Tech Review
- **Onde**: `example/lib/data/models/menu_model.dart:896,903,917,924,931,938`
- **Problema**: 7 itens novos de `specialized` com `pageBuilder` hardcoded, divergindo do padrão injetável.
- **O que fazer**: adicionar parâmetros `Widget Function()? xxxPage`.

### D4 · BAIXO · testability · T6 · Tech Review
- **Onde**: `example/test/routing/onda1_catalog_integration_test.dart`
- **Problema**: teste "Voltar sem pilha → sem GoError" substituído sem marcador `SUT_IS_CORRECT_BECAUSE:`; cobertura de pop-sem-pilha perdida.
- **O que fazer**: justificar/adicionar asserção equivalente.

### D5 · BAIXO · code_quality · T6 · Tech Review
- **Onde**: `example/test/catalog_menu_and_routes_test.dart:10,13,32`
- **Problema**: rótulo "8 categorias" desatualizado (taxonomia real = 9 temáticas incl. `containers`).
- **O que fazer**: atualizar rótulo.

> Para transformar o débito em versão de limpeza, rode `/agent-spec-debt-resolution padronizacao-doc-componentes` (decisão sua — não auto-executo).

## 3. Tasks Bloqueadas

✅ Nenhuma task bloqueada.

## 4. Notas para Revisão Humana

- **Desvios de escopo sinalizados na T5** (gates `[qa]`, sem Tech Review — REVISAR): `example/lib/presentation/widgets/do_and_dont_widgets.dart` e `documentation_widgets.dart` modificados (Row→Column+Wrap); `example/lib/presentation/widgets/storybook_preview_support.dart` novo (helper); **`lib/src/components/components.dart` modificado** (1 export — muda a API pública da biblioteca, fora do escopo `example/`).
- **T6**: `card` deduplicado para `containers/card`; `buttons/*` → `form/button`; `specialized_pages.dart` removido (rotas repontadas); utilitários internos fora do menu; taxonomia preservada (14 grupos no sidebar; 9 categorias temáticas). As 7 falhas pré-existentes do baseline foram resolvidas (suíte 61/61).
- **Entradas legadas** `app-bar`/`fixed-bottom-bar`/`step-indicator` mantidas fora do padrão de 5 abas por decisão registrada em T5 §8 (`nonStandardizedComponentIds` no teste de integridade).
- **Rule mining**: candidatos em `_run/rule-candidates.md` (RC-001 `repeated_assertion_shape`; 2× `repeated_fixture`; 1× `convention_drift`).

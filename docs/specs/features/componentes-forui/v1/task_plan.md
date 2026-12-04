# TASK PLAN – Plano de Execução das Tasks

## 1. Identificação
- **Feature/Projeto**: Expansão do Catálogo do Design System Trama UI (52 Componentes e Documentação Interativa) — `componentes-forui`
- **Responsável (Tech Lead)**: `flutter-developer` (orquestrado via SDD)
- **Data**: 2026-12-04
- **Status**: Em Execução
- **TECH_SPEC**: `docs/specs/features/componentes-forui/v1/tech_spec.md`
- **PRD**: `docs/prds/features/componentes-forui/v1/prd.md`

---

## 2. Objetivo do Task Plan

Orquestrar a entrega incremental, testada e revisada dos **52 componentes** portados de `duobaseio/forui` para `lib/src/components/<componente>/` no `trama_ui` (100% integrados ao `TrTheme`/`TrTokens`/`TrIcons` via `Tr<Comp>Style.inherit(TrTheme)`, com zero novas dependências externas), preservando a transição segura dos 12 símbolos legados (`_legacy/TrLegacy*` + `@Deprecated` in-place) e entregando o catálogo interativo `example/` reorganizado em 8 categorias temáticas + `Especializados` com 52 páginas de abas sincronizadas via `GoRouter`.

---

## 3. Macro-Fases (alto nível)

- **Fase 1 – Onda 1: Base, Foundation, Layout, Feedback & Reestruturação do Catálogo (9 componentes)**
  - Objetivo: Criar `NOTICE` (licença + commit SHA), `_internal/`, `TrLocalizations`, os 4 componentes `Foundation`, `ComponentDocTabsScaffold`, os 5 componentes de `Layout` e `Feedback` (com `TrFixedBottomBar` + `TrLegacyScaffold`) e reorganizar definitivamente o menu lateral e rotas do `example/` (corrigindo o slug `paginacao`).
  - Tasks: `T1`, `T2`, `T3`, `T4`
- **Fase 2 – Onda 2: Overlay, Tile e Data Presentation (20 componentes)**
  - Objetivo: Implementar os 8 componentes de `Overlay` (divididos em modal/feedback e ancorado), os 8 de `Data Presentation` (com `TrLegacyCard` e calendários sobre `TrLocalDate`) e os 4 de `Tile`, consolidando exports e registro das 20 páginas no `example/`.
  - Tasks: `T5`, `T6`, `T7`, `T8`, `T9`
- **Fase 3 – Onda 3: Formulários (17 componentes)**
  - Objetivo: Implementar todos os 17 componentes de `Form` (base, texto/pickers/data/hora e seletores/autocomplete), preservando integralmente as 5 factories brasileiras de `TrTextField`, `TrButton(isLoading)` e busca/grupos de `TrChosen`, e consolidando exports e páginas no `example/`.
  - Tasks: `T10`, `T11`, `T12`, `T13`
- **Fase 4 – Onda 4: Navegação, Fechamento de Transição & Validação Integral (6 componentes + certificação 52/52)**
  - Objetivo: Implementar os 6 componentes de `Navigation` e seus respectivos legados `@Deprecated`, finalizar o wire-up dos 52 componentes no catálogo e executar a suíte transversal integral (controllers, estilos, matriz 52/52 + overflow, 12 legados, WCAG 2.1 AA, conformidade legal em filesystem e E2E desktop/compacto).
  - Tasks: `T14`, `T15`

---

## 4. Lista de Tasks (visão macro)

| ID | Nome da Task | Arquivo | Fase | Dependências | Pode Rodar em Paralelo? (derivado) | Status |
|---|---|---|---|---|---|---|
| T1 | Infraestrutura Base (`NOTICE`, `_internal/`, `TrLocalizations`, `test_app.dart`) | [T1](tasks/T1.md) | 1 | — | Não | A Fazer |
| T2 | Foundation (4 componentes) + `ComponentDocTabsScaffold` + 4 páginas | [T2](tasks/T2.md) | 1 | T1 | Não | A Fazer |
| T3 | Layout & Feedback (5 componentes + `TrLegacyScaffold`) + 5 páginas | [T3](tasks/T3.md) | 1 | T1, T2 | Não | A Fazer |
| T4 | Integração e Reestruturação do Catálogo — Onda 1 | [T4](tasks/T4.md) | 1 | T1, T2, T3 | Não | A Fazer |
| T5 | Overlay Modal & Feedback (4 componentes + `@Deprecated TrTopSnackbar`) + 4 páginas | [T5](tasks/T5.md) | 2 | T4 | Sim | A Fazer |
| T6 | Data Presentation (8 componentes + `TrLegacyCard`) + 8 páginas | [T6](tasks/T6.md) | 2 | T4 | Sim | A Fazer |
| T7 | Overlay Ancorado (4 componentes: Popover, PopoverMenu, ContextMenu, Tooltip) + 4 páginas | [T7](tasks/T7.md) | 2 | T4, T6 | Não | A Fazer |
| T8 | Tile (4 componentes: Tile, TileGroup, SelectTileGroup, SelectMenuTile) + 4 páginas | [T8](tasks/T8.md) | 2 | T4, T6, T7 | Não | A Fazer |
| T9 | Integração e Validação da Onda 2 (20 componentes + rotas/menu) | [T9](tasks/T9.md) | 2 | T5, T6, T7, T8 | Não | A Fazer |
| T10 | Form Base (7 componentes: Label, Button+`TrLegacyButton`, Checkbox, Radio, Switch, Slider, OtpField) + 7 páginas | [T10](tasks/T10.md) | 3 | T9 | Não | A Fazer |
| T11 | Form Texto, Pickers e Data/Hora (6 componentes + `TrLegacyTextField`) + 6 páginas | [T11](tasks/T11.md) | 3 | T9, T10 | Não | A Fazer |
| T12 | Form Seletores e Autocomplete (4 componentes + `@Deprecated TrChosen`/`TrSelectionGroup`) + 4 páginas | [T12](tasks/T12.md) | 3 | T9, T10, T11 | Não | A Fazer |
| T13 | Integração e Validação da Onda 3 (17 formulários + recursos preservados) | [T13](tasks/T13.md) | 3 | T10, T11, T12 | Não | A Fazer |
| T14 | Navigation (6 componentes + legados `@Deprecated`) + 6 páginas | [T14](tasks/T14.md) | 4 | T13 | Não | A Fazer |
| T15 | Integração Final, Matriz dos 52 Componentes, WCAG 2.1 AA, Conformidade Legal e E2E | [T15](tasks/T15.md) | 4 | T14 | Não | A Fazer |

### 4.1 Ordem de Execução (grafo)

```text
Fase 1:  T1 -> T2 -> T3 -> T4
                            |
Fase 2:                +----+----+
                       |         |
                       v         v
                      T5        T6 -> T7 -> T8
                       |                     |
                       +----------+----------+
                                  |
                                  v
                                 T9
                                  |
Fase 3:                           v
                     T10 -> T11 -> T12 -> T13
                                           |
Fase 4:                                    v
                                     T14 -> T15
```

---

## 5. Rastreabilidade: User Stories → Tasks

| User Story (PRD) | Definição Técnica (SPEC) | Tasks Relacionadas | Status |
|---|---|---|---|
| **US-01** | Port dos 52 componentes `Tr*` em 4 ondas apoiados por `_internal/` e `TrLocalizations` | T1, T2, T3, T5, T6, T7, T8, T9, T10, T11, T12, T13, T14, T15 | A Fazer |
| **US-02** | Padrão `Tr<Comp>Style.inherit(TrTheme)` reagindo a `TrTheme.light()`/`dark()` e tokens customizados | T1, T2, T3, T4, T5, T6, T7, T8, T10, T11, T12, T14, T15 | A Fazer |
| **US-03** | Transição segura dos 12 legados (`_legacy/TrLegacy*` + `@Deprecated` in-place) e preservação de recursos extras úteis | T3, T5, T6, T10, T11, T12, T13, T14, T15 | A Fazer |
| **US-04** | Reorganização do menu lateral e rotas `GoRouter` nos 8 grupos temáticos + `Especializados` | T4, T9, T10, T12, T13, T15 | A Fazer |
| **US-05** | `ComponentDocTabsScaffold` e 52 páginas com abas adaptativas (`Visão Geral`, específicas, `Código`, `Acessibilidade`, `?tab=`) | T2, T3, T4, T5, T6, T7, T8, T9, T10, T11, T12, T13, T14, T15 | A Fazer |
| **US-06** | Playgrounds ao vivo, alternância global claro/escuro e conformidade WCAG 2.1 AA (`Semantics`, `TrFocusedOutline`, focus trap) | T2, T3, T4, T5, T6, T7, T8, T10, T11, T12, T14, T15 | A Fazer |
| **US-07** | Entrega incremental em 4 ondas acíclicas (9 → 20 → 17 → 6) com gates de validação por onda | T1, T2, T3, T4, T5, T6, T7, T8, T9, T10, T11, T12, T13, T14, T15 | A Fazer |
| **US-08** | Arquivo `NOTICE` (licença MIT + commit SHA `forui`) e autonomia sem dependência externa `forui` | T1, T15 | A Fazer |

---

## 6. Dependências Gerais

- **Dependências técnicas já presentes no repositório**: Flutter / Dart SDK `^3.11.4`, `intl: ^0.20.2`, `mask_text_input_formatter: ^2.9.0`, `go_router: ^14.8.1` (`example/`), `flutter_test` e `flutter_lints: ^6.0.0`.
- **Referência externa (somente consulta em tempo de desenvolvimento)**: repositório `https://github.com/duobaseio/forui.git` — o commit SHA exato de referência deve ser fixado em `NOTICE` na execução de `T1`.
- **Política de dependências**: zero novas dependências adicionadas ao `pubspec.yaml` ou `example/pubspec.yaml`.
- **Convenção de CTs**: IDs globais únicos `CT-001` a `CT-048` persistidos em `docs/specs/features/componentes-forui/v1/_run/test-cases.json` (28 CTs originais do `tech_spec` + 20 CTs fallback gerados por `agent-spec-qa-test-generator`), com cada CT atribuído a exatamente 1 task.

---

## 7. Critérios de Conclusão da Feature

A feature será considerada concluída quando:
- [ ] Todas as 15 tasks (`T1` a `T15`) estiverem com status `Concluído` e aprovadas nos respectivos gates (`qa` / `tech_review`)
- [ ] Todos os 48 casos de teste (`CT-001` a `CT-048`) estiverem implementados e passando (`flutter test` verde na raiz e em `example/`)
- [ ] `flutter analyze` retornar 0 erros/warnings na raiz e em `example/`
- [ ] 52/52 componentes `Tr*` disponíveis com tema claro/escuro validado e página interativa completa no catálogo `example/`
- [ ] 12/12 símbolos legados preservados com `@Deprecated` indicando o substituto e recursos extras úteis (máscaras BR, `TrFixedBottomBar`, `isLoading`, busca/grupos) sem regressão
- [ ] Auditoria em filesystem (`CT-025`) aprovar `NOTICE` + commit SHA e zero referências a `forui` em `pubspec.yaml`/`lib/`
- [ ] Todas as 8 User Stories (`US-01` a `US-08`) e 10 Critérios de Aceite (`CA-01` a `CA-10`) cobertos e verificados

---

## 8. Riscos & Mitigações

- **Volume elevado nas 4 ondas (52 componentes + 52 páginas documentais)** → Mitigado por fatiamento em 15 tasks coesas com consolidação obrigatória ao fim de cada onda (`T4`, `T9`, `T13`, `T15`) e molde reutilizável (`Tr<Comp>Style.inherit`, `ComponentDocTabsScaffold`).
- **Dependências cruzadas entre símbolos na mesma fase (ex.: `TrPopoverMenu` → `TrItemGroup`, `TrSelectMenuTile` → `TrPopoverMenu`, `TrTextField` → `TrLabel`)** → Mitigado por validação explícita de `Símbolos públicos criados`/`consumidos` em cada `TN.md` e derivação conservadora do flag de paralelismo (apenas `T5` ∥ `T6` paralelas).
- **Quebra de consumidores internos do `example/` durante substituição dos 6 símbolos com colisão** → Mitigado pela migração controlada para `_legacy/tr_legacy_*.dart` + atualização coordenada nas tasks de integração de cada onda (`T4`, `T9`, `T13`, `T15`).
- **Port de calendários/pickers sem o pacote `sugar`** → Mitigado pela criação e validação unitária antecipada de `_internal/` (`TrLocalDate`, `TrLocalTime`, `TrDateRange`) logo em `T1` (`CT-001`, `CT-002`).

---

## 9. Checklist Final

- [x] Task Plan completo (índice enxuto sem corpo detalhado de tasks)
- [x] Todas as 15 tasks individuais salvas em `tasks/T1.md` a `tasks/T15.md`
- [x] Dependências e símbolos criados/consumidos validados (zero referências a símbolos futuros — Regra 10a)
- [x] Flag `Pode Rodar em Paralelo?` derivado do DAG + disjunção de símbolos/arquivos (Regra 10d)
- [x] Rastreabilidade `User Stories → Tasks` preenchida (`US-01` a `US-08` 100% cobertas)
- [x] Seção 6 (Testes) preenchida em 15/15 tasks com tabelas 6.0–6.5 e cards lossless 6.6 (48 CTs únicos, zero duplicatas)
- [x] `_run/test-cases.json` atualizado com `task_id` em todos os 48 casos
- [x] Comentários internos de template removidos de todos os arquivos gerados
- [x] Pronto para execução

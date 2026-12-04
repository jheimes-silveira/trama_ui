# QA Context — componentes-forui/v1

> Contexto condensado extraído de `tech_spec.md` e `_run/test-cases.json` para delegação QA por task.

## Stack & Convenções
- **Stack**: Flutter / Dart (`sdk: ^3.11.4`), `trama_ui` (lib) + `example/` (`go_router: ^14.8.1`, `intl: ^0.20.2`)
- **Framework de testes**: `flutter_test` (SDK nativo) — `flutter test` na raiz e em `example/`
- **Helper padrão**: `test/helpers/test_app.dart` (MaterialApp com `TrTheme.light()`/`dark()` + `TrLocalizations.delegate`)
- **Zero novas dependências externas** em `pubspec.yaml` / `example/pubspec.yaml`

## Critérios de Aceite (PRD)
- **CA-01**: 52 componentes `Tr*` presentes e operacionais nas 8 categorias.
- **CA-02**: Alternância `TrTheme.light()`/`dark()` e tokens customizados atualizam os 52 componentes via `Tr<Comp>Style.inherit(TrTheme)`.
- **CA-03**: 12 legados substituídos continuam funcionais com `@Deprecated` indicando o substituto.
- **CA-04**: Recursos extras preservados (`TrTextField.cpf/phone/email/cpfOrCnpj/password`, `TrFixedBottomBar`, `TrButton.isLoading`, busca/grupos em `TrSelect`/`TrMultiSelect`).
- **CA-05**: Menu lateral `example/` com 8 categorias + `Introdução`, `Fundamentos`, `Iconografia`, `Especializados`, `Exemplos`.
- **CA-06**: Exclusivos no grupo natural (`Skeleton`/`EmptyState` em `Feedback`, `CarouselSlider` em `Data Presentation`) ou `Especializados`.
- **CA-07**: 52 páginas no `example/` com abas obrigatórias (`Visão Geral`, `Código`, `Acessibilidade`) + `?tab=<id>`.
- **CA-08**: Interações ao vivo, estados, tema claro/escuro e WCAG 2.1 AA (`Semantics`, `TrFocusedOutline`, tap target, contrast, focus trap).
- **CA-09**: 4 ondas incrementais completas (9, 20, 17, 6) com tema e páginas documentais antes de dependentes.
- **CA-10**: `NOTICE` com licença + commit SHA do `forui` e zero dependência/import `forui`.

## Mapa CA → CTs Já Existentes (CT-001 a CT-028 em `_run/test-cases.json`)
- **T1**: CT-001, CT-002 (unit `_internal/` + `TrLocalizations`), CT-026 (integ filesystem auditor negativo)
- **T4**: CT-006 (unit fallback `TrTheme.of(context)`)
- **T9**: CT-009, CT-010 (widget ciclo de vida Foundation/Overlays + bloqueios/dispose)
- **T13**: CT-011, CT-012 (widget Form validação/rejeição), CT-017, CT-018 (widget recursos extras preservados)
- **T14**: CT-013, CT-014 (widget 6 componentes Navigation + limites)
- **T15**: CT-003, CT-004 (controllers), CT-005 (styles inherit), CT-007, CT-008 (matriz 52 + overflow), CT-015, CT-016 (12 legados + `@Deprecated` audit), CT-019, CT-020 (menu/rotas 52), CT-021, CT-022 (52 páginas `?tab=`), CT-023, CT-024 (WCAG AA), CT-025 (compliance filesystem 52), CT-027, CT-028 (E2E desktop/compacto)

## Regras para CTs Fallback
- Não duplicar cenários já cobertos em CT-001..CT-028.
- Retornar exatamente 2 CTs por task (1 positivo + 1 companheiro negativo) focados nos componentes/páginas entregues por aquela task específica, garantindo execução isolada sem referenciar símbolos de tasks futuras (Regra 10a).
- Aplicar os 7 gates de `agent-spec-testing-best-practices` e asserções concretas.

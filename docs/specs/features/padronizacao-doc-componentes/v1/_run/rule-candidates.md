# Candidatos a Regra â€” padronizacao-doc-componentes (v1)

> Append-only. Consolidado por `agent-spec-mine-rule-candidates`.
> Atualizado em 2026-12-08.

## [repeated_assertion_shape] Matcher reutilizÃ¡vel para ausÃªncia de exceÃ§Ã£o Flutter
- **regra_sugerida**: extrair um matcher/helper Ãºnico para `expect(tester.takeException(), isNull)` nos testes de pÃ¡ginas documentais
- **explicacao**: o mesmo assert `expect(tester.takeException(), isNull)` Ã© repetido com o mesmo formato em 3 pontos do teste da Onda 1; um helper dedicado reduziria a cÃ³pia e padronizaria a checagem defensiva de exceÃ§Ãµes.
- **source**: agent-spec-qa-validator
- **context**: T1 / teste de pÃ¡ginas documentais da Onda 1
- **evidence**: assert `expect(tester.takeException(), isNull)` em 3 locais
- **occurrences**:
  - example/test/waves/wave1_doc_pages_test.dart:106
  - example/test/waves/wave1_doc_pages_test.dart:143
  - example/test/waves/wave1_doc_pages_test.dart:182

## [repeated_fixture] Harness de teste do GoRouter do catálogo
- **regra_sugerida**: centralizar o harness createAppRouter + MaterialApp.router num helper de teste compartilhado do example/
- **explicacao**: o mesmo setup de app é reescrito em mais de um arquivo de teste do catálogo; um helper único evita drift de setup.
- **source**: agent-spec-qa-validator
- **context**: T6 / auditoria de menu e rotas
- **evidence**: setup createAppRouter + MaterialApp.router repetido em 2 arquivos
- **occurrences**:
  - example/test/catalog_integrity_test.dart:94
  - example/test/catalog_menu_and_routes_test.dart:201

## [repeated_fixture] Viewport desktop 1440x900 em testes de widget
- **regra_sugerida**: helper compartilhado de viewport desktop (1440x900) na suíte do example/
- **explicacao**: o setup de viewport desktop é recriado manualmente em múltiplos testes de integração; um helper evita drift e cópia.
- **source**: agent-spec-qa-validator
- **context**: T6 / auditoria de menu e rotas
- **evidence**: tester.view.physicalSize = Size(1440,900) + teardown repetido
- **occurrences**:
  - example/test/catalog_integrity_test.dart:86
  - example/test/routing/onda1_catalog_integration_test.dart:49
  - example/test/routing/onda1_catalog_integration_test.dart:269

## [convention_drift] Injeção uniforme no builder de menu
- **regra_sugerida**: todo item de getMenuSections expõe parâmetro Widget Function()? xxxPage e usa xxxPage ?? () => const XxxPage()`n- **explicacao**: itens novos foram hardcodados (() => const XxxPage()), divergindo do padrão injetável usado em ~76 itens e perdendo testabilidade; uma regra uniformizaria.
- **source**: staff-review
- **context**: T6 / menu_model.dart — builder de menu
- **evidence**: 7 itens new de specialized com pageBuilder hardcoded vs 76 injetáveis
- **problem_relacionado**: P1
- **occurrences**:
  - example/lib/data/models/menu_model.dart:896
  - example/lib/data/models/menu_model.dart:903
  - example/lib/data/models/menu_model.dart:917
  - example/lib/data/models/menu_model.dart:924
  - example/lib/data/models/menu_model.dart:931
  - example/lib/data/models/menu_model.dart:938

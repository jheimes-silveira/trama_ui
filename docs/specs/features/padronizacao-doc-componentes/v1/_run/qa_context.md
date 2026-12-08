> Gerado em 2026-12-08 a partir de `intent.md` + `scope.md`. Se o `scope.md` for editado
> após esta data (ex.: via /agent-spec-challenge-spec), este arquivo está STALE — regenere-o
> ou consulte INTENT/SCOPE diretamente.

# QA Context — padronizacao-doc-componentes (v1)

## Stack & Comandos
- Stack: Flutter / Dart (`sdk: ^3.11.4`), app de documentação em `example/` (`trama_ui_example`).
- Framework de teste: `flutter_test` (`flutter test` em `example/`).
- Análise estática: `flutter analyze` em `example/` (deve retornar 0 issues).
- Dependências relevantes em `example/pubspec.yaml`: `trama_ui`, `go_router: ^14.8.1`, `storybook_ds: ^1.4.1`.

## Critérios de Aceite (INTENT + SCOPE)
1. 100% dos componentes de UI públicos ativos voltados ao consumidor final possuem 5 abas padrão (`overview`, `variants`, `code`, `accessibility`, `storybook`) via `ComponentDocTabsScaffold`.
2. `_internal`, `_legacy` e utilitários internos (`focused_outline`, `portal`, `tappable`) não são promovidos a página própria no menu.
3. Cada `overview` possui Playground Interativo, `DoAndDontList` com exemplos expansíveis e 3+ cenários reais.
4. Cada `storybook` segue `create-new-storybook-ds` (3 contextos reais + Isolado, 4–6 cenários prontos, 1 instância do componente alvo, `Scaffold` interno, `TrStorybookThemeMixin`).
5. 100% dos componentes públicos ativos estão mapeados no menu inicial (`app_router.dart`, `shell_page.dart`, `menu_model.dart`) sem links quebrados, duplicatas ou órfãos, mantendo categorias atuais.
6. `flutter analyze` em `example/` = 0 issues e `flutter test` em `example/` = 100% verde, incluindo `example/test/catalog_integrity_test.dart`.

## Decomposição das Tasks (T1–T7)
- **T1**: Inventário + Onda 1 (`containers`, `layout`, `feedback`: validar 9 componentes 5/5 + padronizar `empty_state`, `skeleton`).
- **T2**: Onda 2 (`data_presentation`: 7 componentes + resolver duplicata `data_presentation/card` vs `containers/card`).
- **T3**: Onda 3 (`overlay` + `tile`: 12 componentes).
- **T4**: Onda 4 (`form` + `inputs`: 17 `form` + `inputs` + consolidar `buttons/` com `form/button`).
- **T5**: Onda 5 (`navigation`, `lists`, `foundation/collapsible`, `specialized`).
- **T6**: Auditoria e atualização do menu inicial e rotas (`app_router.dart`, `shell_page.dart`, `menu_model.dart`).
- **T7**: Teste automatizado de integridade do catálogo (`example/test/catalog_integrity_test.dart`).

> Gerado em 2026-12-08 a partir de `intent.md` + `scope.md`. Se o `scope.md` for editado
> após esta data (ex.: via /agent-spec-challenge-spec), este arquivo está STALE — regenere-o
> ou consulte INTENT/SCOPE diretamente.

# QA Context — `seletor-multi-temas` (v1)

## Stack & Testes
- **Stack**: Flutter / Dart (`sdk: ^3.11.4`), variante `mobile` (multiplataforma Android, iOS, Web, Desktop).
- **Runner**: `flutter test` (raiz para `lib/` + `test/`; `cd example && flutter test` para `example/test/`).
- **Lint**: `flutter analyze`.
- **Testes existentes de referência**: `test/theme/component_styles_inherit_test.dart`, `test/components/catalog_52_theme_matrix_test.dart`, `example/test/widget_test.dart`, `example/test/widgets/component_doc_tabs_scaffold_test.dart`.

## Critérios de Aceite (INTENT + SCOPE)
1. `TrTheme.light(...)` e `TrTheme.dark(...)` mantêm 100% de retrocompatibilidade sem argumentos e aceitam parâmetros opcionais (`colors`, `typography`, `spacing`, `borderRadius`, `shadows`, `borderWidth`, `fontFamily`, `extensions`).
2. `TrTheme.borderWidth` (default `1.0`) é preservado em `copyWith` e interpolado em `lerp`.
3. Componentes públicos ativos em `lib/src/components/` (fora `_legacy/` e `_internal/`) respeitam `theme.borderWidth`, `theme.borderRadius` e `theme.colors` (sem `BorderRadius.circular/all` ou cores literais hardcoded de UI).
4. `example/` define 4 temas contrastantes (`tramaDefault`, `corporate`, `organic`, `editorial`) em claro e escuro (8 variações), alterando cores, raios, densidade/espaçamento, tipografia, sombras e `borderWidth`.
5. Todas as 8 combinações passam em contraste WCAG 2.1 AA (`>= 4.5:1` texto normal; `>= 3.0:1` UI).
6. `TrStorybookThemeConfig` deriva `toolbarLightColors`, `toolbarDarkColors`, `panelBorderWidth`, `chipBorderWidth`, raios e tipografia do `TrTheme` ativo.
7. `CatalogThemeController` + `CatalogThemeStorage` (`shared_preferences`) persistem e restauram `CatalogThemeId` e `ThemeMode`, com fallback seguro para `CatalogThemeId.tramaDefault` + `ThemeMode.light` quando storage vazio ou corrompido/inválido.
8. `ThemeSelectorButton` no AppBar do `DocumentationShellPage` (ao lado do toggle claro/escuro) abre popover (`TrPopover` / `TrPopoverMenu`) com os 4 temas (preview visual + nome + descrição + estado selecionado), troca tema preservando `ThemeMode`, funciona sem overflow (360px–1440px) e expõe semântica acessível (`Semantics`, `tooltip`, `Escape`).

## Componentes & Paths Relevantes
- `lib/src/theme/tr_theme.dart` (`TrTheme`, `TrTheme.light`, `TrTheme.dark`, `TrTheme.of`)
- `lib/src/components/**/*_style.dart` e componentes ativos com `BorderRadius`/cores literais
- `example/lib/theme/catalog_theme_preset.dart` (`CatalogThemeId`, `CatalogThemePreset`, `catalogThemePresets`)
- `example/lib/theme/storybook_theme_config.dart` (`TrStorybookThemeConfig`)
- `example/lib/theme/catalog_theme_storage.dart` (`CatalogThemeStorage`, `SharedPreferencesCatalogThemeStorage`, `InMemoryCatalogThemeStorage`)
- `example/lib/theme/catalog_theme_controller.dart` (`CatalogThemeController`)
- `example/lib/presentation/widgets/theme_selector_button.dart` (`ThemeSelectorButton`)
- `example/lib/shell_page.dart`, `example/lib/app_router.dart`, `example/lib/main.dart`

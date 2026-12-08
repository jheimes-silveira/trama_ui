# TASK PLAN – Seletor de Múltiplos Temas e Demonstração de Tematização

## 1. Identificação
- **Feature**: `seletor-multi-temas`
- **Intent**: `docs/specs/features/seletor-multi-temas/v1/intent.md`
- **Scope**: `docs/specs/features/seletor-multi-temas/v1/scope.md`
- **Responsável**: flutter-developer
- **Data**: 2026-12-08
- **Status**: Rascunho

---

## 2. Objetivo Técnico
Evoluir `TrTheme` na biblioteca `trama_ui` para suportar customização completa de tokens (incluindo `borderWidth` e `fontFamily`) com aderência de todos os componentes públicos ativos, e entregar no app `example/` 4 temas contrastantes em modo claro e escuro (8 variações validadas em contraste WCAG 2.1 AA), sincronizados com o Storybook, persistidos via `shared_preferences` e selecionáveis por um botão dedicado com menu popover no AppBar do menu principal.

---

## 3. Macro-Fases (alto nível)
- **Fase 1 – Fundação de Tematização na Biblioteca**
  - Objetivo: Evoluir `TrTheme` com `borderWidth` e parâmetros opcionais de customização sem quebrar retrocompatibilidade.
  - Tasks: T1
- **Fase 2 – Componentes da Lib e Arquitetura de Temas no Catálogo**
  - Objetivo: Propagar `borderWidth` e eliminar raios/cores hardcoded nos componentes ativos da lib (T2) em paralelo com a criação dos 4 temas contrastantes da vitrine e sincronização do `TrStorybookThemeConfig` (T3).
  - Tasks: T2, T3
- **Fase 3 – Persistência, Seletor no AppBar e Integração Global**
  - Objetivo: Implementar `CatalogThemeStorage`/`CatalogThemeController` com `shared_preferences` (T4) e integrar o `ThemeSelectorButton` no AppBar do `DocumentationShellPage`, `app_router.dart` e `main.dart` (T5).
  - Tasks: T4, T5

---

## 4. Lista de Tasks (visão macro)

| ID | Nome da Task | Arquivo | Fase | Dependências | Pode Rodar em Paralelo? (derivado) | Status |
|----|-------------|---------|------|-------------|------------------------------------|--------|
| T1 | Evoluir `TrTheme` para customização completa e `borderWidth` | [T1](tasks/T1.md) | Fase 1 | — | Não | Concluído |
| T2 | Propagar `borderWidth` e eliminar raios/cores hardcoded nos componentes ativos | [T2](tasks/T2.md) | Fase 2 | T1 | Sim | Concluído |
| T3 | Criar os 4 temas contrastantes da vitrine e sincronizar `TrStorybookThemeConfig` | [T3](tasks/T3.md) | Fase 2 | T1 | Sim | Concluído |
| T4 | Implementar `CatalogThemeStorage` e `CatalogThemeController` com persistência | [T4](tasks/T4.md) | Fase 3 | T3 | Não | Concluído |
| T5 | Criar `ThemeSelectorButton` e integrar seletor multi-temas no AppBar e `main.dart` | [T5](tasks/T5.md) | Fase 3 | T2, T3, T4 | Não | Em Progresso |

---

## 5. Ordem de Execução

```
T1 -> T2 (paralelo com T3) -----------------------------\
   -> T3 (paralelo com T2) -> T4 ------------------------> T5
```

### Grafo de Dependências
| Task | Depende de | Status |
|------|------------|--------|
| T1 | — | Concluído |
| T2 | T1 | Concluído |
| T3 | T1 | Concluído |
| T4 | T3 | Concluído |
| T5 | T2, T3, T4 | Em Progresso |

---

## 6. Arquivos / Áreas Impactadas (visão consolidada)

| Área | Arquivos | Ação |
|------|----------|------|
| `lib/src/theme/` | `tr_theme.dart` | modificar |
| `lib/src/components/` | `**/*_style.dart` (bordas), `tr_search_field.dart`, `tr_carousel_slider.dart`, `tr_chosen.dart`, `side_menu/tr_side_menu.dart`, `sheet/tr_sheet.dart`, `persistent_sheet/tr_persistent_sheet.dart`, `layout/tr_overlay_notification_manager.dart` e componentes ativos com cores literais | modificar |
| `test/theme/` | `tr_theme_customization_test.dart` | criar |
| `test/theme/` e `test/components/` | `component_styles_inherit_test.dart`, `catalog_52_theme_matrix_test.dart` | modificar |
| `example/` | `pubspec.yaml` | modificar |
| `example/lib/theme/` | `catalog_theme_preset.dart`, `catalog_theme_storage.dart`, `catalog_theme_controller.dart` | criar |
| `example/lib/theme/` | `storybook_theme_config.dart` | modificar |
| `example/lib/presentation/widgets/` | `theme_selector_button.dart` | criar |
| `example/lib/` | `shell_page.dart`, `app_router.dart`, `main.dart` | modificar |
| `example/test/theme/` e `example/test/widgets/` | `catalog_theme_presets_contrast_test.dart`, `catalog_theme_controller_test.dart`, `theme_selector_button_test.dart` | criar |
| `example/test/` | `widget_test.dart` | modificar |

> **Legenda de Ações:** `criar` | `modificar` | `remover`

---

## 7. Critérios de Conclusão Geral
- [ ] Todas as 5 tasks (`T1`–`T5`) concluídas e aprovadas pelos gates declarados
- [ ] Objetivo técnico atingido conforme `intent.md` e `scope.md`
- [ ] `flutter analyze` limpo na raiz e em `example/`
- [ ] `flutter test` passando 100% na raiz (`lib/` + `test/`) e em `example/`
- [ ] Todas as 8 variações (4 temas × claro/escuro) validadas em contraste WCAG 2.1 AA
- [ ] Seletor de temas funcional no AppBar com persistência comprovada entre reinicializações

---

## 8. Notas para a LLM Executora
- **Retrocompatibilidade**: não quebrar nenhuma assinatura pública existente em `TrTheme`, `DocumentationShellPage` ou `createAppRouter`.
- **Escopo de biblioteca vs. vitrine**: `shared_preferences` entra APENAS em `example/pubspec.yaml` e os 4 presets permanecem exclusivos de `example/lib/theme/` (nunca exportar em `lib/trama_ui.dart`).
- **Offline tests**: configurar `GoogleFonts.config.allowRuntimeFetching = false` e `SharedPreferences.setMockInitialValues(...)` nos testes do `example/` para execução 100% determinística offline.
- **Paralelismo**: `T2` e `T3` são totalmente disjuntas em paths e símbolos e podem ser executadas em paralelo após `T1`.

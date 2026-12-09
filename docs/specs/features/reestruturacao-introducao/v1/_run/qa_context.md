> Gerado em 2026-12-09 a partir de `intent.md` + `scope.md`. Se o `scope.md` for editado
> após esta data (ex.: via /agent-spec-challenge-spec), este arquivo está STALE — regenere-o
> ou consulte INTENT/SCOPE diretamente.

# QA Context — reestruturacao-introducao/v1 (condensado p/ subagente de testes)

## Critérios de aceite da INTENT (condensado)
- 4 páginas da Introdução (Bem-vindo, Como usar, Tokens de Design, Princípios) viram experiência coesa, educativa, interativa e navegável no app de demonstração `example/`; biblioteca `lib/` intocada.
- Cada página com papel único, sem duplicar o detalhamento de *Fundamentos*.
- Como usar alinhado à API real (instalação, tema+localização, 1ª tela, personalização de marca), cópia funcional, prévia interativa; **sem** seção "Estrutura de Pastas".
- Tokens: comparativo manipulável "valor fixo (hardcoded) vs token semântico" reagindo ao tema; Princípios: 4 pilares atuais provados em cenários reais (Faça vs Evite).
- Navegação contextual 3 níveis: cards clicáveis, chips nos exemplos, rodapé "Próximo passo".
- Demos de tema trocam o tema **global** do catálogo. Contraste AA e responsividade (desktop/mobile) nos 4 temas × claro/escuro.

## Decisões do SCOPE (herdadas pelas tasks)
- Arquivos novos em `example/lib/presentation/pages/introduction/`: `home_page.dart` (`HomePage`), `getting_started_page.dart` (`GettingStartedPage`), `tokens_page.dart` (`TokensPage`), `principles_page.dart` (`PrinciplesPage`), `introduction_widgets.dart` (widgets compartilhados). Nomes de classe mantidos.
- `HomePage`/`TokensPage` ganham params **opcionais** de tema (`CatalogThemeId? selectedTheme`, `ValueChanged<CatalogThemeId>? onThemeSelected`, `VoidCallback? onThemeModeChanged`) — retrocompatível com `const HomePage()` (menu_model, errorPageBuilder, testes `find.byType`).
- Navegação: constantes `AppRoutes` + `context.go('/$path')` (padrão do shell). Rotas Fundamentos: `cores`, `tipografia`, `espacamento`, `bordas`, `sombras`. Chips de componentes: `components/form/text-field`, `components/form/button`, `components/data-presentation/badge`, `components/overlay/toast`.
- Cópia real: `Clipboard.setData(ClipboardData(text: code))` + feedback visual (padrão dos `*_code.dart` existentes). APIs reais: `TrTheme.light()/dark()`, `TrTheme.of(context)`, `TrTokens`, `TrLocalizations` (`pt_BR`/`en`), `TrTextField.cpf(...)`, `TrButton(label, variant: TrButtonVariant.primary, onPressed)`, `showTrToast(context:, title:, description:, variant:)`, `TrBadge(child:)`. Versão da lib: `0.1.1`.
- Tema global: `CatalogThemeController.selectTheme/toggleThemeMode` já existentes (`example/lib/theme/`); troca persiste (SharedPreferences). Shell expõe seletor no topo (breakpoint 900px: sidebar ≥900, drawer <900).
- Reutilizar SEM alterar: `DocumentationPage`/`ComponentSection`/`UsageRule` (`documentation_widgets.dart`), `DoAndDontList` (`do_and_dont_widgets.dart`, suporta `example` interativo).
- `placeholder_pages.dart` (atual, 1165 linhas, cópia fake) será **removido** na integração; 4 testes legados importam dele e usam `find.byType(HomePage)` + texto "Bem-vindo ao Trama UI" — novo `HomePage` mantém esse H1.

## Componentes (nome + responsabilidade)
- `HomePage` (`/inicio`): hero+CTAs, cenário vivo CPF+botão+toast, cards de cenários, chips "Construído com", próximo passo → `/como-usar`.
- `GettingStartedPage` (`/como-usar`): guia com snippets reais copiáveis + prévias interativas (1ª tela; marca via tema).
- `TokensPage` (`/tokens`): conceito + comparativo hardcoded vs token + 5 atalhos Fundamentos + próximo passo → `/principios`.
- `PrinciplesPage` (`/principios`): 4 pilares com `DoAndDontList` Faça/Evite interativa.
- Widgets T1 (`introduction_widgets.dart`): bloco de código copiável, card navegável, chips "Construído com", card "Próximo passo".

## Paths relevantes
- Criar: os 5 arquivos em `presentation/pages/introduction/` (acima).
- Modificar (integração): `example/lib/app_router.dart` (imports + pageBuilders c/ callbacks), `example/lib/data/models/menu_model.dart` (imports + pageBuilders), 4 testes legados (só import): `example/test/documentation_sidebar_test.dart`, `catalog_e2e_flow_test.dart`, `catalog_menu_and_routes_test.dart`, `routing/onda1_catalog_integration_test.dart`.
- Remover: `example/lib/pages/placeholder_pages.dart`.
- Referência: `README.md` (quick-start canônico), `example/lib/theme/catalog_theme_*.dart`, `shell_page.dart`, `main.dart`.

## Stack de testes (detectada no código)
- Framework: `flutter_test` (widget tests); comando: `flutter test` (rodar dentro de `example/`).
- Suítes existentes em `example/test/` (convenção: `<alvo>_test.dart`); harness típico: `MaterialApp` com tema `TrTheme` + `pumpWidget`/`pumpAndSettle`; navegação testada com `GoRouter` (ver `documentation_sidebar_test.dart`, `catalog_e2e_flow_test.dart`, `routing/onda1_catalog_integration_test.dart`).
- Sem regra `testing-stack.md` no projeto → derivar de `pubspec.yaml` + suítes existentes.

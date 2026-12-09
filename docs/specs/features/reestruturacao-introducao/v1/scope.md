# SCOPE – Reestruturação da Categoria Introdução

> **Variante**: web (build Flutter único — a mesma entrega cobre mobile/desktop via layouts responsivos; breakpoint do shell < 900px)
> **Feature**: `reestruturacao-introducao` · **Versão**: `v1`
> **Base**: `intent.md` aprovada (frente web+mobile confirmada pelo usuário)

## 1. O que está incluído
- [x] Reestruturação das 4 páginas da Introdução em arquivos dedicados sob `example/lib/presentation/pages/introduction/` (1 arquivo por página + widgets compartilhados), substituindo o monolito `placeholder_pages.dart`.
- [x] **Bem-vindo** (`/inicio`): proposta de valor objetiva com CTAs imediatos ("Começar agora" → `/como-usar`; exploração do DS → `/tokens` e `/principios`), mini-cenário real e interativo (formulário com `TrTextField.cpf` + `TrButton` + `showTrToast` disparando feedback real), cards de cenários navegáveis (multi-marca, times em crescimento, formulários brasileiros, acessibilidade) e chips "Construído com" clicáveis apontando para a documentação dos componentes usados.
- [x] **Como usar** (`/como-usar`): guia reescrito a partir da API real da biblioteca (instalação `trama_ui: ^0.1.1`, `MaterialApp` com `TrTheme.light()`/`TrTheme.dark()` + `TrLocalizations`, primeira tela funcional, personalização de marca via `TrTheme.light(colors:…)`), com cópia real via `Clipboard.setData` + feedback visual e prévia interativa ao vivo nos passos centrais (formulário CPF mascarado + toast real; atalho para testar os 4 temas do catálogo). Seção "Estrutura de Pastas Recomendada" **removida**.
- [x] **Tokens de Design** (`/tokens`): explicação conceitual + comparativo manipulável ao vivo "Valor fixo (hardcoded) vs. Token semântico" (blocos lado a lado reagindo à troca de tema/modo), atalhos de tema que trocam o **tema global** do app, e 5 cards navegáveis para as páginas de *Fundamentos* (`/cores`, `/tipografia`, `/espacamento`, `/bordas`, `/sombras`).
- [x] **Princípios** (`/principios`): os 4 pilares atuais mantidos (Acessibilidade, Consistência, Performance, Composição), cada um demonstrado com `DoAndDontList` (Faça vs. Evite) com exemplos práticos interativos usando componentes reais.
- [x] Navegação contextual em 3 níveis: cards clicáveis (`context.go`), chips/etiquetas nos exemplos reais e rodapé sequencial "Próximo passo" entre as 4 páginas (`/inicio` → `/como-usar` → `/tokens` → `/principios`).
- [x] Demos de tema nas páginas afetando o tema **global** do catálogo, reutilizando `CatalogThemeController` existente (sem novo store).

---

## 2. O que está fora do escopo
- [ ] Editor livre de temas ("Theme Studio") com color pickers/sliders/exportação.
- [ ] Tour guiado com barra de progresso persistida no shell.
- [ ] Assistente gerador dinâmico de boilerplate/código.
- [ ] Seletor de perfil ("Dev/Designer/Tech Lead") que reescreve conteúdo.
- [ ] Alterações na biblioteca `lib/` (API pública, `pubspec.yaml` raiz) — somente leitura.
- [ ] Alterações nas páginas de *Fundamentos* ou de componentes do catálogo (são apenas destinos de navegação).
- [ ] Duplicação das tabelas/paletas completas de *Fundamentos* dentro de *Tokens de Design*.
- [ ] Unificação das 4 páginas em tela única com abas (taxonomia do menu preservada).

---

## 3. Definições Técnicas

### 3.1 Visão em Árvore

```
example/lib/
├── app_router.dart                                  [M]
├── data/models/
│   └── menu_model.dart                              [M]
├── pages/
│   └── placeholder_pages.dart                       (removido)
└── presentation/pages/introduction/
    ├── home_page.dart                               [N]
    ├── getting_started_page.dart                    [N]
    ├── tokens_page.dart                             [N]
    ├── principles_page.dart                         [N]
    └── introduction_widgets.dart                    [N]
```

Legenda: `[N]` Novo &nbsp; `[M]` Modificado &nbsp; `[R]` Referência

### 3.2 Arquivos Envolvidos

| Arquivo | Ação | Descrição |
|---------|------|-----------|
| `example/lib/presentation/pages/introduction/home_page.dart` | criar | Página *Bem-vindo* (`HomePage`): hero com proposta de valor, 2 CTAs, mini-cenário vivo (CPF mascarado + botão + toast real), cards de cenários navegáveis, chips "Construído com", rodapé "Próximo passo". |
| `example/lib/presentation/pages/introduction/getting_started_page.dart` | criar | Página *Como usar* (`GettingStartedPage`): seções Instalação, Configuração (tema + `pt_BR`/`en`), Primeira tela (prévia interativa real), Personalize sua marca; snippets copiáveis reais; sem seção de estrutura de pastas. |
| `example/lib/presentation/pages/introduction/tokens_page.dart` | criar | Página *Tokens de Design* (`TokensPage`): conceito, comparativo hardcoded vs. token semântico reativo ao tema global, 5 atalhos navegáveis para *Fundamentos*. |
| `example/lib/presentation/pages/introduction/principles_page.dart` | criar | Página *Princípios* (`PrinciplesPage`): 4 pilares atuais com `DoAndDontList` interativa (exemplos Faça/Evite com componentes reais). |
| `example/lib/presentation/pages/introduction/introduction_widgets.dart` | criar | Widgets compartilhados das 4 páginas: bloco de código copiável com `Clipboard.setData` real + feedback, card de navegação clicável, chips "Construído com" navegáveis, card "Próximo passo". |
| `example/lib/app_router.dart` | modificar | Trocar import de `pages/placeholder_pages.dart` para os 4 novos arquivos; `pageBuilder`s de `/inicio` e `/tokens` repassam `selectedTheme`/`onThemeSelected`/`onThemeModeChanged` (callbacks já recebidos por `createAppRouter`) às páginas. |
| `example/lib/data/models/menu_model.dart` | modificar | Trocar import e os 4 `pageBuilder`s da seção *Introdução* para as novas classes/arquivos. |
| `example/lib/pages/placeholder_pages.dart` | remover | Arquivo atual (1165 linhas) removido após a migração; confirmar zero imports restantes. |
| `example/lib/presentation/widgets/documentation_widgets.dart` | referência | Reutiliza `DocumentationPage`/`ComponentSection`/`UsageRule` — sem alteração. |
| `example/lib/presentation/widgets/do_and_dont_widgets.dart` | referência | Reutiliza `DoAndDontList`/`DoAndDontItem` (suporte a `example` interativo + `code`) — sem alteração. |
| `example/lib/theme/catalog_theme_controller.dart` + `catalog_theme_preset.dart` | referência | Fonte de verdade do tema global (`selectTheme`, `toggleThemeMode`, `catalogThemePresets`) — sem alteração. |
| `example/lib/main.dart`, `shell_page.dart` | referência | Wiring atual (`MaterialApp.router`, `TrLocalizations`, shell com seletor no topo) — sem alteração. |
| `README.md` (raiz) | referência | Fonte canônica dos snippets do *Como usar* (quick-start e personalização) — sem alteração. |

> **Legenda de Ações:** `criar` | `modificar` | `remover`

### 3.3 Páginas / Componentes

- **Design de referência**: — (feature não passou pelo fluxo de design; `design.md` ausente)

| Página / Componente | Rota | Tipo (page/container/presentational) | Descrição |
|---------------------|------|--------------------------------------|-----------|
| `HomePage` | `/inicio` | page | Vitrine e proposta de valor: CTAs duplos, mini-cenário real reativo ao tema global (CPF + botão + toast), cards de cenários navegáveis, chips "Construído com", "Próximo passo" → `/como-usar`. Construtor recebe callbacks opcionais de tema para as demos. |
| `GettingStartedPage` | `/como-usar` | page | Onboarding confiável: instalação `^0.1.1`, setup `MaterialApp` real, prévia interativa da primeira tela, personalização de marca; cópia real com feedback. |
| `TokensPage` | `/tokens` | page | Pedagogia de tokens: comparativo hardcoded vs. token semântico manipulável, 5 atalhos para *Fundamentos*, "Próximo passo" → `/principios`. Callbacks opcionais de tema (demo troca o tema global). |
| `PrinciplesPage` | `/principios` | page | 4 pilares (Acessibilidade, Consistência, Performance, Composição) provados com `DoAndDontList` interativa e cenários reais. |
| `CopyableCodeBlock` (+ `CopyButton`) | — | presentational | Bloco de código com cópia real via `Clipboard.setData` + feedback visual (ícone/tooltip), seguindo o padrão dos `*_code.dart` do catálogo. |
| `NavCard` / `BuiltWithChips` / `NextStepCard` | — (destinos via `AppRoutes`) | presentational | Atalhos de navegação contextual: card clicável (`context.go('/${AppRoutes.…}')`), chips de componentes usados nos exemplos e rodapé sequencial entre as páginas da Introdução. |

**Convenção de navegação**: toda navegação usa as constantes de `AppRoutes` + `context.go('/$path')` (padrão já usado pelo shell); nenhum path string-hardcoded novo.

**Convenção de tema (global)**: `HomePage` e `TokensPage` ganham parâmetros **opcionais** (`CatalogThemeId? selectedTheme`, `ValueChanged<CatalogThemeId>? onThemeSelected`, `VoidCallback? onThemeModeChanged`) repassados pelo `app_router.dart`. Parâmetros são opcionais para manter retrocompatibilidade com `menu_model.dart` (`const HomePage()`) e com o `errorPageBuilder`; quando `null`, os controles de troca de tema são omitidos. Trocar o tema na página produz o mesmo efeito do seletor no topo do shell, com persistência já implementada no `CatalogThemeController`.

### 3.4 Estado / Store

| Store / Slice | Solução (Redux/Zustand/Context/Signals) | Estado Gerenciado | Persistência |
|---------------|-----------------------------------------|-------------------|--------------|
| Tema do catálogo (existente) | `CatalogThemeController` (`ChangeNotifier`, `example/lib/theme/`) | `themeId` (4 presets) + `themeMode` (claro/escuro) | `CatalogThemeStorage` (SharedPreferences) — já implementada |

Nenhum store novo. As demos leem o tema via `TrTheme.of(context)` (reativo) e, quando precisam **trocar** o tema global, invocam os callbacks repassados pelo router. Estado local de formulário nas prévias interativas (ex.: valor do CPF) fica em `StatefulWidget` da própria página, sem persistência.

### 3.5 Integração com APIs (consumo)

N/A — o aplicativo de demonstração é 100% local (catálogo estático, sem autenticação nem rede). Os exemplos interativos usam dados fictícios inline (CPF ilustrativo claramente fictício) e componentes reais da biblioteca (`TrTextField.cpf`, `TrButton`, `showTrToast`, `TrBadge`).

### 3.6 i18n / a11y (resumo)

- **Idiomas**: `pt_BR` (catálogo fixo em português brasileiro; `main.dart` já injeta `TrLocalizations` + locale `pt_BR`).
- **Solução i18n**: textos novos em pt-BR escritos diretamente nas pages (sem chaves de tradução novas); o passo de configuração no *Como usar* documenta `pt_BR`/`en` para o consumidor da biblioteca.
- **Padrão a11y**: WCAG 2.1 AA (os 4 temas × claro/escuro já validados no `seletor-multi-temas/v1`).
- **Considerações**: chips e cards clicáveis com `semanticsButton`/`semanticsLabel` (padrão do `ThemeSelectorButton`), tooltips em botões-ícone de copiar, foco visível herdado dos componentes `Tr*`, e alvos de toque ≥ 44px nos chips de navegação (mobile).

### 3.7 Feature Flags

N/A — nenhuma flag nova; a entrega é substituição direta das páginas atuais, sem rollout gradual.

### 3.8 Dependências de Pacotes

Nenhuma dependência nova. Reutiliza o que já está no `example/pubspec.yaml`: `go_router` (navegação), SDK Flutter (`Clipboard` via `package:flutter/services.dart`) e a biblioteca `trama_ui` (componentes e tokens reais nas demos).

### 3.9 Responsividade (web + mobile)

- Breakpoint do shell já existente: ≥ 900px sidebar fixa; < 900px drawer com hambúrguer (`shell_page.dart`).
- As 4 páginas usam `SingleChildScrollView` + `TrLayoutGrid` fluido (padrão atual), com CTAs e comparativos empilhando verticalmente em larguras mobile.
- Comparativo de tokens e grids de cards devem permanecer legíveis e utilizáveis em viewport mobile (sem overflow horizontal), validados em desktop e mobile.

---

## 4. Critérios de Aceite (técnicos)
- [ ] `flutter analyze` limpo nos arquivos criados/modificados; app de demonstração compila para web e roda em mobile/desktop.
- [ ] `placeholder_pages.dart` removido com **zero** imports restantes (`app_router.dart` e `menu_model.dart` apontam para os novos arquivos).
- [ ] As 4 rotas funcionam sem alteração de path: `/inicio`, `/como-usar`, `/tokens`, `/principios`; nenhuma alteração no menu lateral (taxonomia preservada).
- [ ] Botão de copiar grava de fato na área de transferência (`Clipboard.setData`) com feedback visual de sucesso, em todos os blocos do *Como usar*.
- [ ] *Como usar* sem nenhuma API fictícia/obsoleta (zero ocorrências de `TrThemeProvider`, `TrThemeData`, `TrPrimaryButton` na página), versão exibida `^0.1.1`/atual da lib, e **sem** a seção "Estrutura de Pastas Recomendada".
- [ ] Trocar o tema dentro de *Bem-vindo*/*Tokens* altera o tema **global** do catálogo (seletor no topo e persistência refletem a escolha), nos 4 temas × claro/escuro.
- [ ] Comparativo de tokens: ao trocar tema/modo, o bloco "valor fixo (hardcoded)" quebra identidade/contraste visíveis enquanto o bloco "token semântico" se adapta.
- [ ] Navegação contextual funcional nos 3 níveis: cards de resumo, chips "Construído com" dos exemplos (text-field, button, badge, toast) e rodapé "Próximo passo" sequencial chamam `context.go` para as rotas corretas (`AppRoutes`).
- [ ] *Princípios* mantém exatamente os 4 pilares atuais, cada um com demonstração Faça vs. Evite interativa.
- [ ] Contraste WCAG AA preservado nas 4 páginas nos 8 pares tema × modo; layout utilizável em mobile (< 900px, modo drawer) e desktop, sem overflow horizontal.
- [ ] `lib/` e `pubspec.yaml` da biblioteca **intocados** (`git diff` vazio nesses paths) — entrega restrita ao app de demonstração.

---

## 5. Observações
- **ADRs Aplicáveis nesta Feature**: Sem ADRs ativas no projeto (`docs/adr/` vazio) — inventário FASE 0.2.0 concluído sem itens.
- **Candidatos a ADR**: nenhum (nenhuma decisão atinge os 5 critérios canônicos — migração de arquivos segue a convenção já estabelecida de `presentation/pages/<categoria>/`; passagem de callbacks de tema pelo router é local e de baixo custo de reversão).
- **Decisão de organização** (para ciência na aprovação): adotada a estrutura `presentation/pages/introduction/` com 1 arquivo por página + `introduction_widgets.dart` compartilhado, em vez de reescrever dentro de `placeholder_pages.dart`. Motivos: convenção já vigente no catálogo (15 categorias em `presentation/pages/`), páginas interativas substanciais demais para um monolito e fatiamento natural por página na etapa de tasks.
- **Promoção futura (fora do escopo)**: o `CopyableCodeBlock` criado pode ser promovido para `documentation_widgets.dart` em iniciativa própria (hoje cada `*_code.dart` duplica o padrão `_CopyableSnippet`) — não coletar aqui para não inflar a entrega.
- **Riscos**: snippets do *Como usar* voltarem a defasar em releases futuras (mitigação: copiar do `README.md`/API real da v0.1.1 e validar com `flutter analyze`); exemplos interativos crescerem além de 1–2 cenários por página (mitigação: travar escopo acima); quebra de contraste em algum dos 8 pares tema × modo (mitigação: validação visual nos 4 temas).
- **Glossário**: nenhum glossário de domínio existe ainda (global/feature); termos recorrentes desta feature (Design System, Tokens de Design, Fundamentos, pilares) podem ser canonizados depois via `/agent-spec-challenge-spec` sobre este `scope.md`.
- **Tech Alignment / Design**: não houve `tech-alignment.md` nem `design.md` para esta feature (steps opcionais pulados); as decisões técnicas acima derivam da INTENT aprovada + exploração do codebase.

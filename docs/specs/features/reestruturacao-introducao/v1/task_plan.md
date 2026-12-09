# TASK PLAN – Reestruturação da Categoria Introdução

## 1. Identificação
- **Feature**: reestruturacao-introducao (v1)
- **Intent**: `docs/specs/features/reestruturacao-introducao/v1/intent.md`
- **Scope**: `docs/specs/features/reestruturacao-introducao/v1/scope.md`
- **Responsável**: —
- **Data**: 2026-12-09
- **Status**: Concluído

---

## 2. Objetivo Técnico
Substituir as 4 páginas placeholder da categoria *Introdução* por páginas reais em `example/lib/presentation/pages/introduction/` (`home_page.dart`, `getting_started_page.dart`, `tokens_page.dart`, `principles_page.dart`, mais `introduction_widgets.dart` compartilhado), religar rotas/menu ao router preservando paths, remover `example/lib/pages/placeholder_pages.dart` e manter as suítes legadas verdes só com a troca mecânica de import. Biblioteca `lib/` intocada.

---

## 3. Macro-Fases (alto nível)
- **Fase 1 – Fundamentos compartilhados**
  - Objetivo: criar os 4 widgets reutilizáveis (cópia real, navegação, chips, próximo passo) que as 4 páginas consomem.
  - Tasks: T1
- **Fase 2 – Páginas**
  - Objetivo: reescrever as 4 páginas sobre os widgets de T1 (vitrine, guia copiável, comparativo vivo, princípios interativos).
  - Tasks: T2, T3, T4, T5 (paralelas entre si após T1; arquivos disjuntos)
- **Fase 3 – Integração**
  - Objetivo: religar router/menu, remover o placeholder e fechar a migração com blast radius zero fora de `example/`.
  - Tasks: T6 (sequencial; toca arquivos de alta contenção)

---

## 4. Lista de Tasks (visão macro)

<!-- Coluna "Pode Rodar em Paralelo?" DERIVADA do grafo de Dependências + Símbolos criados/consumidos da seção 1 de cada tasks/TN.md (Invariante de Paralelismo, Regra 10d). Fonte única das dependências: seção 1 de cada TN.md. -->

| ID | Nome da Task | Arquivo | Fase | Dependências | Pode Rodar em Paralelo? (derivado) | Status |
|----|-------------|---------|------|-------------|------------------------------------|--------|
| T1 | Widgets compartilhados (código copiável real, navegação, chips, próximo passo) | [T1](tasks/T1.md) | 1 | — | Sim | Concluído |
| T2 | Página Bem-vindo — proposta de valor, CTAs, cenário interativo e atalhos | [T2](tasks/T2.md) | 2 | T1 | Sim (com T3–T5, após T1) | Concluído |
| T3 | Página Como usar — API real, cópia funcional e prévia interativa | [T3](tasks/T3.md) | 2 | T1 | Sim (com T2, T4, T5, após T1) | Concluído |
| T4 | Página Tokens de Design — comparativo hardcoded vs token semântico e atalhos p/ Fundamentos | [T4](tasks/T4.md) | 2 | T1 | Sim (com T2, T3, T5, após T1) | Concluído |
| T5 | Página Princípios — pilares atuais demonstrados com Faça vs. Evite interativo | [T5](tasks/T5.md) | 2 | T1 | Sim (com T2–T4, após T1) | Concluído |
| T6 | Integração das 4 páginas (router + menu), remoção de `placeholder_pages.dart` e ajuste de imports legados | [T6](tasks/T6.md) | 3 | T2, T3, T4, T5 | Não | Concluído |

Derivação do flag: T2–T5 dependem apenas de T1 e criam arquivos disjuntos (uma página + uma suíte cada), sem consumir símbolos entre si → paralelizáveis entre si. T6 depende das quatro e toca `app_router.dart`/`menu_model.dart` (alta contenção) → sequencial.

---

## 5. Ordem de Execução

```
T1 -> T2
       -> T3 (paralelo)
       -> T4 (paralelo)
       -> T5 (paralelo)
T2+T3+T4+T5 -> T6
```

### Grafo de Dependências
<!-- Apenas topologia (Task → Depende de). O flag de paralelismo vive na seção 4. Em divergência, vale a UNIÃO das dependências (mais conservador). -->
| Task | Depende de | Status |
|------|------------|--------|
| T1 | — | Concluído |
| T2 | T1 | Concluído |
| T3 | T1 | Concluído |
| T4 | T1 | Concluído |
| T5 | T1 | Concluído |
| T6 | T2, T3, T4, T5 | Concluído |

---

## 6. Arquivos / Áreas Impactadas (visão consolidada)

| Área | Arquivos | Ação |
|------|----------|------|
| `example/lib/presentation/pages/introduction/` | `introduction_widgets.dart` | criar |
| `example/lib/presentation/pages/introduction/` | `home_page.dart`, `getting_started_page.dart`, `tokens_page.dart`, `principles_page.dart` | criar |
| `example/test/introduction/` | `introduction_widgets_test.dart`, `home_page_test.dart`, `getting_started_page_test.dart`, `tokens_page_test.dart`, `principles_page_test.dart` | criar |
| `example/test/introduction/` | `introduction_routes_test.dart` (prova de integração da T6; pode ser absorvido pelas suítes legadas de catálogo) | criar |
| `example/lib/` | `app_router.dart`, `data/models/menu_model.dart` | modificar |
| `example/test/` | `documentation_sidebar_test.dart`, `catalog_e2e_flow_test.dart`, `catalog_menu_and_routes_test.dart`, `routing/onda1_catalog_integration_test.dart` | modificar (somente import) |
| `example/lib/pages/` | `placeholder_pages.dart` | remover |

> **Legenda de Ações:** `criar` | `modificar` | `remover`
>
> `lib/` (biblioteca) e `pubspec.yaml` raiz: **sem alterações** (confirmar via `git status` na T6).

---

## 7. Critérios de Conclusão Geral
- [x] Todas as tasks concluídas
- [x] Objetivo técnico atingido (4 páginas reais navegáveis; zero referências a `placeholder_pages`)
- [x] Código compila sem erros (`flutter analyze` limpo em `example/` — 0 erros; 21 `info` deprecated pré-existentes em arquivos não tocados)
- [x] Testes unitários/componente passando (suítes de T1–T5)
- [x] Testes de integração passando (CTs de rota de T1–T6 + 4 suítes legadas; suíte completa de `example/test`: 110/110 verdes)
- [x] Testes e2e passando (se aplicável) — nenhum caso E2E novo; smoke do app completo na T6 §4

---

## 8. Notas para a LLM Executora
- **Ordem estrita**: T1 primeiro (símbolos consumidos pelas 4 páginas); T2–T5 em paralelo; T6 por último, sequencial (alta contenção em `app_router.dart`).
- **Contratos preservados**: paths `AppRoutes.*`, nomes de classe (`HomePage` etc.), H1 'Bem-vindo ao Trama UI' e construtores `const` com parâmetros de tema **opcionais** — é o que permite aos legados mudarem só o import (T6/CT-004).
- **Cópia real**: `IntroCodeBlock` usa `Clipboard.setData` de verdade com feedback 'Copiado!' (T1/CT-001); nos testes, avançar o relógio com `pump(Duration(...))` pontual, nunca `pumpAndSettle` irrestrito sobre o `Timer` do feedback/toast.
- **Toast do cenário vivo**: título literal 'Salvo com sucesso' (exemplo canônico `README.md:117`; T2 §4 alinhado na consolidação — ver T2/CT-002). Snippets sempre copiados do README, nunca de memória (T3 §6).
- **Exceções didáticas autorizadas e isoladas**: bloco hardcoded do comparativo (T4 §6) e `GestureDetector` cru do Don't de Acessibilidade (T5 §6) — não propagar o padrão para fora desses pontos.
- **Tema só via `TrTheme.of(context)`** (zero `Color(0x…)` fora da exceção de T4); rotas chegam aos widgets de T1 como `String` montada pelo caller (nunca `AppRoutes` dentro do widget).
- **Asserções de ausência** (T3/CT-001) exigem viewport ampla ou `scrollUntilVisible` antes do find — findsNothing sobre widget não montado é falso-negativo.
- **Gates por task**: conforme a seção 1 de cada TN.md (T1 `[qa, tech_review]`; demais `[qa]`). Rodar `flutter analyze` + a suíte da task ao concluir cada uma.

# Run Report — reestruturacao-introducao/v1

Snapshot regenerável do run de execução (miniSpec). Telemetria crua em `_run/workflow-report.md`.

## 1. Resumo do Run

| Task | Nome | Modelo | Arquivos | QA | Tech Review |
|------|------|--------|----------|----|---------|
| T1 | Widgets compartilhados (código copiável real, navegação, chips, próximo passo) | sonnet | 2 criados, 0 mod | APROVADO | APROVADO |
| T2 | Página Bem-vindo — proposta de valor, CTAs, cenário interativo e atalhos | sonnet | 2 criados, 0 mod | APROVADO | — |
| T3 | Página Como usar — API real, cópia funcional e prévia interativa | sonnet | 2 criados, 0 mod | APROVADO | — |
| T4 | Página Tokens de Design — comparativo hardcoded vs token semântico e atalhos p/ Fundamentos | sonnet | 2 criados, 0 mod | APROVADO | — |
| T5 | Página Princípios — pilares atuais demonstrados com Faça vs. Evite interativo | sonnet | 2 criados, 0 mod | APROVADO | — |
| T6 | Integração das 4 páginas (router + menu), remoção de `placeholder_pages.dart` e ajuste de imports legados | sonnet | 1 criado, 6 mod, 1 removido | APROVADO | — |

Verificação final do run: `flutter test` completo em `example/test` — **110/110 verdes**; `flutter analyze` em `example/` — **0 erros** (21 `info` deprecados pré-existentes em arquivos não tocados); `lib/` e `pubspec.yaml` raiz intocados (diff vazio vs baseline).

## 2. Débitos Técnicos Não Resolvidos

✅ Nenhum débito técnico anotado neste run. (BAIXO P2 da T1 e BAIXO-001 da T4 foram corrigidos nos ciclos de correção das suas tasks.)

## 3. Tasks Bloqueadas

✅ Nenhuma task bloqueada.

## 4. Notas para Revisão Humana

- T1 passou por 1 ciclo de correção: o Tech Review reprovou a 1ª passada (PARCIAL) por Semantics duplicada em `IntroNavCard`/`NextStepCard` (médio, padrão do projeto); a correção aplicou `ExcludeSemantics` + labels compostos e também o try/catch de `PlatformException` do clipboard. QA revalidou limpo na tentativa 2.
- T4 passou por 1 ciclo de correção no QA: a instrução da seção de atalhos divergia do literal da spec e CT-005/CT-006 não a assertavam; produção alinhada ao literal e asserções fortalecidas (sem enfraquecer testes).
- T6 passou por 1 ciclo de correção no QA: `TokensPage.onThemeModeChanged` estava tipado como `ValueChanged<ThemeMode>` (divergente do contrato `VoidCallback?` do scope/T2), o que forçou um adapter lossy no router; assinatura harmonizada e repasse direto restaurado. O arquivo `tokens_page.dart` (T4, já staged) foi re-staged após a correção.
- Lote paralelo T2–T5 executado com QAs serializados (guard de recursos); T2/T3/T5 aprovados de primeira.
- Todos os arquivos das tasks estão **staged** (18 paths), sem commit — agrupamento do commit é decisão do usuário.

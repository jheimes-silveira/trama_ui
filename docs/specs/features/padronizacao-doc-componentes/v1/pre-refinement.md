# Pré-Refinamento — Brainstorm de Produto

> Artefato **intermediário** (anterior ao PRD / INTENT / TaskCard), produto de um brainstorm em **Tree of Thought**: divergir os rumos possíveis, podar com o usuário e convergir.
>
> **Legenda:**
> - Linhas sem marcação = **FATO** (afirmado pelo usuário).
> - `[HIPÓTESE]` = inferência da skill que precisa ser validada.
> - `[DÚVIDA]` = ponto em aberto, detalhado na seção 13.
> - `[fora do escopo do projeto]` = rumo que extrapola o que este projeto se propõe a ser.

---

## 1. Metadados

- **Nome da Ideia / Feature**: Padronização da documentação de componentes e auditoria do menu inicial
- **Fonte da ideia**: texto livre
- **Autor**: Usuário (em parceria com Product Discovery Partner)
- **Data**: 2026-12-08
- **Versão**: v1
- **Status**: Pronto para próxima etapa
- **Relacionados**: Skill `create-new-componente-doc` (`.agents/skills/create-new-componente-doc/SKILL.md`), Skill `create-new-storybook-ds` (`.agents/skills/create-new-storybook-ds/SKILL.md`), referência canônica `example/lib/presentation/pages/layout/divider/`

---

## 2. Ideia Resumida (uma frase)

Padronizar a documentação de todos os componentes públicos ativos do `trama_ui` no app `example` segundo a skill `create-new-componente-doc` (5 abas + qualidade visual/interativa), auditar o mapeamento completo no menu inicial e garantir integridade contínua contra regressões.

---

## 3. Esqueleto do Tema (Fase 1 — ramos da árvore)

> Os 5 rumos de alto nível que enquadram a iniciativa do ponto de vista de produto.

| # | Ramo | Status (Fase 1) |
|---|------|-----------------|
| 1 | Recorte do catálogo — quais dos ~67 componentes entram | explorar |
| 2 | Profundidade da padronização — 5 abas completas vs. lacunas críticas | explorar |
| 3 | Estratégia de entrega em lotes — ondas por categoria vs. big-bang | explorar |
| 4 | Menu inicial e taxonomia — auditoria de links vs. reorganização | explorar |
| 5 | Governança contínua — evitar que novos componentes quebrem o padrão | explorar |

---

## 4. Árvore de Rumos (Fase 2 — Tree of Thought)

### Ramo 1 — Recorte do catálogo

**Direções candidatas:**

- **1A — Todos os componentes públicos ativos (excluindo `_internal` e `_legacy`)**: cobre todo widget exportado para consumo externo.
  - _Exemplo:_ `TrButton`, `TrAccordion`, `TrDateField`, `TrPdfViewer` entram; `_internal`, `_legacy` e utilitários estritamente internos ficam fora.
  - _Viabilidade:_ Reusa a estrutura atual de `lib/src/components/` (67 pastas fora `_internal`/`_legacy`) e evita investir esforço em código depreciado.
- **1B — Núcleo de Design System primeiro, especializados em v2**: foca nos componentes genéricos de UI e deixa widgets de domínio específico (`enterprise_status`, `fading_network_product_image`, `product_description_webview`, `product_image_empty`) para uma fase posterior.
  - _Exemplo:_ Padronizar ~55 componentes genéricos primeiro e tratar os especializados à parte.
  - _Viabilidade:_ Reduz esforço inicial, mas deixa o catálogo parcialmente padronizado.
- **1C — 100% literal de todas as pastas, incluindo `_legacy` e `_internal`**: documenta absolutamente tudo em `lib/src/components/`.
  - _Exemplo:_ Componentes legados ganhariam 5 abas e Storybook.
  - _Viabilidade:_ Baixo retorno — alto esforço em código depreciado ou interno.

**Direção escolhida**: **1A** — garante padronização completa de toda a API pública ativa sem desperdiçar esforço em `_internal`/`_legacy`.
**Podadas / adiadas**: 1B (usuário priorizou cobertura completa dos públicos ativos), 1C (podada — documentar código legado/interno não agrega valor).

---

### Ramo 2 — Profundidade da padronização

**Direções candidatas:**

- **2A — Auditoria e padronização profunda das 5 abas em todos os componentes**: reescrever/revisar integralmente todas as 5 abas de cada um dos ~67 componentes contra `layout/divider`.
  - _Exemplo:_ Mesmo componentes que já têm 4 abas bem estruturadas têm todas as abas reavaliadas do zero.
  - _Viabilidade:_ Máxima uniformidade, mas esforço muito elevado para o volume atual.
- **2B — Completar estrutura de 5 abas + corrigir desvios críticos (sem reescrever o que já está bom)**: garante que todo componente tenha as 5 abas padrão (criando os ~58 `*_storybook.dart` faltantes e convertendo páginas soltas como `buttons/` e `specialized/`) e corrige desvios claros (contraste dark mode, API desatualizada, ausência de `DoAndDontList` com exemplos expansíveis ou cenários reais).
  - _Exemplo:_ Se `tile_code.dart` já está fiel à API e legível no dark mode, mantém; foca em criar `tile_storybook.dart` e completar o que falta no `overview`.
  - _Viabilidade:_ Reusa os 57 `*_overview.dart` e abas já existentes, otimizando custo-benefício sem abrir mão do padrão.
- **2C — Apenas adicionar Storybook faltante e corrigir menu**: não mexe nas 4 abas existentes nem em páginas soltas.
  - _Exemplo:_ Cria apenas os `*_storybook.dart` faltantes.
  - _Viabilidade:_ Rápido, mas mantém páginas soltas e desvios fora do padrão `create-new-componente-doc`.

**Direção escolhida**: **2B** — equilibra padronização completa das 5 abas com aproveitamento do trabalho já bem feito.
**Podadas / adiadas**: 2A (podada pelo alto retrabalho em abas já adequadas), 2C (podada por deixar desvios críticos e páginas soltas sem correção).

---

### Ramo 3 — Estratégia de entrega em lotes

**Direções candidatas:**

- **3A — Ondas incrementais por categoria do menu**: divide o catálogo em lotes fechados por categoria (`buttons`, `layout`, `containers`, `inputs`, `form`, `feedback`, `navigation`, `overlay`, `data_presentation`, `lists`, `tile`, `specialized`, etc.), validando cada onda com `flutter analyze` zerado e menu conferido.
  - _Exemplo:_ Onda 1 fecha `buttons` + `layout`; Onda 2 fecha `containers` + `feedback`; etc.
  - _Viabilidade:_ Alinha-se diretamente à estrutura de pastas em `example/lib/presentation/pages/<categoria>/` e ao agrupamento do menu inicial.
- **3B — Ondas por nível de lacuna (faltantes/quebrados primeiro)**: prioriza primeiro componentes ausentes do menu, depois páginas soltas e por último os que só precisam de Storybook.
  - _Exemplo:_ Cada onda toca várias categorias simultaneamente.
  - _Viabilidade:_ Entrega completude mais cedo, mas dificulta revisão por categoria.
- **3C — Big-bang (todos de uma vez)**: executa os ~67 componentes num único bloco.
  - _Exemplo:_ Centenas de arquivos alterados de uma só vez.
  - _Viabilidade:_ Alto risco de regressão e revisão inviável.

**Direção escolhida**: **3A** — entregas incrementais por categoria facilitam validação, revisão e acompanhamento.
**Podadas / adiadas**: 3B (podada por pulverizar alterações entre categorias), 3C (podada pelo alto risco operacional).

---

### Ramo 4 — Menu inicial e taxonomia

**Direções candidatas:**

- **4A — Auditoria de completude e links (manter categorias atuais)**: verifica se todo componente público ativo está mapeado no menu inicial na categoria correta, apontando para a página de 5 abas, sem duplicatas, links quebrados ou órfãos.
  - _Exemplo:_ Conferir que `accordion`, `top_snackbar`, `otp_field`, `pdf_viewer` etc. aparecem no menu e abrem corretamente suas 5 abas.
  - _Viabilidade:_ Baixo risco; preserva rotas e organização já conhecidas no app `example`.
- **4B — Reorganizar categorias sobrepostas + auditoria de links**: unifica categorias semelhantes (`inputs` vs. `form`, `containers` vs. `layout`, `tile` vs. `lists`).
  - _Exemplo:_ Mover páginas e rotas para uma nova taxonomia consolidada.
  - _Viabilidade:_ Amplia escopo com decisões de arquitetura de informação e renomeação de rotas/pastas.
- **4C — Menu com badges temporários de status**: exibir indicadores visuais (ex.: "5/5 abas") no menu.
  - _Exemplo:_ Badge de progresso ao lado de cada componente no menu.
  - _Viabilidade:_ `[fora do escopo do projeto]` como feature permanente — vira ruído visual após a migração.

**Direção escolhida**: **4A** — garante 100% de completude e integridade do menu sem abrir uma refatoração de taxonomia.
**Podadas / adiadas**: 4B (adiada para v2 se houver necessidade futura de simplificar categorias), 4C (`[fora do escopo do projeto]`).

---

### Ramo 5 — Governança contínua

**Direções candidatas:**

- **5A — Checklist + teste leve de integridade do menu/abas no `example`**: adiciona verificação automatizada via `flutter test` garantindo que os itens do menu inicial abrem sem erro e respeitam a estrutura de 5 abas, complementada pelo uso da skill `create-new-componente-doc`.
  - _Exemplo:_ Teste no `example/test/` que percorre o registro do menu e valida rotas/estrutura das abas.
  - _Viabilidade:_ Reusa `flutter test` já configurado no projeto (`AGENTS.md`), com baixo custo de manutenção.
- **5B — Apenas processo manual usando a skill**: sem nenhum teste automatizado.
  - _Exemplo:_ Depender apenas de disciplina ao criar novos componentes.
  - _Viabilidade:_ Zero esforço agora, mas alta chance de regressão no menu/abas ao longo do tempo.
- **5C — Gate bloqueante em CI para novos componentes**: workflow de CI bloqueando PRs sem 5 abas + entrada no menu.
  - _Exemplo:_ Script em GitHub Actions comparando `lib/src/components/` com `example/`.
  - _Viabilidade:_ Mais rígido — adiado para v2 caso o time decida formalizar gates de documentação em CI.

**Direção escolhida**: **5A** — rede de segurança leve e barata usando a própria suíte de testes do projeto.
**Podadas / adiadas**: 5B (podada por alto risco de regressão silenciosa), 5C (adiada para v2).

---

## 5. Problema

- **Qual é a dor real hoje?** A documentação dos componentes no app `example` do `trama_ui` está heterogênea: dos 67 diretórios de componentes em `lib/src/components` (fora `_internal`/`_legacy`), 57 possuem `*_overview.dart`, apenas 9 possuem `*_storybook.dart`, e existem páginas em formato antigo/solto (ex.: `buttons/`, `specialized/`). Além disso, não há garantia de que todos os componentes públicos ativos estejam corretamente mapeados no menu inicial.
- **Como o problema aparece no dia a dia?** Quem consulta o app `example` encontra componentes sem Storybook interativo, páginas sem o padrão de 5 abas (Visão Geral, Variantes, Código, Acessibilidade, Storybook), possíveis divergências de API/tema escuro ou componentes que existem na biblioteca mas não aparecem (ou estão mal linkados) no menu.
- **Quem sente o impacto?** Desenvolvedores que consomem e mantêm o `trama_ui`, além de designers/QA que usam o app `example` como vitrine e referência viva do Design System.
- **Por que resolver agora?** A skill `create-new-componente-doc` e a referência canônica (`layout/divider`) já estão estabelecidas; padronizar o catálogo agora evita que a dívida documental continue crescendo a cada novo componente.

---

## 6. Objetivo Principal

- **Qual é o resultado esperado ao final?** Todo componente público ativo do `trama_ui` documentado no app `example` seguindo o padrão de 5 abas da skill `create-new-componente-doc`, com desvios críticos corrigidos, 100% mapeado corretamente no menu inicial e protegido por um teste leve de integridade.
- **Qual mudança de comportamento/estado deve acontecer?** O app `example` passa a ser uma fonte confiável, uniforme e completa de consulta e experimentação de todos os componentes públicos da biblioteca, com `flutter analyze` zerado e garantia automatizada de integridade do menu/abas.

---

## 7. Público / Usuário Envolvido

- **Persona primária**: Desenvolvedores Flutter/Dart que consomem ou mantêm a biblioteca `trama_ui`.
- **Persona secundária**: `[HIPÓTESE]` Designers de produto e QA que validam visualmente variantes, temas claro/escuro e acessibilidade no app `example` (inferido pelo papel do Storybook e da aba Acessibilidade).
- **Contexto de uso**: Execução local ou web/desktop do app `example` durante desenvolvimento, revisão de UI e onboarding na biblioteca.

---

## 8. Escopo Inicial (resultado da convergência)

Direções escolhidas na árvore de rumos que entram na primeira versão:

- [ ] Inventariar todos os componentes públicos ativos em `lib/src/components/` (excluindo `_internal` e `_legacy`), cruzando com `example/lib/presentation/pages/` e o menu inicial (**1A**).
- [ ] Aplicar a skill `create-new-componente-doc` para completar a estrutura de 5 abas (especialmente criando os `*_storybook.dart` faltantes e migrando páginas soltas) e corrigir desvios críticos (contraste dark mode, API desatualizada, `DoAndDontList` com exemplos, cenários reais) sem reescrever abas já conformes (**2B**).
- [ ] Executar e validar a padronização em ondas incrementais agrupadas por categoria do menu, garantindo `flutter analyze` com 0 issues em cada onda (**3A**).
- [ ] Auditar e corrigir o menu inicial garantindo 100% de completude dos componentes públicos ativos, sem links quebrados, duplicatas ou órfãos, preservando as categorias atuais (**4A**).
- [ ] Adicionar checklist e teste leve de integridade no `example` validando o mapeamento do menu e a estrutura das 5 abas (**5A**).

> Ponto de partida para o INTENT / Scope — não é definitivo.

---

## 9. Fora do Escopo (podado / adiado)

Direções **explicitamente** fora desta primeira versão (com motivo):

- Documentar pastas `_internal` e `_legacy` (**1C**) — _código interno ou depreciado não deve consumir esforço de documentação pública_.
- Reescrever integralmente abas que já estejam conformes ao padrão (**2A**) — _alto retrabalho com baixo ganho marginal_.
- Execução big-bang sem divisão em ondas (**3C**) — _alto risco de regressão e dificuldade de validação_.
- Reorganizar/unificar categorias existentes do menu inicial (**4B**) — _adiado para v2; preserva rotas e evita expandir escopo para arquitetura de informação_.
- Badges temporários de status/cobertura no menu (**4C**, `[fora do escopo do projeto]`) — _ruído visual após conclusão da padronização_.
- Gate bloqueante em CI para novos componentes (**5C**) — _adiado para v2; o teste leve local no `example` cobre a necessidade inicial_.

---

## 10. Ancoramento no Projeto (guarda de escopo)

- **O que o projeto É** (`AGENTS.md`): biblioteca Flutter/Dart `trama_ui` (`sdk: ^3.11.4`), com testes via `flutter test` e lint via `flutter analyze` (`flutter_lints: ^6.0.0`). Utiliza AgentSpec Framework com `flutter-developer` como executor padrão.
- **PRDs / specs existentes consultados** (`/docs/specs/**/*.md` + `/docs/prds/**/*.md`):
  - Nenhum PRD ou spec existente encontrado em `docs/`.
- **Capacidades reutilizáveis** (apenas para viabilidade):
  - **Persistência**: não se aplica (app de documentação/showcase).
  - **Autenticação / autorização**: não se aplica.
  - **Outros módulos internos**:
    - Referência canônica de 5 abas em `example/lib/presentation/pages/layout/divider/` (`overview`, `variants`, `code`, `accessibility`, `storybook`).
    - Widgets compartilhados de documentação (`DocumentationPage`, `ComponentSection`, `ParamRow`, `UsageRule`, `DoAndDontList`, `VariantList`, `StateList`) e `TrStorybookThemeMixin` com `storybook_ds`.
    - Skills prontas: `create-new-componente-doc` e `create-new-storybook-ds`.
    - 57 componentes já possuem `*_overview.dart` (9 já possuem `*_storybook.dart`), reduzindo significativamente o esforço em relação a começar do zero.
- **Conflitos / sobreposições detectados**: nenhum.

---

## 11. Premissas e Decisões já tomadas

**Premissas** — suposições assumidas para que a ideia faça sentido:

- `[HIPÓTESE]` Um componente é considerado "público ativo" quando é exportado pela API pública da biblioteca `trama_ui` (barrel principal) e não reside em `_internal` ou `_legacy`.
- `[HIPÓTESE]` O padrão de 5 abas de `example/lib/presentation/pages/layout/divider/` é aplicável a todos os componentes públicos ativos, incluindo os especializados (mesmo que alguns precisem de mocks/stubs simples no Storybook para WebView/PDF/imagens de rede).

**Decisões já tomadas (fora de negociação)**:

- Aplicar a skill `/create-new-componente-doc` para padronizar a documentação dos componentes do projeto.
- Conferir e corrigir o mapeamento de todos os componentes no menu inicial.
- Excluir `_internal` e `_legacy` do escopo, cobrindo todos os componentes públicos ativos.
- Entregar em ondas incrementais por categoria do menu, sem reescrever abas que já estejam boas.

---

## 12. Riscos e Pontos de Atenção

- **Risco de produto / aceitação**: documentação ficar superficial ou com exemplos genéricos ("Item 1 / Item 2") por pressa ao processar ~67 componentes → mitigação: validar cada onda contra o checklist da skill `create-new-componente-doc` (3+ cenários reais + `DoAndDontList` com exemplos).
- **Risco de escopo**: volume de ~67 componentes (~58 Storybooks faltantes) pode gerar fadiga ou PRs gigantes → mitigação: entrega estritamente fatiada em ondas por categoria (**3A**), com critério enxuto (**2B**).
- **Risco técnico ou operacional**: componentes dependentes de rede/plataforma (ex.: `pdf_viewer`, `document_viewer`, `product_description_webview`, `fading_network_product_image`) podem falhar ou exigir cuidado especial no Storybook/testes → mitigação: mapear esses casos no inventário inicial e definir tratamento seguro (ex.: fallback/placeholder em teste).
- **Risco de privacidade / segurança / compliance**: não aplicável (documentação local de componentes de UI sem dados sensíveis).

---

## 13. Dúvidas em Aberto

1. `[DÚVIDA]` Qual critério exato define se um subcomponente/utilitário em `lib/src/components/` (ex.: `focused_outline`, `portal`, `tappable`, `layout`) deve ter página própria de 5 abas no menu ou ser documentado apenas dentro do componente pai?
2. `[DÚVIDA]` Componentes que dependem de plugins nativos/WebView/PDF (`pdf_viewer`, `document_viewer`, `product_description_webview`) devem ter Storybook completo ou preview com fallback seguro quando rodando em ambientes sem suporte nativo?

---

## 14. Síntese do Brainstorm

- **Absorvido no escopo inicial (seção 8)**: **1A** (todos os públicos ativos, fora `_internal`/`_legacy`), **2B** (completar 5 abas + corrigir desvios críticos sem reescrever o que já está bom), **3A** (ondas incrementais por categoria do menu), **4A** (auditoria de completude/links preservando categorias atuais), **5A** (checklist + teste leve de integridade no `example`).
- **Descartado com justificativa**: **1C** (baixo retorno em código legado/interno), **2A** (retrabalho desnecessário em abas já conformes), **2C** (deixa páginas soltas e desvios críticos), **3B** (pulveriza alterações entre categorias), **3C** (alto risco de big-bang), **4C** (`[fora do escopo do projeto]` — ruído visual permanente), **5B** (alto risco de regressão silenciosa).
- **Adiado para v2/v3**: **4B** (reorganização de categorias sobrepostas no menu), **5C** (gate bloqueante em CI).
- **Provocações que mudaram o rumo**: nenhuma alteração abrupta; o brainstorm convergiu para o equilíbrio entre cobertura total dos públicos ativos e execução incremental enxuta.

---

## 15. Recomendação de Framework

> **Sugestão informada, não bloqueante.**

### 15.1 Complexidade Observada

| Dimensão | Valor detectado | Confirmação |
|---|---|---|
| Amplitude — # rumos/US que sobreviveram | `2-3` (padronização de 5 abas em ondas + auditoria do menu + teste leve de integridade) | inferido |
| Personas | `dev+1` (devs do `trama_ui` + designers/QA consultando o `example`) | inferido |
| Novidade | `incremento` (escala de padrão já estabelecido em `layout/divider` e `create-new-componente-doc`) | inferido |
| Decisão arquitetural transversal nova? | `não` | inferido |

### 15.2 Framework Recomendado

**Escolhido**: `miniSpec`

**Justificativa**:
`Amplitude = 2-3` fluxos/pilares + `Novidade = incremento` sem decisão arquitetural transversal nova → **miniSpec**. O `miniSpec` oferece o nível exato de estrutura (Intent + Scope + Tasks fatiadas por onda/categoria) para coordenar a padronização dos ~67 componentes e a auditoria do menu sem a burocracia de um PRD + Tech Spec completo.

### 15.3 Alternativas Consideradas

**Por que NÃO SDD** (vizinho mais próximo acima):
Não há produto greenfield, múltiplas personas externas de negócio nem decisão arquitetural nova que exija ADR — o padrão técnico e visual já está definido em `layout/divider` e na skill `create-new-componente-doc`.

**Por que NÃO TaskCard** (vizinho mais próximo abaixo):
TaskCard é dimensionado para ajustes pontuais de 1 rumo; aqui há ~67 componentes divididos em múltiplas ondas/categorias, além da auditoria do menu e do teste de integridade, exigindo quebra estruturada em tasks.

### 15.4 Próximo Passo

```bash
/agent-spec-minispec-generate-intent "docs/specs/features/padronizacao-doc-componentes/v1/pre-refinement.md"
```

### 15.5 Quando Reconsiderar a Recomendação

- **Upgrade (para SDD)** se durante o refinamento emergirem: (1) decisão de refatorar a arquitetura de navegação/rotas e taxonomia inteira do app `example`, (2) criação de um novo framework próprio de documentação substituindo `storybook_ds`/`DocumentationPage`, ou (3) requisitos de portal público/multi-persona fora do app `example`.
- **Downgrade (para TaskCard)** se: o escopo for reduzido para padronizar apenas 1 categoria ou 1–3 componentes pontuais.

---

## 16. Checklist Final

- [x] Ideia resumida em uma frase clara
- [x] **Esqueleto (seção 3)** com 3-5 ramos, validado com o usuário na Fase 1
- [x] **Árvore de rumos (seção 4)**: cada ramo com direções candidatas + exemplo concreto + viabilidade + direção escolhida/podada
- [x] Rumos fora do escopo do projeto marcados como `[fora do escopo do projeto]`
- [x] Problema, público, escopo inicial e fora de escopo delimitados
- [x] **Ancoramento (seção 10)** preenchido com PRDs/capacidades concretos
- [x] Toda inferência marcada `[HIPÓTESE]`; dúvidas listadas como perguntas objetivas
- [x] **Síntese (seção 14)** registra absorvido / descartado / adiado
- [x] **Complexidade (15.1)** preenchida
- [x] **Framework recomendado (15.2)** justificado com 2 dimensões decisivas
- [x] **Alternativas (15.3)** explicam por que NÃO o vizinho mais próximo
- [x] **Comando exato (15.4)** escrito
- [x] **Gatilhos (15.5)** de reclassificação listados
- [x] Pronto para alimentar INTENT / Scope

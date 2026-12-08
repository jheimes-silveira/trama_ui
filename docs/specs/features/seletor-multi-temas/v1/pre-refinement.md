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

- **Nome da Ideia / Feature**: Seletor de múltiplos temas e demonstração do poder de tematização
- **Fonte da ideia**: texto livre
- **Autor**: Usuário (em parceria com Product Discovery Partner)
- **Data**: 2026-12-08
- **Versão**: v1
- **Status**: Pronto para próxima etapa
- **Relacionados**: `docs/specs/features/padronizacao-doc-componentes/v1/` (adjacente — padronização das páginas do app `example`)

---

## 2. Ideia Resumida (uma frase)

Permitir alternar entre 4 temas visuais contrastantes (cada um com versão clara e escura) diretamente pelo AppBar do menu principal do app de exemplo, evoluindo a capacidade de customização da biblioteca `trama_ui` para comprovar na prática como o tema transforma a aparência e a personalidade dos componentes.

---

## 3. Esqueleto do Tema (Fase 1 — ramos da árvore)

> Os 5 rumos de alto nível que enquadram a feature do ponto de vista de produto.

| # | Ramo | Status (Fase 1) |
|---|---|---|
| 1 | Personalidade dos 4 temas — identidades visuais distintas que mostram o alcance da biblioteca | explorar |
| 2 | Poder de edição do tema — o que muda nos componentes além das cores (bordas, tipografia, densidade, sombras) | explorar |
| 3 | Experiência do seletor no AppBar — como trocar de tema e alternar claro/escuro de forma rápida e clara | explorar |
| 4 | Onde vivem os temas (lib vs. vitrine) — demonstração no `example` ou presets exportados pela biblioteca | explorar |
| 5 | Coerência visual e acessibilidade — contraste legível e aplicação consistente em telas, demos e Storybook | explorar |

---

## 4. Árvore de Rumos (Fase 2 — Tree of Thought)

### Ramo 1 — Personalidade dos 4 temas

**Direções candidatas:**

- **1A — 4 arquétipos de produto bem contrastantes (mantendo o atual como Tema 1)**: o tema padrão atual + 3 personalidades visuais distintas, cada um com claro e escuro (8 variações no total).
  - _Exemplo:_ (1) **Trama Padrão** (moderno e equilibrado, o atual), (2) **Corporativo / Compacto** (sóbrio, tons azul/grafite, mais denso para dashboards/ERP), (3) **Orgânico / Suave** (tons quentes ou verdes naturais, cantos bem arredondados, sombras macias), (4) **Editorial / Alto Contraste** (cantos retos, bordas marcantes, sem sombras difusas, visual minimalista/marcante).
  - _Viabilidade:_ Reusa o tema atual como base e demonstra o máximo alcance visual sem depender de ativos externos.
- **1B — 4 variações apenas de paleta de cor (mesma geometria)**: mesma estrutura de componentes, mudando só a cor de destaque (ex.: Índigo, Esmeralda, Âmbar, Rosa).
  - _Exemplo:_ Botões, cards e campos mantêm o mesmo arredondamento e espaçamento, alterando apenas a cor primária.
  - _Viabilidade:_ Mais rápido de entregar, porém subaproveita o objetivo de provar o poder de edição dos componentes.
- **1C — 4 temas imitando outros design systems (Material, Cupertino, Fluent, Tailwind)**: replicar a estética de plataformas externas.
  - _Exemplo:_ Um tema estilo iOS, outro estilo Windows Fluent, etc.
  - _Viabilidade:_ Desvia da identidade própria do `trama_ui` e gera expectativa de comportamento nativo que foge ao escopo de tematização.

**Direção escolhida**: **1A** — entrega contraste real entre personalidades de produto, provando visualmente o alcance da biblioteca.
**Podadas / adiadas**: 1B (podada — impacto demonstrativo limitado a cor); 1C (podada — desvia da identidade do `trama_ui`).

### Ramo 2 — Poder de edição do tema

**Direções candidatas:**

- **2A — Customização completa de tokens + identidade estrutural**: cada tema altera cores, arredondamentos (quadrado → pílula), densidade/espaçamento (compacto → arejado), tipografia (escala/pesos/estilo) e sombras/bordas, refletindo visivelmente em botões, cards, inputs, badges, alertas e navegação.
  - _Exemplo:_ O mesmo `TrCard` aparece enxuto com borda fina no tema Corporativo, arredondado e macio no Orgânico, e reto com contorno marcado no Editorial.
  - _Viabilidade:_ Alinhado aos 5 pilares que o `TrTheme` já agrupa (cores, tipografia, espaçamento, raios e sombras), podendo revelar componentes que ainda precisam respeitar melhor esses tokens.
- **2B — Cores + arredondamento apenas (sem mexer em densidade nem tipografia)**: altera paleta e raios de borda, mantendo tamanhos e espaçamentos idênticos.
  - _Exemplo:_ Os layouts não mudam de altura ou respiro; mudam apenas cores e curvatura dos cantos.
  - _Viabilidade:_ Menor risco de overflow em telas densas, mas reduz a percepção do poder de customização.
- **2C — Editor livre ao vivo com sliders e color picker `[fora do escopo do projeto]`**: oferecer um "Theme Builder" interativo no app para montar temas customizados na hora.
  - _Exemplo:_ Painel lateral com seletor de cor, slider de border-radius e botão para copiar código do tema.
  - _Viabilidade:_ `[fora do escopo do projeto]` para esta primeira entrega — constitui outra iniciativa (Theme Builder) que multiplicaria o escopo.

**Direção escolhida**: **2A** — comprova o poder real de edição a partir do tema em múltiplas dimensões visuais.
**Podadas / adiadas**: 2B (podada — insuficiente para mostrar todo o potencial); 2C (adiada para discussão futura / v2 — fora do escopo inicial).

### Ramo 3 — Experiência do seletor no AppBar

**Direções candidatas:**

- **3A — Botão de tema dedicado ao lado do botão claro/escuro (menu com preview visual)**: no AppBar do menu principal, adiciona um botão de seleção de tema (ícone de paleta + indicador visual do tema ativo) que abre um menu/popover com os 4 temas, amostras de cor e descrição curta; o toggle de claro/escuro continua ao lado em 1 clique.
  - _Exemplo:_ Em "Orgânico (Claro)", o usuário clica no seletor, vê os 4 temas com amostras visuais, escolhe "Editorial" mantendo o modo Claro e, se desejar, alterna para "Editorial (Escuro)" em 1 clique no botão ao lado.
  - _Viabilidade:_ Reusa o header atual (`DocumentationShellPage`) e componentes de menu/popover do próprio `trama_ui`, adaptando-se bem a desktop e telas compactas.
- **3B — Botão único "Aparência" unificando tema + claro/escuro**: substitui o toggle atual por um único botão no AppBar que abre um painel com tema e modo juntos.
  - _Exemplo:_ Um único botão no topo para escolher tema e claro/escuro no mesmo popover.
  - _Viabilidade:_ Economiza espaço no header, mas transforma a troca rápida de claro/escuro (1 clique) em 2 cliques.
- **3C — Botão cíclico em 1 clique (avança para o próximo tema)**: cada clique alterna direto do Tema 1 → 2 → 3 → 4 sem abrir lista.
  - _Exemplo:_ Clicar muda imediatamente para o próximo tema com um aviso rápido.
  - _Viabilidade:_ Simples, porém esconde os temas disponíveis e dificulta ir direto ao tema desejado.

**Direção escolhida**: **3A** — preserva a troca claro/escuro em 1 clique e dá clareza imediata das 4 opções com preview visual.
**Podadas / adiadas**: 3B (podada — adiciona atrito na alternância claro/escuro); 3C (podada — baixa descobribilidade).

### Ramo 4 — Onde vivem os temas (lib pública vs. vitrine)

**Direções candidatas:**

- **4A — Capacidade de customização evoluída na lib + os 4 temas como vitrine no `example`**: a biblioteca garante forma simples e completa de criar temas customizados (claro e escuro), enquanto os 4 temas prontos vivem no app `example` como demonstração real.
  - _Exemplo:_ Quem instala `trama_ui` cria o tema da própria marca sem fricção e consulta os 4 temas no catálogo como prova viva do que é possível.
  - _Viabilidade:_ Mantém a API pública da biblioteca enxuta, sem acoplar nomes opinativos de presets, enquanto entrega a capacidade real na lib.
- **4B — Capacidade evoluída na lib + os 4 temas exportados como presets oficiais na lib**: além da customização livre, a biblioteca exporta os 4 temas prontos para uso direto.
  - _Exemplo:_ Um dev instala `trama_ui` e aplica o tema Corporativo ou Orgânico em 1 linha no app dele.
  - _Viabilidade:_ Valor imediato, mas cria compromisso de versionamento e manutenção de 4 presets como API pública estável.
- **4C — Apenas no `example`, sem evoluir a lib**: montar os 4 temas apenas com adaptações locais no `example`.
  - _Exemplo:_ Workarounds locais no app de exemplo sem melhorar a ergonomia de criação de tema na biblioteca.
  - _Viabilidade:_ Não entrega o valor prometido pela biblioteca, que hoje expõe apenas 1 tema claro/escuro pronto.

**Direção escolhida**: **4A** — evolui o poder real de tematização na biblioteca sem engessar a API pública com presets opinativos.
**Podadas / adiadas**: 4B (adiada — pode ser revisitada se houver demanda por presets oficiais na lib); 4C (podada — não resolve a limitação real da biblioteca).

### Ramo 5 — Coerência visual e acessibilidade

**Direções candidatas:**

- **5A — Aplicação integral em todo o app + Storybook + contraste legível nas 8 combinações**: trocar o tema atualiza shell (menu lateral e header), páginas de documentação, exemplos interativos e a aba Storybook, mantendo contraste legível (WCAG AA) e integridade visual nos 4 temas × claro/escuro.
  - _Exemplo:_ Ao navegar por `TrButton`, `TrCard` ou `TrDataTable` e alternar entre os 4 temas (claro e escuro), tanto a documentação quanto os componentes no playground e no Storybook acompanham a mudança com legibilidade preservada.
  - _Viabilidade:_ Reusa a integração existente entre `TrTheme` e o escopo do Storybook (`TrStorybookThemeConfig`) e o padrão de contraste WCAG AA já adotado no projeto.
- **5B — Aplicação no catálogo e componentes, mantendo o shell do Storybook fixo**: os componentes mudam, mas os controles laterais do Storybook mantêm sempre o visual padrão.
  - _Exemplo:_ O componente muda para Editorial Escuro, enquanto a moldura do Storybook permanece no tema padrão.
  - _Viabilidade:_ Menor esforço na integração com Storybook, porém gera quebra visual perceptível.
- **5C — Aplicação restrita a uma tela de showcase de temas (não global)**: apenas uma página dedicada demonstra os 4 temas.
  - _Exemplo:_ O restante das páginas permanece sempre no tema padrão.
  - _Viabilidade:_ Contraria o objetivo do seletor global no AppBar do menu principal.

**Direção escolhida**: **5A** — garante experiência coesa, confiável e acessível em qualquer página do catálogo.
**Podadas / adiadas**: 5B (podada — quebra visual no Storybook); 5C (podada — limita o impacto da demonstração).

---

## 5. Problema

- **Qual é a dor real hoje?** Hoje o projeto apresenta apenas 1 tema (claro e escuro), o que não evidencia o principal diferencial de uma biblioteca de Design System customizável: a capacidade de adaptar radicalmente a identidade visual dos componentes apenas via tema.
- **Como o problema aparece no dia a dia?** Quem abre o app de exemplo (ou a demo online) vê os componentes sempre com a mesma paleta, os mesmos raios de borda, a mesma densidade e a mesma tipografia — passando a impressão de que o `trama_ui` tem visual rígido ou limitado a apenas uma marca.
- **Quem sente o impacto?** Desenvolvedores avaliando ou usando a biblioteca e designers/tech leads que consultam o catálogo para decidir se o `trama_ui` consegue vestir a identidade visual do produto deles.
- **Por que resolver agora?** Com o catálogo de documentação em padronização, provar a versatilidade de tematização diretamente no AppBar do menu principal aumenta imediatamente o valor percebido da biblioteca e ajuda a descobrir eventuais componentes que ainda não respeitam integralmente o tema.

---

## 6. Objetivo Principal

- **Qual é o resultado esperado ao final?** Qualquer pessoa navegando no app de exemplo consegue escolher entre 4 temas visuais bem distintos (cada um com modo claro e escuro, totalizando 8 variações) diretamente no AppBar do menu principal e ver os componentes, páginas e Storybook se transformarem de forma coerente, legível e fiel ao poder de edição da biblioteca.
- **Qual mudança de comportamento/estado deve acontecer?** Em vez de alternar apenas entre claro e escuro de um único visual fixo, a biblioteca oferece customização completa de tema de forma ergonômica e o catálogo demonstra ao vivo que mudar o tema redefine personalidade, forma, ritmo e estilo dos componentes sem reescrever telas.

---

## 7. Público / Usuário Envolvido

- **Persona primária**: Desenvolvedor Flutter que avalia ou integra o `trama_ui` em produtos com identidades visuais próprias.
- **Persona secundária**: Designer de produto / Tech Lead que navega pela demo interativa (`trama-ui-demo.web.app` ou `example/`) para validar aderência estética, flexibilidade de marca e acessibilidade.
- **Contexto de uso**: Navegação na demo web/desktop/mobile do app `example`, alternando temas durante a inspeção de componentes, variantes, exemplos reais e Storybook.

---

## 8. Escopo Inicial (resultado da convergência)

Direções escolhidas na árvore de rumos que entram na primeira versão:

- [ ] Evoluir a capacidade de criação/customização de temas na biblioteca `trama_ui` para suportar personalização completa de cores, arredondamentos, densidade/espaçamento, tipografia e sombras/bordas em modo claro e escuro (Ramos 2A e 4A).
- [ ] Garantir que os componentes da biblioteca respeitem as dimensões de tema customizadas para que a troca de tema transforme visivelmente sua aparência (Ramo 2A).
- [ ] Criar 4 temas contrastantes no app `example` como vitrine — mantendo o tema atual como base (`Trama Padrão`) e adicionando 3 personalidades distintas (ex.: Corporativo/Compacto, Orgânico/Suave, Editorial/Alto Contraste), cada um com claro e escuro = 8 variações (Ramos 1A e 4A).
- [ ] Incluir no AppBar do menu principal (`DocumentationShellPage`) um botão seletor de tema com menu/popover contendo preview visual das 4 opções, ao lado do botão existente de alternância claro/escuro (Ramo 3A).
- [ ] Aplicar o tema selecionado integralmente em todo o app de exemplo — shell, páginas de documentação, exemplos interativos e escopo do Storybook — preservando contraste legível (WCAG AA) e integridade de layout nas 8 combinações (Ramo 5A).

> Ponto de partida para o INTENT / Scope — não é definitivo.

---

## 9. Fora do Escopo (podado / adiado)

Direções **explicitamente** fora desta primeira versão (com motivo):

- **Exportar os 4 temas como presets oficiais na API pública da biblioteca (4B)** — _adiado para v2; mantém a API pública da lib focada na capacidade de customização sem acoplar nomes opinativos de presets._
- **Editor livre de temas ao vivo / Theme Builder com color picker e sliders (2C)** `[fora do escopo do projeto]` — _constitui outra iniciativa de produto, fora do escopo desta entrega._
- **Temas que imitam outros design systems externos como Cupertino/Fluent (1C)** — _podado por desviar da identidade própria do `trama_ui`._
- **Variações restritas apenas à cor primária mantendo mesma geometria (1B)** — _podado por não evidenciar o poder completo de edição via tema._
- **Botão único fundindo tema + claro/escuro (3B) ou troca cíclica sem menu (3C)** — _podados por piorarem a usabilidade e a descobribilidade no AppBar._

---

## 10. Ancoramento no Projeto (guarda de escopo)

> O que foi consultado no projeto para manter o brainstorm dentro do escopo e reaproveitar o existente.

- **O que o projeto É** (`AGENTS.md`, `README.md`): Biblioteca de Design System completa para Flutter (`trama_ui`, Dart `^3.11.4`) com mais de 50 componentes prefixados com `Tr`, tokens unificados (`TrTokens` + `TrTheme` via `ThemeExtension`), foco em acessibilidade (contraste WCAG AA) e app de catálogo visual interativo em `example/` (publicado em `trama-ui-demo.web.app`).
- **PRDs / specs existentes consultados** (`docs/specs/**/*.md` + `docs/prds/**/*.md`):
  - `padronizacao-doc-componentes/v1` — adjacente; trata da padronização das 5 abas de documentação dos componentes no `example/`. Não conflita com o seletor de temas; pelo contrário, a coerência visual (Ramo 5A) beneficia todas as páginas padronizadas.
- **Capacidades reutilizáveis** (apenas para viabilidade):
  - **Persistência**: não há persistência de preferências de tema atualmente no `example/lib/main.dart` (estado em memória via `ThemeMode`).
  - **Autenticação / autorização**: não aplicável (biblioteca UI + catálogo público).
  - **Outros módulos internos**: `TrTheme` (`lib/src/theme/tr_theme.dart`) já organiza `TrColors`, `TrTypography`, `TrSpacing`, `TrBorderRadius` e `TrShadows`; `DocumentationShellPage` (`example/lib/shell_page.dart`) já possui o header/AppBar com toggle claro/escuro; `TrStorybookThemeConfig` (`example/lib/theme/storybook_theme_config.dart`) já adapta o tema ativo para o `storybook_ds`; componentes próprios de overlay (`TrPopover` / `TrPopoverMenu`) já existem na biblioteca.
- **Conflitos / sobreposições detectados**: nenhum.

---

## 11. Premissas e Decisões já tomadas

**Premissas** — suposições assumidas para que a ideia faça sentido:

- `[HIPÓTESE]` O tema atual (`Trama Padrão`, claro e escuro) permanece como 1 dos 4 temas e continua sendo o tema inicial ao abrir o app, evitando surpresa para quem já conhece o catálogo.
- `[HIPÓTESE]` O estado do tema selecionado pode ficar em memória durante a sessão (como já ocorre hoje com `ThemeMode`), sem exigir persistência em disco/localStorage nesta v1.
- `[HIPÓTESE]` A personalização tipográfica entre temas pode usar famílias/pesos/escalas suportadas sem exigir pacotes pesados de fontes externas, ou usando fontes já disponíveis no projeto/sistema.

**Decisões já tomadas (fora de negociação)**:

- Incluir no AppBar do menu principal um botão para selecionar outro tema.
- Criar 4 temas diferentes, cada um com versão clara e escura.
- Os temas distintos devem editar e modificar os componentes de forma a representar o poder de edição a partir do tema.
- A capacidade de customização completa vive na biblioteca e os 4 temas vivem como vitrine no app `example`.

---

## 12. Riscos e Pontos de Atenção

- **Risco de produto / aceitação**: os 4 temas parecerem "iguais só com cor diferente", falhando em demonstrar o poder real de edição → mitigação: calibrar contrastes reais de geometria (raios retos vs. arredondados), densidade, tipografia e bordas/sombras em cada arquétipo.
- **Risco de escopo**: descobrir muitos componentes da biblioteca com valores fixos (hardcoded) que ignoram tokens de `TrTheme`, expandindo o trabalho para dezenas de widgets → mitigação: no refinamento seguinte, mapear quais componentes prioritários precisam reagir aos tokens na v1 e tratar eventuais ajustes residuais de forma controlada.
- **Risco técnico ou operacional**: variações extremas de espaçamento ou tipografia causarem overflow ou perda de contraste (WCAG AA) em telas densas (ex.: tabelas, formulários, Storybook em telas compactas) → mitigação: definir faixas equilibradas de densidade/escala e validar legibilidade e layout nas 8 combinações.
- **Risco de privacidade / segurança / compliance**: não aplicável (feature estritamente visual/UI, sem dados de usuário).

---

## 13. Dúvidas em Aberto

Perguntas objetivas a responder antes da próxima etapa:

1. `[DÚVIDA]` Os 4 nomes e arquétipos sugeridos (**Trama Padrão**, **Corporativo/Compacto**, **Orgânico/Suave** e **Editorial/Alto Contraste**) atendem exatamente à identidade que você imagina, ou deseja algum arquétipo específico (ex.: futurista/neon, minimalista monocromático)?
2. `[DÚVIDA]` A escolha do tema no `example` precisa ser lembrada ao recarregar a página/app (persistência local) ou manter em memória durante a sessão (como o claro/escuro atual) já basta?
3. `[DÚVIDA]` Caso algum componente da biblioteca ainda use constantes estáticas em vez de tokens dinâmicos do `TrTheme`, a expectativa é ajustar todos os ~50+ componentes nesta mesma entrega ou priorizar os componentes principais visíveis no catálogo?

---

## 14. Síntese do Brainstorm

> Fecho da Tree of Thought: o que sobreviveu, o que caiu, o que ficou para depois.

- **Absorvido no escopo inicial (seção 8)**: 1A (4 arquétipos contrastantes com claro/escuro), 2A (customização completa de cores, formas, densidade, tipografia e sombras), 3A (botão seletor dedicado no AppBar com menu/preview ao lado do toggle claro/escuro), 4A (capacidade evoluída na lib + 4 temas como vitrine no `example`), 5A (aplicação integral em shell, docs, exemplos e Storybook com contraste WCAG AA).
- **Descartado com justificativa**: 1B (só cor — fraco para demonstrar poder do tema), 1C (imitar outros design systems — desvia da identidade), 2B (só cor + raio — limitado), 3B (botão único — adiciona cliques no claro/escuro), 3C (troca cíclica — baixa descobribilidade), 4C (só no `example` sem evoluir lib — não resolve a capacidade real), 5B e 5C (aplicação parcial — quebra coesão).
- **Adiado para v2/v3**: 4B (exportar os 4 temas como presets oficiais na API pública da lib) e 2C (Theme Builder interativo com sliders/color picker — `[fora do escopo do projeto]` inicial).
- **Provocações que mudaram o rumo**: a distinção do Ramo 4 separou claramente o que é responsabilidade da biblioteca (API completa de customização) do que é vitrine do catálogo (os 4 temas prontos no `example`), evitando acoplar nomes opinativos na API pública.

---

## 15. Recomendação de Framework

> Preenchida automaticamente pela skill com base na complexidade que emergiu do brainstorm. **Sugestão informada, não bloqueante.**

### 15.1 Complexidade Observada

| Dimensão | Valor detectado | Confirmação |
|---|---|---|
| Amplitude — # rumos/US que sobreviveram | `2-3` (3 frentes coesas: customização na lib + aderência de componentes; 4 temas claro/escuro + Storybook/WCAG no `example`; seletor no AppBar) | inferido |
| Personas | `dev+1` (desenvolvedor consumidor da lib + designer/tech lead avaliando a demo) | inferido |
| Novidade | `incremento` (evolui `TrTheme` existente na lib e o shell/tema do `example`) | inferido |
| Decisão arquitetural transversal nova? | `não` (estende a arquitetura já existente de `ThemeExtension<TrTheme>` + `TrStorybookThemeConfig`) | inferido |

### 15.2 Framework Recomendado

**Escolhido**: `miniSpec`

**Justificativa**:

`Novidade=incremento` + `Personas=dev+1` sem decisão arquitetural transversal nova (reusa `ThemeExtension<TrTheme>` e `TrStorybookThemeConfig` já estabelecidos) apontam diretamente para **miniSpec**. Ele oferece a estrutura ideal (Intent → Scope → Tasks com critérios de aceite e QA) para coordenar mudanças na lib e no `example` sem a burocracia desnecessária de um SDD completo.

### 15.3 Alternativas Consideradas

**Por que NÃO SDD**:

Não há greenfield, múltiplas personas com jornadas de negócio distintas nem uma decisão arquitetural transversal nova que exija ADR/PRD extenso. Rodar SDD completo adicionaria cerimônia desproporcional a um incremento focado em tematização e vitrine.

**Por que NÃO TaskCard**:

O escopo não é um ajuste pontual em 1 módulo: envolve evoluir a customização de `TrTheme` na lib, verificar aderência dos componentes aos tokens, criar 4 temas claro/escuro contrastantes no `example`, adicionar o seletor com preview no AppBar e sincronizar o Storybook com validação de contraste. Precisa de decomposição estruturada em múltiplas tasks.

### 15.4 Próximo Passo

```bash
/agent-spec-minispec-generate-intent "docs/specs/features/seletor-multi-temas/v1/pre-refinement.md"
```

### 15.5 Quando Reconsiderar a Recomendação

- **Upgrade para SDD** se durante o refinamento emergirem: (1) necessidade de mudança breaking ou redesenho estrutural da API pública de `TrTheme`/`TrTokens` que exija ADR formal; (2) decisão de incluir um Theme Builder interativo ao vivo ou presets oficiais versionados na biblioteca; (3) refatoração em massa obrigatória dos 50+ componentes com novos contratos de estilo.
- **Downgrade para TaskCard** se: o escopo for reduzido apenas à criação dos 4 temas e do botão seletor no `example`, sem evoluir a API da biblioteca nem revisar aderência de componentes.

---

## 16. Checklist Final

- [x] Ideia resumida em uma frase clara
- [x] **Esqueleto (seção 3)** com 5 ramos, validado com o usuário na Fase 1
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
- [x] Pronto para alimentar PRD / INTENT / TaskCard

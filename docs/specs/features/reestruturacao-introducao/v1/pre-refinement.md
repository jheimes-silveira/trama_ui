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

- **Nome da Ideia / Feature**: Reestruturação da categoria Introdução no aplicativo de demonstração
- **Fonte da ideia**: texto livre
- **Autor**: Usuário
- **Data**: 2026-12-09
- **Versão**: v1
- **Status**: Pronto para próxima etapa
- **Relacionados**: `docs/specs/features/seletor-multi-temas/v1/intent.md`, `docs/specs/features/padronizacao-doc-componentes/v1/intent.md`

---

## 2. Ideia Resumida (uma frase)

Reestruturar e evoluir as 4 páginas da categoria **Introdução** (*Bem-vindo*, *Como usar*, *Tokens de Design* e *Princípios*) no aplicativo de demonstração do `trama_ui`, transformando-as de placeholders estáticos em uma jornada educativa, interativa e navegável com cenários reais que comprovam na prática o valor e as vantagens de adotar um Design System.

---

## 3. Esqueleto do Tema (Fase 1 — ramos da árvore)

> Os 5 rumos de alto nível que enquadram a feature do ponto de vista de produto. Todos os ramos foram aprovados pelo usuário para exploração completa na Fase 2.

| # | Ramo | Status (Fase 1) |
|---|---|---|
| 1 | **Papel de cada página da Introdução** — Separar o objetivo das 4 páginas sem duplicar a seção *Fundamentos*. | explorar |
| 2 | **Provas interativas do valor de um DS** — Demonstrar vantagens práticas (rebranding, consistência, acessibilidade) em cenários reais manipuláveis. | explorar |
| 3 | **Exemplos e atalhos navegáveis** — Transformar cards, blocos e demonstrações em pontes diretas para *Fundamentos* e *Componentes*. | explorar |
| 4 | **Guia "Como usar" confiável e vivo** — Alinhar instalação e primeiros passos à API atual, com cópia funcional e prévia. | explorar |
| 5 | **Trilhas para quem avalia vs. quem implementa** — Atender tanto quem analisa adotar o DS (tech lead/designer) quanto quem quer codar rápido. | explorar |

---

## 4. Árvore de Rumos (Fase 2 — Tree of Thought)

> Memória do brainstorm em Tree of Thought: para cada ramo aprovado, constam as direções candidatas com exemplo concreto, avaliação de viabilidade ancorada no projeto, a direção escolhida e o que foi podado ou adiado.

### Ramo 1 — Papel de cada página da Introdução

**Direções candidatas:**

- **1A — Papéis distintos por página + ponte para *Fundamentos***: cada uma das 4 páginas cumpre um papel único e complementar sem duplicar o catálogo de *Fundamentos* (*Bem-vindo*: vitrine e proposta de valor; *Como usar*: onboarding prático confiável; *Tokens de Design*: conceito e impacto prático de tokens encaminhando o detalhamento para *Fundamentos*; *Princípios*: pilares do DS provados em decisões reais de interface).
  - _Exemplo:_ Em *Tokens de Design*, em vez de repetir a paleta inteira de *Fundamentos > Cores*, a página explica a diferença entre valores fixos e tokens semânticos em um comparativo vivo e oferece atalhos diretos para *Cores*, *Tipografia*, *Espaçamento*, *Bordas* e *Sombras*.
  - _Viabilidade:_ Reusa integralmente as 5 páginas já existentes em *Fundamentos* e preserva a taxonomia do menu lateral.
- **1B — Introdução auto-contida (tudo inline)**: cada página tenta esgotar o assunto inline (paletas completas em *Tokens de Design*, lista integral de componentes em *Bem-vindo*).
  - _Exemplo:_ O visitante vê todas as escalas de cor e espaçamento repetidas em *Tokens de Design* e novamente logo abaixo em *Fundamentos*.
  - _Viabilidade:_ Gera duplicação de manutenção e risco de divergência com *Fundamentos* e com as páginas padronizadas em `padronizacao-doc-componentes/v1`.
- **1C — Unificar tudo em 1 página com 4 abas**: consolidar as 4 telas em uma única entrada "Introdução" no menu lateral.
  - _Exemplo:_ O menu lateral exibe apenas "Introdução" com 4 abas internas.
  - _Viabilidade:_ Conflita com a preservação de taxonomia definida em `padronizacao-doc-componentes/v1` e com a estrutura de 4 itens desejada pelo usuário.

**Direção escolhida**: **1A** — garante narrativa clara, progressiva e sem sobreposição com *Fundamentos*.
**Podadas / adiadas**: **1B** (podada por duplicação e risco de divergência), **1C** (podada por conflitar com a taxonomia atual do menu e com o trabalho focado nas 4 páginas).

---

### Ramo 2 — Provas interativas do valor de um DS

**Direções candidatas:**

- **2A — Comparativos "Com DS vs. Sem DS" + demonstrações vivas ligadas aos 4 temas do app**: incluir cenários reais manipuláveis em cada página que comprovam as vantagens do DS na prática, reagindo ao vivo aos 4 temas contrastantes (claro/escuro) já disponíveis no topo do catálogo.
  - _Exemplo:_ Em *Bem-vindo*, um mini-cenário real (como um cartão de cadastro/checkout com campo mascarado, status e feedback de ação) que muda de identidade ao alternar entre os 4 temas; em *Tokens de Design*, comparativo vivo **"Valor fixo (hardcoded) vs. Token semântico"** mostrando o bloco hardcoded quebrar contraste/identidade ao alternar claro/escuro ou tema enquanto o bloco com tokens se adapta; em *Princípios*, demonstrações interativas de *Faça vs. Evite* para *Acessibilidade*, *Consistência*, *Performance* e *Composição*.
  - _Viabilidade:_ Reusa o seletor multi-temas já entregue em `seletor-multi-temas/v1`, o padrão visual *Faça / Evite* já adotado nas docs de componentes e os próprios componentes reais do `trama_ui`.
- **2B — Editor livre de temas ("Theme Studio") dentro de *Tokens de Design***: painel interativo com seletores de cor e sliders para montar um tema completo do zero e exportar código.
  - _Exemplo:_ Sliders de raio de borda, densidade e seletor hexadecimal atualizando uma tela de amostra e gerando código exportável.
  - _Viabilidade:_ `[fora do escopo do projeto]` enquanto Theme Studio completo — inclusive explicitamente mantido fora de escopo em `seletor-multi-temas/v1`.
- **2C — Comparativos visuais estáticos (sem manipulação)**: explicar o valor do DS com textos e cartões ilustrativos não interativos.
  - _Exemplo:_ Dois cartões estáticos lado a lado explicando em texto por que valores fixos dificultam manutenção.
  - _Viabilidade:_ Simples de construir, mas não entrega demonstração prática interativa.

**Direção escolhida**: **2A** — entrega o maior poder de convencimento reaproveitando os 4 temas ao vivo e os componentes reais do catálogo.
**Podadas / adiadas**: **2B** (podada / `[fora do escopo do projeto]` como Theme Studio completo; possível tema de iniciativa própria no futuro), **2C** (podada por não atender ao objetivo de exemplos práticos e interativos).

---

### Ramo 3 — Exemplos e atalhos navegáveis

**Direções candidatas:**

- **3A — Navegação contextual completa (cards + etiquetas clicáveis nos exemplos + "Próximo passo")**: cards de resumo, componentes utilizados nos exemplos reais e o rodapé de cada página levam diretamente às rotas correspondentes do catálogo.
  - _Exemplo:_ Em *Tokens de Design*, clicar em "Cores" leva para *Fundamentos > Cores*; abaixo de um cenário real em *Bem-vindo* ou *Princípios*, etiquetas clicáveis (*"Construído com: TextField · Button · Badge · Toast"*) abrem a documentação de cada componente; no rodapé de cada página, um cartão guia para a próxima etapa (*Bem-vindo → Como usar → Tokens de Design → Princípios*).
  - _Viabilidade:_ Reusa todas as rotas já mapeadas no aplicativo de demonstração.
- **3B — Apenas cards principais clicáveis**: tornar clicáveis apenas os cards de índice em *Bem-vindo* e *Tokens de Design*, sem links nos exemplos nem fluxo sequencial.
  - _Exemplo:_ Os 5 cards de *Tokens de Design* navegam para *Fundamentos*, mas os exemplos reais permanecem sem saída navegável.
  - _Viabilidade:_ Viável, porém subaproveita os exemplos como ponte de descoberta do catálogo.
- **3C — Tour guiado com barra de progresso persistida**: checklist de leitura com progresso salvo no navegador indicando quantas páginas da Introdução já foram visitadas.
  - _Exemplo:_ Indicador "2 de 4 páginas concluídas" persistido na barra lateral.
  - _Viabilidade:_ Adiciona estado e complexidade no shell do catálogo com baixo retorno para uma documentação de referência.

**Direção escolhida**: **3A** — transforma cada exemplo e resumo em porta de entrada viva para o catálogo, mantendo fluidez entre as 4 páginas.
**Podadas / adiadas**: **3B** (podada por limitar a navegabilidade dos exemplos), **3C** (podada por complexidade desnecessária no shell).

---

### Ramo 4 — Guia "Como usar" confiável e vivo

**Direções candidatas:**

- **4A — Trilha prática atualizada + cópia real + prévia interativa nos passos-chave**: alinhar toda a página *Como usar* à API atual da biblioteca (instalação real, configuração de tema e localização `pt_BR`/`en`, primeira tela funcional e personalização de marca), garantindo botão de copiar funcional com feedback visual e acompanhando os passos centrais com prévia interativa real.
  - _Exemplo:_ No passo *"Sua primeira tela"*, o usuário testa de verdade um formulário rápido (campo CPF mascarado + botão que dispara um Toast real) ao lado do código exato copiável; no passo *"Personalize sua marca"*, vê como alterar dimensões do tema transforma os componentes, com atalho para testar os temas do catálogo.
  - _Viabilidade:_ Reusa a API já documentada no `README.md`, os componentes reais do `trama_ui` e o fluxo nativo de cópia para área de transferência; elimina snippets quebrados/obsoletos existentes hoje.
- **4B — Apenas higienização do guia estático atual**: corrigir a API desatualizada, a versão e o botão de copiar mantendo o formato estático atual.
  - _Exemplo:_ Blocos verticais de código válidos e copiáveis, sem prévia executável.
  - _Viabilidade:_ Rápido, porém não traz interatividade nem comprovação prática durante o onboarding.
- **4C — Assistente gerador de boilerplate (wizard configurável)**: formulário onde o desenvolvedor marca recursos desejados e o app gera dinamicamente um arquivo inicial completo.
  - _Exemplo:_ Checkboxes ("dark mode", "localização pt_BR", "tema customizado") que montam um `main.dart` sob medida.
  - _Viabilidade:_ Exige manutenção contínua de templates gerados toda vez que a biblioteca evoluir.

**Direção escolhida**: **4A** — restaura a confiabilidade do onboarding e prova a ergonomia da biblioteca ao vivo.
**Podadas / adiadas**: **4B** (podada por manter a experiência estática), **4C** (adiada/podada pelo custo de manutenção frente ao ganho).

---

### Ramo 5 — Trilhas para quem avalia vs. quem implementa

**Direções candidatas:**

- **5A — Duas portas de entrada claras no *Bem-vindo* + narrativa que serve ambos**: oferecer ações imediatas para quem quer codar rápido (*"Começar agora"* → *Como usar*) e para quem está avaliando o DS (*"Entender Tokens"* / *"Ver Princípios"* + vitrine interativa ao vivo), destacando cenários reais de alto valor (produtos multi-marca/white-label, times em crescimento, formulários brasileiros e acessibilidade nativa).
  - _Exemplo:_ Abertura de *Bem-vindo* apresenta os diferenciais objetivos do `trama_ui` (+50 componentes, 4 temas ao vivo em claro/escuro, WCAG AA, `pt_BR` nativo) com CTA primário e secundário, seguida de uma mini-interface real sensível ao tema ativo e atalhos navegáveis por tema de interesse.
  - _Viabilidade:_ Reusa o conteúdo e as rotas já existentes sem multiplicar páginas nem duplicar manutenção.
- **5B — Foco 100% operacional no desenvolvedor**: linguagem e estrutura voltadas exclusivamente a instalação e referência rápida.
  - _Exemplo:_ *Bem-vindo* funcionando apenas como resumo técnico do `README`.
  - _Viabilidade:_ Enfraquece a argumentação sobre o "porquê de um DS" e suas vantagens para o projeto.
- **5C — Seletor de perfil ("Sou Dev" / "Sou Designer" / "Sou Tech Lead") que reescreve o conteúdo**: adaptar dinamicamente textos e blocos conforme o perfil escolhido.
  - _Exemplo:_ O modo "Designer" oculta código e exibe somente orientações visuais.
  - _Viabilidade:_ `[fora do escopo do projeto]` — triplica manutenção editorial e esconde informações úteis em uma documentação open-source estática.

**Direção escolhida**: **5A** — atende tanto quem decide adotar quanto quem vai implementar, mantendo uma única fonte editorial enxuta.
**Podadas / adiadas**: **5B** (podada por sub-atender a missão educativa sobre vantagens de um DS), **5C** (podada / `[fora do escopo do projeto]` pela complexidade editorial).

---

## 5. Problema

- **Qual é a dor real hoje?** A categoria **Introdução** — primeira impressão de qualquer pessoa que abre a demo do `trama_ui` — ainda é composta por páginas placeholder estáticas, rasas e parcialmente quebradas.
- **Como o problema aparece no dia a dia?**
  - *Bem-vindo* exibe 4 cards estáticos que não navegam para lugar nenhum e não evidenciam os diferenciais reais da biblioteca (como o sistema multi-temas ou o catálogo de +50 componentes).
  - *Como usar* apresenta versão defasada (`0.1.0`), snippets com APIs inexistentes/antigas (`TrThemeProvider`, `TrThemeData`, `TrPrimaryButton`, bloco fictício no `pubspec.yaml`) e um botão "Copiar" que não copia para a área de transferência — quem tenta seguir o guia falha logo no primeiro contato.
  - *Tokens de Design* mostra 5 cards não clicáveis com frases genéricas, sem explicar o papel dos tokens num Design System nem conectar às 5 páginas detalhadas de *Fundamentos*.
  - *Princípios* lista 4 frases curtas estáticas sem comprovar como acessibilidade, consistência, performance e composição funcionam na prática em situações reais.
- **Quem sente o impacto?** Desenvolvedores Flutter que querem adotar a biblioteca (perdem tempo e confiança ao copiar código quebrado) e líderes técnicos/designers avaliando o projeto open-source (não percebem rapidamente por que o `trama_ui` resolve problemas reais de escala, consistência e marca).
- **Por que resolver agora?** O catálogo já ganhou maturidade visual com o seletor multi-temas (`seletor-multi-temas/v1`) e a padronização das páginas de componentes (`padronizacao-doc-componentes/v1`); manter uma Introdução placeholder enfraquece a porta de entrada de todo o projeto.

---

## 6. Objetivo Principal

- **Resultado esperado ao final**: Transformar as 4 páginas da categoria **Introdução** (*Bem-vindo*, *Como usar*, *Tokens de Design* e *Princípios*) em uma experiência coesa, confiável, educativa, interativa e navegável — inteiramente dentro do aplicativo de demonstração — que explique claramente o porquê de usar um Design System, comprove suas vantagens em situações reais e conduza o visitante naturalmente ao restante do catálogo.
- **Mudança de comportamento/estado esperada**:
  - Quem abre a demo entende em segundos o valor do `trama_ui` e testa ao vivo como um DS adapta identidade visual, acessibilidade e consistência sem reescrever telas.
  - Quem decide experimentar copia o setup de *Como usar* com 100% de confiança na API atual e vê o resultado funcionando na própria página.
  - Quem explora *Tokens de Design* e *Princípios* aprende com comparativos manipuláveis e navega em um clique para as páginas detalhadas de *Fundamentos* e *Componentes*.

---

## 7. Público / Usuário Envolvido

- **Persona primária**: Desenvolvedor Flutter (consumidor da biblioteca open-source) buscando entender o `trama_ui`, avaliar ergonomia e integrar o Design System no próprio app.
- **Persona secundária**: Tech Lead, Arquiteto de Front-end ou Designer de Produto avaliando se vale adotar um Design System pronto (e especificamente o `trama_ui`) para ganhar consistência, acessibilidade e suporte multi-marca em um projeto.
- **Contexto de uso**: Acesso via navegador web (demo publicada em `trama-ui-demo.web.app`) ou execução local do app `example/` em desktop e mobile, em modo claro ou escuro e em qualquer um dos 4 temas do catálogo.

---

## 8. Escopo Inicial (resultado da convergência)

Direções escolhidas na árvore de rumos que entram nesta primeira versão (escopo restrito ao aplicativo de demonstração `example/`, sem alterar a biblioteca `trama_ui`):

- [ ] **Reestruturação com papéis distintos para as 4 páginas (1A)**: substituir os placeholders atuais de *Bem-vindo*, *Como usar*, *Tokens de Design* e *Princípios* com narrativas claras, complementares e sem duplicar *Fundamentos*.
- [ ] **Página *Bem-vindo* com dupla porta de entrada e vitrine viva (1A + 2A + 3A + 5A)**: abertura com proposta de valor objetiva, CTAs imediatos (*Começar agora* e exploração do DS), cenários reais onde um DS gera vantagem (multi-marca, escala de time, apps brasileiros, acessibilidade), mini-interface real reativa aos 4 temas do catálogo e cards navegáveis para as áreas-chave.
- [ ] **Página *Como usar* atualizada, copiável e interativa (4A + 3A)**: reescrita alinhada 100% à API atual (`TrTheme.light/dark`, `TrLocalizations`, `TrButton`, `TrTextField`, customização real de tema), remoção de APIs obsoletas/fictícias, cópia funcional para área de transferência com feedback visual e prévia interativa ao vivo na "primeira tela" e na demonstração de customização de marca.
- [ ] **Página *Tokens de Design* pedagógica, interativa e conectada a *Fundamentos* (1A + 2A + 3A)**: explicação clara do papel dos tokens e da dualidade entre tokens estáticos e tokens reativos ao tema, comparativo manipulável **"Valor fixo (hardcoded) vs. Token semântico"** reagindo ao tema/modo claro-escuro, e cards navegáveis levando diretamente às 5 páginas de *Fundamentos* (*Cores*, *Tipografia*, *Espaçamento*, *Bordas*, *Sombras*).
- [ ] **Página *Princípios* provada em cenários reais (1A + 2A + 3A)**: aprofundamento dos pilares do DS (*Acessibilidade*, *Consistência*, *Performance* e *Composição* `[HIPÓTESE]` — ver dúvida aberta sobre eventual adição/ajuste de pilar) com demonstrações práticas interativas de *Faça vs. Evite* e situações reais de uso.
- [ ] **Navegação contextual em 3 níveis (3A)**: cards de resumo clicáveis, etiquetas/chips navegáveis nos exemplos reais apontando para a documentação dos componentes utilizados e navegação sequencial de "Próximo passo" no rodapé entre as 4 páginas da Introdução.
- [ ] **Compatibilidade visual completa**: todas as 4 páginas e exemplos interativos funcionando com legibilidade (contraste WCAG AA) e responsividade em desktop/mobile nos 4 temas × claro/escuro do catálogo.

> Ponto de partida para o `INTENT` / `SCOPE` — não é definitivo.

---

## 9. Fora do Escopo (podado / adiado)

Direções **explicitamente** fora desta primeira versão (com motivo):

- **Alterações na API pública da biblioteca `trama_ui`** — _decisão explícita do usuário: esta entrega atua exclusivamente no aplicativo de demonstração (`example/`), usando os recursos que a biblioteca já oferece._
- **Editor livre de temas ("Theme Studio") com color pickers/sliders e exportação (2B)** — _`[fora do escopo do projeto]` nesta entrega; já mantido fora de escopo em `seletor-multi-temas/v1` e mereceria iniciativa própria caso desejado no futuro._
- **Duplicação de tabelas/paletas completas de *Fundamentos* dentro de *Tokens de Design* (1B)** — _podado para evitar divergência de conteúdo com a seção Fundamentos._
- **Unificação das 4 páginas em 1 tela com abas (1C)** — _podado para preservar a taxonomia atual do menu lateral._
- **Tour guiado com barra de progresso persistida (3C)** — _podado por adicionar estado e complexidade desnecessária no shell._
- **Assistente gerador dinâmico de boilerplate/código (4C)** — _podado/adiado pelo custo de manutenção de templates frente a exemplos copiáveis bem escritos._
- **Seletor de perfil ("Dev / Designer / Tech Lead") que reescreve o conteúdo das páginas (5C)** — _`[fora do escopo do projeto]` pelo alto custo editorial e risco de ocultar conteúdo útil._
- **Alteração das páginas da seção *Fundamentos* ou de outros componentes do catálogo** — _fora do recorte desta entrega (as páginas de Fundamentos e Componentes são apenas destinos de navegação)._

---

## 10. Ancoramento no Projeto (guarda de escopo)

> O que foi consultado no projeto para manter o brainstorm dentro do escopo e reaproveitar o existente.

- **O que o projeto É** (`AGENTS.md`, `README.md`, `pubspec.yaml`): `trama_ui` (v`0.1.1`, Flutter / Dart `^3.11.4`) é uma biblioteca open-source de Design System para Flutter com tokens unificados (`TrTokens` + `TrTheme`), suporte a temas claro/escuro via `ThemeExtension`, localização nativa (`pt_BR` e `en`), factories brasileiras em formulários e mais de 50 componentes acessíveis, acompanhada de um aplicativo de demonstração interativo em `example/` (publicado em `trama-ui-demo.web.app`).
- **PRDs / specs existentes consultados** (`docs/specs/**/*.md`; `docs/prds/` ausente):
  - `seletor-multi-temas/v1` — **altamente complementar**: já entregou 4 temas contrastantes (*Trama Padrão*, *Corporativo*, *Orgânico*, *Editorial* — 8 combinações claro/escuro validadas em WCAG AA) com seletor no topo e persistência. Será reaproveitado diretamente nas demonstrações vivas da Introdução. Também travou que um editor livre de temas (Theme Studio) fica fora de escopo.
  - `padronizacao-doc-componentes/v1` — **adjacente / guarda de taxonomia**: padronizou as páginas de componentes em 5 abas e determinou a preservação da taxonomia atual do menu lateral (mantendo *Introdução* com os 4 itens e *Fundamentos* logo abaixo).
- **Capacidades reutilizáveis** (apenas para viabilidade):
  - **Persistência**: preferência de tema e modo claro/escuro já gerenciada globalmente pelo catálogo (`example/lib/theme/`).
  - **Autenticação / autorização**: não aplicável (documentação open-source pública).
  - **Outros módulos internos**:
    - Rotas já mapeadas em `example/lib/app_router.dart` e `example/lib/data/models/menu_model.dart` para *Introdução* (`inicio`, `como-usar`, `tokens`, `principios`), *Fundamentos* (`cores`, `tipografia`, `espacamento`, `bordas`, `sombras`) e todos os componentes do catálogo.
    - Páginas atuais de Introdução concentradas em `example/lib/pages/placeholder_pages.dart` (onde foi detectada a defasagem de *Como usar* e a ausência de cópia real).
    - Componentes de documentação já existentes no catálogo (`example/lib/presentation/widgets/documentation_widgets.dart`, `do_and_dont_widgets.dart`) e mais de 50 componentes reais do `trama_ui`.
- **Conflitos / sobreposições detectados**:
  - Sobreposição potencial entre *Introdução > Tokens de Design* e a seção *Fundamentos* (*Cores, Tipografia, Espaçamento, Bordas, Sombras*) — **resolvida pela direção 1A** (Introdução ensina o conceito/valor com demo viva e navega para Fundamentos para a referência detalhada).
  - Contradição factual atual em *Introdução > Como usar* (`placeholder_pages.dart`) em relação ao `README.md` e à API real da v`0.1.1` — **resolvida pela direção 4A**.

---

## 11. Premissas e Decisões já tomadas

**Premissas** — suposições assumidas para que a ideia faça sentido:

- `[HIPÓTESE]` Os exemplos interativos da Introdução podem acionar ou refletir o controlador de tema já existente no aplicativo de demonstração, permitindo ao visitante experimentar a troca de marca/tema sem sair da página.
- `[HIPÓTESE]` Os 4 princípios atuais (*Acessibilidade*, *Consistência*, *Performance* e *Composição*) continuam sendo os pilares oficiais do `trama_ui` (com eventual refinamento de texto/exemplos, sem obrigar criação de uma nova lista doutrinária).
- `[HIPÓTESE]` A versão exibida na página *Como usar* deve refletir a versão atual da biblioteca (`0.1.1` no `pubspec.yaml`), mantendo fácil atualização em releases futuros.
- `[HIPÓTESE]` Os textos e exemplos da Introdução permanecem em Português Brasileiro (`pt-BR`), seguindo o restante do aplicativo de demonstração.

**Decisões já tomadas (fora de negociação)**:

- Trabalhar de forma ponderada nas 4 páginas da categoria Introdução: 1 - Bem-vindo, 2 - Como usar, 3 - Tokens de Design e 4 - Princípios.
- Atuar apenas no aplicativo de demonstração (`example/`), sem alterar a API pública da biblioteca `trama_ui`.
- Preservar os 4 itens separados no menu lateral (não unificar em abas) e não duplicar o conteúdo detalhado de *Fundamentos* dentro de *Tokens de Design*.
- Incluir exemplos práticos e interativos que demonstrem o porquê de usar um Design System em situações reais e tornar os exemplos/atalhos navegáveis para o catálogo quando aplicável.

---

## 12. Riscos e Pontos de Atenção

- **Risco de produto / aceitação**: páginas introdutórias longas demais ("muro de texto") podem fazer desenvolvedores com pressa ignorarem a Introdução e pularem direto para os componentes → **mitigação**: hierarquia escaneável, blocos visuais/interativos curtos, CTAs claros no topo e navegação direta para o que o visitante procura.
- **Risco de escopo**: os exemplos interativos podem crescer até virar mini-aplicações complexas ou um Theme Studio disfarçado → **mitigação**: limitar cada página a 1-2 cenários interativos focados e reutilizar os componentes e o seletor multi-temas já existentes no app.
- **Risco técnico ou operacional**: snippets de código em *Como usar* voltarem a ficar defasados em futuras versões da biblioteca, ou exemplos interativos quebrarem contraste em algum dos 8 pares tema × claro/escuro → **mitigação**: alinhar todos os exemplos à API pública real da v`0.1.1` e validar visualmente nos 4 temas (claro e escuro) e em larguras desktop e mobile.
- **Risco de privacidade / segurança / compliance**: baixo (app de demonstração sem autenticação nem dados reais de usuários); atenção apenas para usar dados fictícios claramente identificados em exemplos de formulários (como CPF ilustrativo).

---

## 13. Dúvidas em Aberto

Perguntas objetivas a responder antes ou durante a definição de escopo:

1. `[DÚVIDA]` Na página **Princípios**, mantemos exatamente os 4 pilares atuais (*Acessibilidade*, *Consistência*, *Performance* e *Composição*) ou deseja adicionar/substituir algum pilar (por exemplo, *Tematização / Flexibilidade de Marca* ou *Pronto para o Brasil / Localização*)?
2. `[DÚVIDA]` Em **Bem-vindo** e **Tokens de Design**, os atalhos de demonstração de tema dentro da página devem **trocar o tema global do app** (mesmo efeito do seletor no topo) ou alternar **apenas dentro do cartão de prévia** (isolado), deixando o restante do app intacto?
3. `[DÚVIDA]` Em **Como usar**, faz sentido manter a seção "Estrutura de Pastas Recomendada" (que é opinativa por projeto) ou removê-la/simplificá-la para focar estritamente na integração e uso do `trama_ui`?

---

## 14. Síntese do Brainstorm

> Fecho da Tree of Thought: o que sobreviveu, o que caiu, o que ficou para depois.

- **Absorvido no escopo inicial (seção 8)**: **1A** (papéis distintos por página + ponte para *Fundamentos*), **2A** (comparativos "Com DS vs. Sem DS" + demos vivas ligadas aos 4 temas), **3A** (navegação contextual completa: cards + etiquetas clicáveis nos exemplos + próximo passo), **4A** (*Como usar* atualizado à API real + cópia funcional + prévia interativa) e **5A** (duas portas de entrada no *Bem-vindo* atendendo quem avalia e quem implementa), tudo estritamente dentro de `example/`.
- **Descartado com justificativa**: **1B** (duplicaria *Fundamentos*), **1C** (conflitaria com taxonomia do menu), **2C** (estático demais para provar valor de DS), **3B** (navegação incompleta nos exemplos), **3C** (complexidade desnecessária no shell), **4B** (onboarding estático), **5B** (ignora quem avalia o DS) e **5C** (`[fora do escopo do projeto]` — alto custo editorial).
- **Adiado para v2/v3**: **2B** (Theme Studio completo com editor livre de tokens — iniciativa separada se houver demanda) e **4C** (wizard gerador de boilerplate).
- **Provocações que mudaram o rumo**: a ancoragem revelou que *Como usar* possuía APIs quebradas/obsoletas e botão de copiar simulado, elevando a atualização e confiabilidade do guia (Ramo 4) a prioridade equivalente às demonstrações interativas; também destacou a sinergia direta com o seletor de 4 temas já existente no app.

---

## 15. Recomendação de Framework

> Sugestão informada baseada na complexidade que emergiu do brainstorm — não bloqueante.

### 15.1 Complexidade Observada

| Dimensão | Valor detectado | Confirmação |
|---|---|---|
| Amplitude — # rumos/US que sobreviveram | **3 frentes coesas** (porta de entrada + onboarding vivo + pedagogia interativa de Tokens/Princípios, distribuídas nas 4 páginas de Introdução) | confirmado |
| Personas | **dev+1** (desenvolvedor Flutter + avaliador técnico/designer em modo exploração) | confirmado |
| Novidade | **incremento** (substituição e evolução de 4 páginas placeholder já existentes em `example/`, sem alterar a biblioteca) | confirmado |
| Decisão arquitetural transversal nova? | **não** (reutiliza roteamento, seletor multi-temas, componentes e padrões de documentação já existentes) | inferido |

### 15.2 Framework Recomendado

**Escolhido**: `miniSpec`

**Justificativa**:
As dimensões decisivas são **Novidade = incremento** (evolução localizada em uma única seção do app `example/`, sem mudança na biblioteca nem decisão arquitetural nova) e **Personas = dev+1** dentro de **3 frentes coesas**. O `miniSpec` (`INTENT` → `SCOPE` → tasks) entrega exatamente o alinhamento de conteúdo, critérios de aceitação e fatiamento incremental por página sem a cerimônia excessiva de um SDD completo — mantendo coerência com as iniciativas irmãs `seletor-multi-temas/v1` e `padronizacao-doc-componentes/v1`.

### 15.3 Alternativas Consideradas

**Por que NÃO SDD**:
Não há decisão arquitetural transversal nova, não é um produto greenfield, não há novos contratos/integrações externas nem alterações na API pública da biblioteca `trama_ui`. Formalizar PRD + Tech Spec + ADRs adicionaria overhead sem ganho real para a evolução de 4 páginas de documentação no app demo.

**Por que NÃO TaskCard**:
Um TaskCard único ficaria sub-dimensionado para 4 páginas com narrativas interdependentes, cenários interativos sensíveis aos 8 pares de tema, correção completa do guia *Como usar* e navegação cruzada com o catálogo — o `SCOPE` do `miniSpec` ajuda a validar o conteúdo de cada página e fatiar a execução em tasks verificáveis.

### 15.4 Próximo Passo

```bash
/agent-spec-minispec-generate-intent docs/specs/features/reestruturacao-introducao/v1/pre-refinement.md
```

### 15.5 Quando Reconsiderar a Recomendação

- **Upgrade para SDD** se durante o refinamento emergirem:
  - Decisão de evoluir *Tokens de Design* para um editor livre de temas (Theme Studio) com exportação e persistência própria;
  - Alterações na API pública da biblioteca `trama_ui` para suportar novos componentes ou contratos de tema;
  - Introdução de internacionalização completa (ex.: troca de idioma `pt_BR`/`en`) para toda a documentação do aplicativo demo.
- **Downgrade para TaskCard** se:
  - Você decidir fatiar e executar apenas a correção pontual de uma única página (ex.: somente corrigir os snippets quebrados e o botão de copiar de *Como usar*).

---

## 16. Checklist Final

- [x] Ideia resumida em uma frase clara
- [x] **Esqueleto (seção 3)** com 5 ramos, validado com o usuário na Fase 1
- [x] **Árvore de rumos (seção 4)**: cada ramo com direções candidatas + exemplo concreto + viabilidade + direção escolhida/podada
- [x] Rumos fora do escopo do projeto marcados como `[fora do escopo do projeto]`
- [x] Problema, público, escopo inicial e fora de escopo delimitados
- [x] **Ancoramento (seção 10)** preenchido com specs/capacidades concretas
- [x] Toda inferência marcada `[HIPÓTESE]`; dúvidas listadas como perguntas objetivas
- [x] **Síntese (seção 14)** registra absorvido / descartado / adiado
- [x] **Complexidade (15.1)** preenchida
- [x] **Framework recomendado (15.2)** justificado com 2 dimensões decisivas
- [x] **Alternativas (15.3)** explicam por que NÃO o vizinho mais próximo
- [x] **Comando exato (15.4)** escrito
- [x] **Gatilhos (15.5)** de reclassificação listados
- [x] Pronto para alimentar PRD / INTENT / TaskCard

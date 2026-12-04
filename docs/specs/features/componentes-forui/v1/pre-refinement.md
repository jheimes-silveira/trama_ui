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

- **Nome da Ideia / Feature**: Incorporação dos 52 componentes do `forui` ao `trama_ui` com catálogo interativo no `example/` (`componentes-forui`)
- **Fonte da ideia**: texto livre (prompt do usuário com referência a `https://pub.dev/packages/forui` e `https://github.com/duobaseio/forui.git`)
- **Autor**: Usuário (em colaboração com Product Discovery Partner)
- **Data**: 2026-12-04
- **Versão**: v1
- **Status**: Pronto para próxima etapa
- **Relacionados**: Nenhum PRD/spec/ADR existente em `docs/` até o momento; referência visual/estrutural de documentação em `example/lib/presentation/pages/inputs/chosen_page.dart` e pasta `example/lib/presentation/pages/inputs/chosen/`

---

## 2. Ideia Resumida (uma frase)

Incorporar 52 componentes do `forui` diretamente ao Design System `trama_ui` em `lib/src/components/<componente>` com adaptação completa ao `TrTheme`/`TrTokens`/`TrIcons` e documentar cada um de forma interativa e testável no catálogo `example/` no padrão de abas do `chosen`, reorganizados nos 8 grupos do `forui` no menu lateral.

---

## 3. Esqueleto do Tema (Fase 1 — ramos da árvore)

> Os 5 rumos de alto nível que enquadram a iniciativa do ponto de vista de produto. Todos foram aprovados pelo usuário na Fase 1 para exploração completa.

| # | Ramo | Status (Fase 1) |
|---|------|-----------------|
| 1 | **Convivência com componentes já existentes** — Substituir, evoluir ou manter em paralelo os ~10 componentes já presentes no `trama_ui`. | explorar |
| 2 | **Identidade visual e fidelidade ao `forui`** — Adaptar totalmente ao `TrTheme`/`TrTokens` ou preservar visual e comportamento originais do `forui`. | explorar |
| 3 | **Estratégia de fatiamento dos 52 componentes** — Entregar em ondas priorizadas (ex.: Foundation → Form → demais) ou tratar como entrega única. | explorar |
| 4 | **Organização do showcase (`example/`) e menu lateral** — Adotar as 8 categorias do `forui` ou unificar com os grupos atuais do catálogo. | explorar |
| 5 | **Licença, atribuição e autonomia futura** — Tratar créditos da licença do `forui` e definir se os componentes evoluem independentes ou espelhando upstream. | explorar |

---

## 4. Árvore de Rumos (Fase 2 — Tree of Thought)

### Ramo 1 — Convivência com componentes já existentes no `trama_ui`

**Direções candidatas:**

- **1A — Substituição limpa pelos equivalentes do `forui` (com depreciação gradual)**: os novos componentes assumem os nomes canônicos (`TrButton`, `TrCard`, `TrScaffold`, `TrTextField`, etc.) e os antigos são substituídos ou marcados como depreciados.
  - _Exemplo:_ quem usa `TrButton` passa a contar com todas as variantes e estados trazidos do `forui` sob uma única API consistente, sem ambiguidade sobre qual botão utilizar.
  - _Viabilidade:_ requer mapear impactos nos usos atuais do `example/` e de eventuais apps consumidores do `trama_ui`.
- **1B — Evolução híbrida (enriquecer existentes + criar só os faltantes)**: mantém os ~10 componentes atuais evoluindo suas capacidades e copia do `forui` apenas os ~42 inexistentes.
  - _Exemplo:_ preserva `TrTextField` (que já possui máscaras e validação) e `TrChosen`, adicionando apenas `TrAccordion`, `TrPopover`, `TrCalendar`, `TrOtpField`, etc.
  - _Viabilidade:_ reaproveita integralmente o código já escrito em `lib/src/components/`, porém mantém APIs e estética heterogêneas entre componentes antigos e novos.
- **1C — Convivência em paralelo com nomes distintos**: mantém componentes antigos intocados e introduz os novos sob outro nome/prefixo.
  - _Exemplo:_ coexistem `TrButton` (antigo) e `TrFButton` (novo) no catálogo.
  - _Viabilidade:_ evita quebra imediata, mas cria duplicidade permanente para consumidores e contraria a convenção de prefixo único `Tr*` descrita no `README.md`.

**Direção escolhida**: **1A — Substituição limpa (unificar tudo na API portada, depreciando antigos)** — decidido com o usuário para garantir um Design System único, coeso e sem ambiguidade de API.
**Podadas / adiadas**: **1B** (podada — perpetuaria inconsistência de API/estilo entre antigos e novos) e **1C** (podada — duplicidade de componentes e quebra da convenção `Tr*`).

---

### Ramo 2 — Identidade visual e fidelidade ao `forui`

**Direções candidatas:**

- **2A — Adaptação completa à identidade `trama_ui` (`TrTheme` + `TrTokens` + `TrIcons`)**: incorpora o catálogo, ergonomia e interações do `forui`, mas toda cor, tipografia, espaçamento, raio, sombra e ícone responde ao sistema de temas do `trama_ui`.
  - _Exemplo:_ ao alternar claro/escuro ou alterar a cor primária no `TrTheme`, `TrAccordion`, `TrAlert` e `TrDialog` refletem imediatamente a identidade visual da marca sem tema paralelo.
  - _Viabilidade:_ reusa `TrTheme`, `TrTokens` e `TrIcons` já existentes no pacote; exige adaptar cada componente portado ao sistema de tokens do `trama_ui`.
- **2B — Visual fiel ao `forui` (shadcn-like), apenas renomeado para `Tr*`**: preserva a estética original do `forui` com mapeamento mínimo (claro/escuro e cor base).
  - _Exemplo:_ `TrButton` e `TrCalendar` ficam visualmente idênticos ao `forui.dev`, priorizando velocidade de cópia.
  - _Viabilidade:_ menor esforço imediato por widget, mas destoa dos componentes já existentes no `trama_ui` (como `TrDataTable` e `TrAuditTimeline`).
- **2C — Wrapper fino sobre o pacote `forui` como dependência**: adiciona `forui` no `pubspec.yaml` e expõe wrappers `Tr*` configurados com tema.
  - _Exemplo:_ `TrAlert` delega internamente para `FAlert` com estilo pré-configurado.
  - _Viabilidade:_ mais rápido para entregar, mas contraria o objetivo de possuir o código em `lib/src/components/` e cria acoplamento a breaking changes externos.

**Direção escolhida**: **2A — Adaptação completa ao `TrTheme`, `TrTokens` e `TrIcons`** — decidido com o usuário para manter coesão total com o propósito do `trama_ui`.
**Podadas / adiadas**: **2B** (podada — geraria dois sistemas visuais coexistindo) e **2C** (podada — acoplamento externo e incompatível com a decisão de copiar o código para dentro do DS).

---

### Ramo 3 — Estratégia de fatiamento dos 52 componentes

**Direções candidatas:**

- **3A — Ondas incrementais por dependência (todos os 52 no escopo, entregues por camadas)**: fatiar os 52 componentes em ondas ordenadas por dependência de primitivas, com cada onda entregando componentes prontos e testáveis no `example/`.
  - _Exemplo:_ `[HIPÓTESE]` Onda 1 entrega `Foundation` + `Layout` + `Feedback`; Onda 2 entrega `Overlay` + `Tile` + `Data Presentation`; Onda 3 entrega `Form` (17 widgets que consomem primitivas/overlays); Onda 4 entrega `Navigation` e conclusão das depreciações.
  - _Viabilidade:_ valida precocemente padrão de tema, acessibilidade e showcase na Onda 1 antes de escalar para 52 itens, reduzindo retrabalho em cascata.
- **3B — Entrega única contínua (Big Bang dos 52 componentes)**: executar todos os 52 componentes e páginas do `example/` num único bloco antes de qualquer marco de validação.
  - _Exemplo:_ uma única frente contínua percorrendo as 8 categorias até 100% de conclusão.
  - _Viabilidade:_ alto risco de inconsistência acumulada, revisões extensas e demora para obter o primeiro lote utilizável.
- **3C — Núcleo essencial na v1 (~15 componentes) e restante na v2**: entregar agora apenas os widgets de uso diário mais frequente e adiar componentes especializados (`Resizable`, `Line Calendar`, `OTP Field`, `Context Menu`, etc.).
  - _Exemplo:_ v1 cobre `Foundation`, `Button`, `TextField`, `Select`, `Dialog`, `Sheet`, `Toast`, `Card`, `Badge`, `Tabs`, `Alert`; v2 cobre o restante.
  - _Viabilidade:_ entrega rápida de um núcleo, mas deixa de fora grande parte dos 52 componentes explicitamente desejados.

**Direção escolhida**: **3A — Ondas incrementais por dependência (todos os 52 em camadas)** — decidido com o usuário para preservar os 52 componentes no roadmap com validação antecipada de qualidade e respeito às dependências entre primitivas.
**Podadas / adiadas**: **3B** (podada — risco alto de retrabalho e revisão excessiva) e **3C** (podada — cortaria componentes explicitamente requisitados pelo usuário).

---

### Ramo 4 — Organização do catálogo (`example/`) e profundidade das abas

**Direções candidatas (menu lateral e estrutura de pastas):**

- **4A — Adotar os 8 grupos do `forui` no menu e nas pastas** (`Layout`, `Form`, `Data Presentation`, `Tile`, `Navigation`, `Feedback`, `Overlay`, `Foundation`), mantendo `Theme`, `Iconography` e uma seção para componentes exclusivos do `trama_ui` (`DataTable`, `Timeline`, `PDF Viewer`, etc.).
  - _Exemplo:_ `Autocomplete` fica em `example/lib/presentation/pages/form/autocomplete_page.dart` + pasta `form/autocomplete/`, exibido sob o grupo **Form** no menu lateral.
  - _Viabilidade:_ reusa `shell_page.dart` e `app_router.dart` existentes, exigindo reorganização de rotas e itens do menu lateral.
- **4B — Preservar os grupos antigos (`Buttons`, `Inputs`, `Containers`, `Lists`) e adicionar apenas os grupos faltantes**: evita mover páginas existentes, somando `Tile`, `Overlay`, `Foundation` e `Data Presentation`.
  - _Exemplo:_ `Button` permanece em `Buttons` enquanto `Autocomplete` entra em `Inputs` ou duplica com `Form`.
  - _Viabilidade:_ menos ajuste inicial de rotas, mas cria taxonomia ambígua (`Inputs` × `Form`, `Containers` × `Layout`/`Data Presentation`).

**Direções candidatas (profundidade das abas por componente):**

- **4.1 — Padrão adaptativo completo (base fixa + abas específicas)**: toda página segue `*_page.dart` + subpasta com abas sincronizadas via URL (`?tab=`), contendo sempre `Visão Geral`, `Código` e `Acessibilidade`, além de 1–3 abas específicas para componentes mais ricos.
  - _Exemplo:_ `Divider` apresenta 3–4 abas (`Visão Geral`, `Variantes`, `Código`, `Acessibilidade`), enquanto `Autocomplete`, `Calendar` e `Select` oferecem 5–6 abas no estilo do `chosen`.
  - _Viabilidade:_ reusa `chosen_page.dart`, `documentation_widgets.dart` e `do_and_dont_widgets.dart`, garantindo qualidade uniforme sem inflar artificialmente componentes simples.
- **4.2 — Padrão enxuto inicial (2 abas: Visão Geral interativa + Código)**: mantém a estrutura de pasta do `chosen`, mas adia `Acessibilidade` e cenários avançados para ganhar velocidade.
  - _Exemplo:_ cada componente nasce com `*_overview.dart` e `*_code.dart`.
  - _Viabilidade:_ reduz esforço no `example/`, porém sacrifica documentação de acessibilidade já adotada como referência no projeto.

**Direção escolhida**: **4A + 4.1** — reorganizar menu/pastas nos 8 grupos do `forui` (mantendo `Theme`, `Iconography` e seção para componentes exclusivos do `trama_ui`) com abas adaptativas completas em cada página.
**Podadas / adiadas**: **4B** (podada — sobreposição confusa entre grupos antigos e novos) e **4.2** (podada — perda do padrão de acessibilidade já praticado em `chosen` e `input`).

---

### Ramo 5 — Licença, atribuição e autonomia de evolução

**Direções candidatas:**

- **5A — Fork independente com atribuição formal**: registra formalmente créditos e licença de origem do `forui` e evolui os componentes livremente conforme as necessidades do `trama_ui`.
  - _Exemplo:_ customizações específicas de produto (como formatação pt-BR no `TrDateField` ou comportamentos corporativos) são aplicadas livremente sem depender do ritmo do repositório original.
  - _Viabilidade:_ governança simples, sem travas externas, alinhada à posse total do código em `lib/src/components/`.
- **5B — Espelho sincronizado com upstream do `forui`**: busca manter paridade estrutural e de API para importar releases futuras do `forui`.
  - _Exemplo:_ a cada nova versão do `forui`, realiza-se port contínuo de diffs para o `trama_ui`.
  - _Viabilidade:_ alto custo de manutenção contínua e limitação para adaptações próprias de produto.

**Direção escolhida**: **5A — Fork independente com atribuição formal ao `forui`** — decidido com o usuário para garantir autonomia completa de evolução respeitando os direitos da licença original.
**Podadas / adiadas**: **5B** (podada — custo alto de sincronização contínua e restrição à evolução própria do DS).

---

## 5. Problema

- **Qual é a dor real hoje?** O `trama_ui` ainda não cobre um conjunto completo e padronizado de componentes fundamentais de interface (formulários avançados, overlays, tiles, calendários, navegação, primitivas de foco/portal/tappable), limitando a velocidade e a consistência na construção de telas Flutter. `[HIPÓTESE]` Inferido a partir da lista de 52 componentes ausentes ou parciais em `lib/src/components/`.
- **Como o problema aparece no dia a dia?** `[HIPÓTESE]` Desenvolvedores precisam recorrer a widgets crus do Material/Cupertino ou bibliotecas terceiras avulsas para dialogs, popovers, selects, pickers, accordions e breadcrumbs, gerando divergência visual e de acessibilidade entre telas.
- **Quem sente o impacto?** Desenvolvedores que consomem o `trama_ui`, mantenedores do Design System e `[HIPÓTESE]` designers/QA que validam consistência visual e interações no catálogo `example/`.
- **Por que resolver agora?** O `trama_ui` está na versão `0.1.0` — momento ideal para consolidar a biblioteca completa de componentes e unificar APIs antes que um número maior de aplicações fique acoplado aos ~10 componentes antigos. `[HIPÓTESE]` Baseado na versão `0.1.0` em `pubspec.yaml`.

---

## 6. Objetivo Principal

- **Qual é o resultado esperado ao final?** O `trama_ui` disponibiliza todos os 52 componentes listados do `forui` como cidadãos de primeira classe em `lib/src/components/<componente>`, totalmente integrados ao `TrTheme`/`TrTokens`/`TrIcons`, substituindo de forma limpa os ~10 componentes conflitantes e acompanhados de 52 páginas interativas e testáveis no `example/` organizadas nos 8 grupos do `forui`.
- **Qual mudança de comportamento/estado deve acontecer?** Qualquer desenvolvedor ou designer consegue navegar pelo menu lateral do `example/` por categoria (`Layout`, `Form`, `Data Presentation`, `Tile`, `Navigation`, `Feedback`, `Overlay`, `Foundation`), testar variantes, inspecionar código pronto e validar acessibilidade de cada um dos 52 componentes sob uma única linguagem visual (`trama_ui`).

---

## 7. Público / Usuário Envolvido

- **Persona primária**: Desenvolvedores Flutter que constroem aplicações consumindo o `trama_ui` e consultam o catálogo `example/` para descobrir, testar e copiar exemplos de uso.
- **Persona secundária**: `[HIPÓTESE]` Designers de produto e QA que utilizam o showcase `example/` para homologar tokens, tema claro/escuro, estados visuais e acessibilidade; e mantenedores da biblioteca `trama_ui`.
- **Contexto de uso**: Aplicações Flutter (mobile/web/desktop — `[HIPÓTESE]` considerando suporte responsivo e `shell_page.dart` web/desktop do `example/`) utilizando `TrTheme.light()` e `TrTheme.dark()`.

---

## 8. Escopo Inicial (resultado da convergência)

Direções escolhidas na árvore de rumos que compõem o escopo completo da iniciativa (executado em ondas incrementais):

- [ ] **Catálogo completo de 52 componentes portados do `forui`** em `lib/src/components/<nome_componente>`, organizados nas 8 categorias:
  - **Foundation (4)**: Collapsible, Focused Outline, Portal, Tappable
  - **Layout (3)**: Divider, Resizable, Scaffold
  - **Feedback (2)**: Alert, Progress
  - **Overlay (8)**: Context Menu, Dialog, Sheet, Persistent Sheet, Popover, Popover Menu, Tooltip, Toast/Sonner
  - **Tile (4)**: Tile, Tile Group, Select Tile Group, Select Menu Tile
  - **Data Presentation (8)**: Accordion, Avatar, Badge, Calendar, Card, Item, Item Group, Line Calendar
  - **Form (17)**: Autocomplete, Button, Checkbox, Date Field, Label, Picker, Radio, Multi-select, OTP Field, Select, Select Group, Slider, Switch, Text Field, Text Form Field, Time Field, Time Picker
  - **Navigation (6)**: Bottom Navigation Bar, Breadcrumb, Header, Pagination, Sidebar, Tabs
- [ ] **Substituição limpa com depreciação gradual (1A)** dos ~10 componentes existentes com sobreposição (`TrButton`, `TrCard`, `TrScaffold`, `TrTextField`, `TrChosen`, `TrSelectionGroup`, `TrBottomNavigationBar`, `pagination`, `side_menu`, `top_snackbar` e avaliação de `TrAppBar` frente a `Header`).
- [ ] **Adaptação completa ao `trama_ui` (2A)**: todos os 52 componentes consomem `TrTheme`, `TrTokens` e `TrIcons`, suportando tema claro e escuro.
- [ ] **Entrega em ondas incrementais por dependência (3A)**: sequenciamento em ondas onde a camada `Foundation` e primitivas base precedem overlays, tiles e formulários compostos.
- [ ] **Catálogo interativo no `example/` reorganizado (4A + 4.1)**:
  - Reorganização do menu lateral e das pastas de `example/lib/presentation/pages/` nos 8 grupos do `forui`, preservando `Theme`, `Iconography` e uma seção para componentes exclusivos do `trama_ui`.
  - Criação de página testável no padrão `*_page.dart` + subpasta com abas na URL (`?tab=`, referência `chosen`) para cada um dos 52 componentes, sempre com `Visão Geral`, `Código`, `Acessibilidade` e abas específicas conforme a riqueza do widget.
- [ ] **Atribuição formal e autonomia (5A)**: inclusão de crédito/licença de origem do `forui` (ex.: `NOTICE`/documentação) tratando os componentes como fork independente do `trama_ui`.

> Ponto de partida para o PRD — não é definitivo.

---

## 9. Fora do Escopo (podado / adiado)

Direções **explicitamente** fora desta iniciativa:

- **Wrapper fino sobre dependência `forui` no `pubspec.yaml` (2C)** — podado porque o objetivo é possuir o código em `lib/src/components/` sem acoplamento externo.
- **Manter estética visual original do `forui` desacoplada do `TrTheme` (2B)** — podado para evitar dois sistemas visuais concorrentes dentro do `trama_ui`.
- **Convivência permanente de APIs duplicadas em paralelo (1C)** — podado para manter prefixo único `Tr*` e evitar ambiguidade para consumidores.
- **Evolução híbrida preservando os ~10 componentes antigos sem unificação (1B)** — podado em favor da substituição limpa com depreciação gradual.
- **Sincronização contínua com upstream do `forui` (5B)** — podado em favor de fork independente com atribuição formal.
- **Preservar os grupos legados `Buttons`/`Inputs`/`Containers`/`Lists` duplicados com os 8 grupos do `forui` (4B)** — podado para evitar taxonomia confusa no menu lateral.
- **Documentação enxuta sem aba de Acessibilidade no `example/` (4.2)** — podado para manter o padrão de qualidade do `chosen`.
- **Portar componentes do `forui` fora da lista dos 52 especificados** — `[fora do escopo do projeto]` para esta iniciativa; novos widgets do `forui` podem ser avaliados em iniciativas futuras.

---

## 10. Ancoramento no Projeto (guarda de escopo)

- **O que o projeto É** (`AGENTS.md`, `README.md`, `pubspec.yaml`): `trama_ui` (`v0.1.0`) é uma biblioteca Flutter/Dart (`sdk: ^3.11.4`) de Design System que entrelaça tokens (`TrTokens`), tema dinâmico (`TrTheme.of(context)` com `ThemeExtension` claro/escuro), iconografia própria (`TrIcons`/`TrIcon`) e componentes com prefixo `Tr` em `lib/src/components/`, acompanhada de um app showcase em `example/` com roteamento `go_router`.
- **PRDs / specs existentes consultados** (`/docs/specs/**/*.md` + `/docs/prds/**/*.md`):
  - Nenhum encontrado (`docs/` ainda não existe no repositório). Sem risco de duplicação com specs anteriores.
- **Capacidades reutilizáveis** (apenas para viabilidade):
  - **Persistência**: N/A (biblioteca puramente de UI).
  - **Autenticação / autorização**: N/A (biblioteca puramente de UI).
  - **Outros módulos internos**:
    - `lib/src/tokens/` (`TrTokens`, `TrColors`, `TrSpacing`, `TrBorderRadius`, `TrTypography`, `TrShadows`, `TrBreakpoints`)
    - `lib/src/theme/` (`TrTheme`, `TrProvider`)
    - `lib/src/iconography/` (`TrIcon`, `TrIcons`, `TrIconButton`, `TrIconData`)
    - `example/lib/presentation/widgets/` (`documentation_widgets.dart`, `do_and_dont_widgets.dart`)
    - `example/lib/presentation/pages/inputs/chosen_page.dart` e `chosen/` (padrão de abas sincronizadas via query param `?tab=` no `go_router`)
    - `example/lib/shell_page.dart` e `example/lib/app_router.dart` (estrutura do menu lateral e rotas do catálogo)
- **Conflitos / sobreposições detectados**:
  - ~10 componentes já presentes em `lib/src/components/` sobrepõem-se diretamente à lista do `forui`: `tr_scaffold.dart` (Scaffold), `tr_button.dart` (Button), `text_field/` (Text Field / Text Form Field), `tr_chosen.dart` e `tr_selection_group.dart` (Select / Multi-select / Select Group), `tr_card.dart` (Card), `tr_bottom_navigation_bar.dart` (Bottom Navigation Bar), `pagination/` (Pagination), `side_menu/` (Sidebar), `top_snackbar/` (Toast/Sonner) e adjacência entre `tr_app_bar.dart` e `Header`. Todos tratados via direção **1A** (substituição limpa com depreciação gradual).
  - Componentes exclusivos de domínio do `trama_ui` (`data_table`, `document_viewer`, `pdf_viewer`, `product_description_webview`, `timeline`, `tr_audit_timeline`, `tr_product_card`, `tr_carousel_slider`, `tr_file_picker`, etc.) não colidem e permanecem preservados.

---

## 11. Premissas e Decisões já tomadas

**Premissas** — suposições assumidas para que a ideia faça sentido:

- `[HIPÓTESE]` O repositório `https://github.com/duobaseio/forui.git` utiliza licença permissiva (ex.: MIT) compatível com cópia e modificação mediante preservação do aviso de licença e copyright.
- `[HIPÓTESE]` O `trama_ui` (`v0.1.0`) possui poucos ou nenhum consumidor externo travado em produção, permitindo a estratégia de substituição limpa com depreciação gradual sem bloqueio de negócio.
- `[HIPÓTESE]` Os componentes do `forui` serão portados em código Dart puro usando os recursos já presentes no Flutter SDK e `trama_ui`, sem exigir pacotes terceiros incompatíveis com o `sdk: ^3.11.4`.
- `[HIPÓTESE]` Funcionalidades específicas já existentes em alguns componentes substituídos (ex.: máscaras de entrada do `TrTextField` atual) precisam ser avaliadas antes da remoção definitiva para evitar perda de valor já entregue.

**Decisões já tomadas (fora de negociação)**:

- Copiar os 52 componentes listados do repositório `https://github.com/duobaseio/forui.git` para dentro da biblioteca em `lib/src/components/{{name_component}}`.
- Criar uma referência testável em `example/` para cada um dos 52 componentes seguindo o padrão de abas e subpasta de `example/lib/presentation/pages/inputs/chosen`.
- Manter cada componente organizado em seu devido grupo no menu lateral e nas pastas do `example/` conforme as 8 categorias do `forui` (`Layout`, `Form`, `Data Presentation`, `Tile`, `Navigation`, `Feedback`, `Overlay`, `Foundation`).
- Adotar substituição limpa para os ~10 componentes já existentes com sobreposição, unificando na nova API e depreciando os antigos.
- Adaptar completamente os componentes portados ao `TrTheme`, `TrTokens` e `TrIcons` do `trama_ui`.
- Tratar os componentes copiados como fork independente com atribuição formal ao `forui`, sem obrigação de sincronismo futuro com upstream.
- Executar a entrega em ondas incrementais por dependência cobrindo todos os 52 componentes.
- Utilizar padrão de abas adaptativas completas no `example/` (sempre com `Visão Geral`, `Código` e `Acessibilidade`, mais abas específicas conforme a complexidade do componente).

---

## 12. Riscos e Pontos de Atenção

- **Risco de produto / aceitação**: quebra ou regressão de funcionalidades específicas já presentes em componentes antigos (ex.: máscaras de CPF/telefone no `TrTextField` ou filtros/grupos do `TrChosen`) ao substituir pelos equivalentes do `forui` → mitigação: inventariar capacidades exclusivas dos ~10 componentes antigos antes de depreciá-los e decidir o que incorporar na nova API.
- **Risco de escopo**: 52 componentes + 52 páginas ricas em abas no `example/` formam um escopo muito amplo, sujeito a fadiga ou queda de qualidade nos últimos lotes → mitigação: entrega em ondas incrementais com definição clara de "pronto" por onda e validação da Onda 1 como molde.
- **Risco técnico ou operacional**: componentes do `forui` possuem dependências cruzadas fortes (ex.: `Foundation` → `Overlay` → `Form`) e podem depender de utilitários/localização internos do próprio `forui` (`sugar`, `intl`, etc.) → mitigação: mapear grafo de dependências na etapa de Tech Spec/PRD e iniciar sempre pela onda `Foundation`.
- **Risco de privacidade / segurança / compliance**: cópia de código open-source sem cumprir integralmente os termos da licença do `forui` → mitigação: conferir o arquivo `LICENSE` exato do commit utilizado no repositório `duobaseio/forui` e manter arquivo `NOTICE`/créditos conforme exigido.

---

## 13. Dúvidas em Aberto

Perguntas objetivas a responder antes (ou na abertura) da próxima etapa:

1. `[DÚVIDA]` **Snapshot de referência do `forui`**: qual tag/versão ou commit específico de `https://github.com/duobaseio/forui.git` deve ser fixado como fonte da cópia (e confirmação exata do arquivo `LICENSE` nesse commit)?
2. `[DÚVIDA]` **Política de depreciação dos ~10 componentes existentes**: já existem apps em produção consumindo `trama_ui` que exijam manter os componentes antigos com `@Deprecated` por um ciclo, ou eles podem ser substituídos diretamente durante as ondas? E capacidades extras atuais (como máscaras do `TrTextField`) devem ser preservadas na nova versão?
3. `[DÚVIDA]` **Casa dos componentes exclusivos do `trama_ui` no menu lateral**: após reorganizar o menu do `example/` nos 8 grupos do `forui`, os componentes exclusivos atuais (`DataTable`, `Timeline`, `PDF Viewer`, `Carousel`, `Skeleton`, `Empty State`, etc.) devem ser distribuídos dentro dos 8 grupos ou agrupados numa seção própria (ex.: `Avançados` / `Domínio`)?

---

## 14. Síntese do Brainstorm

- **Absorvido no escopo inicial (seção 8)**: **1A** (substituição limpa com depreciação gradual), **2A** (adaptação completa ao `TrTheme`/`TrTokens`/`TrIcons`), **3A** (ondas incrementais por dependência cobrindo os 52 componentes), **4A + 4.1** (reorganização do menu/pastas nos 8 grupos do `forui` + abas adaptativas completas com Visão Geral, Código, Acessibilidade e específicas) e **5A** (fork independente com atribuição formal).
- **Descartado com justificativa**: **1B** (híbrido manteria APIs inconsistentes), **1C** (paralelo duplicaria componentes e quebraria convenção `Tr*`), **2B** (visual `forui` sem `TrTheme` criaria dois sistemas visuais), **2C** (wrapper sobre `forui` geraria acoplamento externo), **3B** (Big Bang elevaria risco de retrabalho), **3C** (recorte para 15 widgets deixaria de fora parte da lista desejada), **4B** (grupos antigos + novos causariam ambiguidade), **4.2** (padrão enxuto perderia documentação de acessibilidade) e **5B** (espelho sincronizado engessaria evolução própria).
- **Adiado para v2/v3**: eventuais novos componentes do `forui` fora da lista dos 52 e `[HIPÓTESE]` remoção definitiva dos símbolos marcados `@Deprecated` (caso seja definido período de transição).
- **Provocações que ajudaram a firmar o rumo**: a provocação sobre usar wrapper do pacote `forui` (2C) confirmou o valor de possuir o código adaptado ao `TrTheme`; a provocação de 1/10 do tempo (3C) reforçou a escolha por manter os 52 componentes porém fatiados em ondas incrementais (3A).

---

## 15. Recomendação de Framework

### 15.1 Complexidade Observada

| Dimensão | Valor detectado | Confirmação |
|---|---|---|
| Amplitude — # rumos/US que sobreviveram | `4+` (5 rumos convergidos, 52 componentes em 8 grupos, 4 ondas, substituição de ~10 widgets e reorganização do `example/`) | confirmado |
| Personas | `múltiplas personas` (devs consumidores do DS, mantenedores, designers/QA via `example/` e usuários finais via acessibilidade) | inferido |
| Novidade | `incremento` de porte estrutural (introdução da camada `Foundation` e expansão massiva do catálogo) | confirmado |
| Decisão arquitetural transversal nova? | `sim` (padrão de estilização/integração dos 52 widgets ao `TrTheme`, camada `Foundation` transversal e política de depreciação dos ~10 componentes existentes) | inferido |

### 15.2 Framework Recomendado

**Escolhido**: `SDD`

**Justificativa**: **Amplitude (`4+` rumos / 52 componentes em ondas)** combinada com **decisão arquitetural transversal nova (`sim`)** e **múltiplas personas** justificam o fluxo completo de SDD (PRD → Tech Spec → Task Plan por onda). Sem a formalização de PRD, ADRs e Tech Spec antes da implementação, há alto risco de deriva de API, tema e estrutura entre as ondas e entre os 52 componentes.

### 15.3 Alternativas Consideradas

**Por que NÃO `miniSpec`** (vizinho mais próximo): `miniSpec` é dimensionado para `2-3` rumos sem decisões arquiteturais transversais novas; aqui temos 52 componentes dependentes entre si, introdução da camada `Foundation`, substituição de ~10 APIs existentes e reorganização do catálogo `example/` — o que exige ADRs, contrato de tema/estilização explícito e um plano de tasks particionado em ondas.

**Por que NÃO `TaskCard`** (vizinho mais distante): `TaskCard` atende ajustes pontuais de `0-1` rumo em escopo reduzido; seria completamente insuficiente para coordenar múltiplas ondas, dependências entre primitivas e rastreabilidade de 52 componentes + 52 páginas de documentação.

### 15.4 Próximo Passo

Registre primeiro as decisões arquiteturais transversais via ADR e, em seguida, gere o PRD da iniciativa:

```bash
# 1. Registrar decisões arquiteturais transversais (recomendado antes do PRD/Tech Spec):
/agent-spec-adr-create "integracao-componentes-forui-trtheme-e-camada-foundation"
/agent-spec-adr-create "estrategia-depreciacao-e-substituicao-componentes-legados"

# 2. Gerar o PRD consolidado a partir deste pré-refinamento:
/agent-spec-sdd-generate-prd "docs/specs/features/componentes-forui/v1/pre-refinement.md"
```

### 15.5 Quando Reconsiderar a Recomendação

- **Upgrade** se durante a execução emergirem: (já estamos no framework mais completo — SDD; caso cresça ainda mais, considerar quebrar em PRDs independentes por onda, ex.: `componentes-forui-onda-1-foundation`, `componentes-forui-onda-2-overlay-data`, `componentes-forui-onda-3-form`, `componentes-forui-onda-4-navigation`).
- **Downgrade** para `miniSpec` se: você decidir testar primeiro apenas 1 onda pequena isolada (ex.: somente os 4 componentes de `Foundation` como piloto) sem reestruturar ainda o menu inteiro nem depreciar os ~10 componentes antigos.
- **Downgrade** para `TaskCard` se: o escopo for reduzido a portar 1 único componente isolado seguindo um padrão já estabelecido em ADR prévia.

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
- [x] **Framework recomendado (15.2)** justificado com 2+ dimensões decisivas
- [x] **Alternativas (15.3)** explicam por que NÃO o vizinho mais próximo
- [x] **Comando exato (15.4)** escrito (+ `/agent-spec-adr-create` antes por haver decisão arquitetural transversal nova)
- [x] **Gatilhos (15.5)** de reclassificação listados
- [x] Pronto para alimentar PRD / INTENT / TaskCard

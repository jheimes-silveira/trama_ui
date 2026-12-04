# PRD -- Product Requirements Document (O QUE / POR QUÊ)

## 1. Metadados
- **Nome da Feature/Projeto**: Expansão do Catálogo do Design System Trama UI (52 Componentes e Documentação Interativa)
- **Responsável/Autor**: Product Owner / Mantenedor do Trama UI
- **Data**: 2026-12-04
- **Versão**: v1
- **Status**: Aprovado
- **Relacionados**: Pré-refinamento aprovado (`docs/specs/features/componentes-forui/v1/pre-refinement.md`)

---

## 2. Contexto & Motivação
- **Qual problema ou dor existe hoje?** O Design System Trama UI ainda não dispõe de um catálogo amplo e padronizado de elementos essenciais de interface — abrangendo primitivas de interação, estruturas de layout, formulários completos, apresentação de dados, blocos listáveis, navegação, feedback e sobreposições. Isso limita a autonomia de quem constrói interfaces sobre o Design System.
- **Como funciona atualmente?** O catálogo conta com um conjunto reduzido de componentes já construídos (incluindo ~10 itens que cobrem parcialmente necessidades básicas como botão, cartão, estrutura de tela, campo de texto, seletores, barra inferior, paginação, menu lateral e notificação), organizados sob agrupamentos legados no catálogo de documentação. Para o restante dos elementos de interface, consumidores ficam sem referência oficial padronizada no Trama UI.
- **Por que isso precisa ser resolvido agora?** O Trama UI encontra-se em estágio inicial de maturidade, momento estratégico para consolidar um catálogo completo e unificado sob uma única linguagem visual antes que um volume maior de produtos fique acoplado aos componentes legados.
- **Quem sofre o impacto do problema?** Desenvolvedores que consomem o Design System no dia a dia, mantenedores da biblioteca e avaliadores (designers e qualidade) que utilizam o catálogo interativo para validar consistência visual e acessibilidade.

---

## 3. Objetivo da Feature
- **O que se deseja alcançar?** Incorporar 52 componentes essenciais (inspirados em um catálogo de referência externo de código aberto) diretamente ao Design System Trama UI, integralmente adaptados à sua identidade visual (temas claro e escuro, tokens e iconografia), acompanhados de páginas interativas e testáveis no catálogo de documentação organizadas em 8 categorias temáticas.
- **Qual mudança de comportamento esta feature deve gerar?** Consumidores e avaliadores passam a encontrar, testar, validar acessibilidade e consultar exemplos prontos de todos os 52 componentes em um único catálogo coerente, sem recorrer a elementos visuais desconectados da identidade do Trama UI e com transição segura para os ~10 componentes substituídos.
- **Qual o resultado final esperado do ponto de vista do usuário?** Um Design System completo, autônomo e navegável, onde 100% dos 52 componentes funcionam em tema claro e escuro e possuem documentação interativa validada no catálogo.

---

## 4. Escopo

### 4.1 O que está incluído (dentro do O QUE)
- [ ] Incorporação integral e autônoma dos **52 componentes** distribuídos nas **8 categorias temáticas**:
  - **Foundation (4)**: Collapsible, Focused Outline, Portal, Tappable.
  - **Layout (3)**: Divider, Resizable, Scaffold.
  - **Feedback (2)**: Alert, Progress.
  - **Overlay (8)**: Context Menu, Dialog, Sheet, Persistent Sheet, Popover, Popover Menu, Tooltip, Toast/Sonner.
  - **Tile (4)**: Tile, Tile Group, Select Tile Group, Select Menu Tile.
  - **Data Presentation (8)**: Accordion, Avatar, Badge, Calendar, Card, Item, Item Group, Line Calendar.
  - **Form (17)**: Autocomplete, Button, Checkbox, Date Field, Label, Picker, Radio, Multi-select, OTP Field, Select, Select Group, Slider, Switch, Text Field, Text Form Field, Time Field, Time Picker.
  - **Navigation (6)**: Bottom Navigation Bar, Breadcrumb, Header, Pagination, Sidebar, Tabs.
- [ ] Adaptação completa dos 52 componentes ao sistema unificado de identidade visual do Trama UI (cores, tipografia, espaçamento, raios de borda, sombras, iconografia e alternância entre tema claro e tema escuro).
- [ ] Substituição limpa dos ~10 componentes legados com sobreposição direta, mantendo período de transição com marcação formal de descontinuado e preservando nos novos equivalentes os recursos extras úteis já entregues (como máscaras de entrada em campos de texto e busca/agrupamentos em seletores).
- [ ] Reorganização do menu lateral do catálogo interativo nos 8 grupos temáticos acima, preservando as seções de `Tema`, `Iconografia` e `Exemplos`, distribuindo componentes exclusivos já existentes nos 8 grupos quando houver encaixe natural (ex.: esqueleto de carregamento e estado vazio em `Feedback`) e reunindo componentes específicos de negócio na nova seção `Especializados`.
- [ ] Criação de página interativa e testável no catálogo para cada um dos 52 componentes, seguindo o modelo de referência documental por abas já praticado no catálogo, com abas adaptadas à riqueza do componente (sempre incluindo `Visão Geral` interativa, exemplos de uso/código e `Acessibilidade`, além de abas específicas quando aplicável).
- [ ] Entrega estruturada em 4 ondas incrementais ordenadas por dependência entre categorias.
- [ ] Inclusão de atribuição formal à licença da fonte externa de referência, assegurando independência evolutiva do Trama UI.

### 4.2 O que está explicitamente fora do escopo
- [ ] Utilização da biblioteca de referência externa como dependência direta em tempo de execução (o código dos componentes pertence integralmente ao Trama UI).
- [ ] Preservação da estética visual original da fonte externa desconectada do sistema de temas e tokens do Trama UI.
- [ ] Convivência definitiva de APIs duplicadas em paralelo (mantém-se apenas o período temporário de transição com marcação de descontinuado).
- [ ] Sincronização contínua ou obrigatória com versões futuras da fonte externa após a incorporação.
- [ ] Manutenção simultânea dos agrupamentos legados do menu lateral que conflitam com os 8 grupos temáticos.
- [ ] Versão simplificada do catálogo sem documentação de acessibilidade.
- [ ] Incorporação de componentes extras da fonte externa fora da lista dos 52 especificados.

---

## 5. Usuários & Personas
- **Quem é o usuário principal?** Desenvolvedor consumidor do Design System Trama UI, responsável por montar interfaces de produtos usando componentes padronizados e consultar o catálogo interativo para descobrir variantes, testar comportamentos e copiar exemplos de uso.
- **Usuários secundários:**
  - **Mantenedor do Trama UI**: conduz a entrega em ondas, garante a coerência visual/documental dos 52 componentes, gerencia a transição dos legados e assegura conformidade de licença.
  - **Designer / Avaliador de Qualidade**: navega pelo catálogo interativo para homologar aparência em tema claro e escuro, interações, estados e diretrizes de acessibilidade.
- **Qual é seu objetivo ao usar essa feature?** Construir e validar interfaces consistentes usando um catálogo completo, confiável e bem documentado, sem improvisar componentes fora do Design System.
- **Quais dores/dificuldades essa feature resolve pra ele?** Elimina lacunas de componentes essenciais, centraliza a descoberta e o teste em um catálogo organizado por categorias claras e evita rupturas bruscas na evolução dos componentes legados.

### 5.1 Histórias de Usuário (User Stories)
- **US-01**: Como desenvolvedor consumidor do Trama UI, quero dispor de todos os 52 componentes previstos nas 8 categorias temáticas para construir interfaces completas sem recorrer a elementos visuais fora do Design System.
- **US-02**: Como desenvolvedor consumidor do Trama UI, quero que cada um dos 52 componentes responda automaticamente à identidade visual e aos temas claro e escuro do Design System para garantir consistência estética em toda a aplicação.
- **US-03**: Como desenvolvedor consumidor de versões anteriores do Trama UI, quero contar com um período de transição com sinalização clara nos ~10 componentes substituídos e a preservação dos seus recursos extras úteis (como máscaras de entrada e seleção agrupada/buscável) nos equivalentes novos para migrar minhas interfaces sem quebra nem perda de funcionalidade.
- **US-04**: Como desenvolvedor ou avaliador consultando o catálogo interativo, quero navegar por um menu lateral organizado nas 8 categorias temáticas (além de Tema, Iconografia, Especializados e Exemplos) para localizar rapidamente qualquer componente novo ou existente.
- **US-05**: Como desenvolvedor ou avaliador consultando o catálogo interativo, quero explorar cada um dos 52 componentes em uma página estruturada por abas adaptadas à sua complexidade (sempre contendo Visão Geral interativa, exemplos de uso/código e Acessibilidade, além de abas específicas quando aplicável) para testar comportamentos e aplicar o componente corretamente.
- **US-06**: Como designer ou avaliador de qualidade, quero alternar entre tema claro e escuro e testar variantes, estados e orientações de acessibilidade de cada componente diretamente no catálogo interativo para homologar a entrega antes do uso em produção.
- **US-07**: Como mantenedor do Trama UI, quero entregar e validar os 52 componentes em 4 ondas incrementais ordenadas por dependência para assegurar qualidade uniforme desde as primitivas base até os formulários e navegação.
- **US-08**: Como mantenedor do Trama UI, quero que os componentes incorporados contenham atribuição formal à licença da fonte de referência e total autonomia evolutiva para evoluir o Design System de forma independente e em conformidade legal.

---

## 6. Regras de Negócio (alto nível)

- **RN-01** -- Integralidade e categorização do catálogo: os 52 componentes definidos no escopo são obrigatórios e pertencem estritamente às 8 categorias temáticas (`Foundation`, `Layout`, `Feedback`, `Overlay`, `Tile`, `Data Presentation`, `Form`, `Navigation`), seguindo a convenção de nomenclatura do Trama UI.
- **RN-02** -- Fidelidade exclusiva à identidade visual do Trama UI: todos os 52 componentes devem utilizar exclusivamente os tokens, iconografia e sistema de temas claro/escuro do Trama UI, sendo proibida a existência de um sistema visual paralelo.
- **RN-03** -- Transição segura e preservação de valor nos componentes substituídos: os ~10 componentes legados com sobreposição direta à nova lista entram em período de transição com sinalização formal de descontinuado e indicação do substituto; recursos extras úteis já entregues por eles (como máscaras de entrada em campos de texto e filtros/agrupamentos em seletores) devem ser preservados nos novos equivalentes.
- **RN-04** -- Taxonomia unificada do menu lateral do catálogo: o catálogo organiza os componentes nas 8 categorias temáticas além de `Tema`, `Iconografia` e `Exemplos`; componentes exclusivos pré-existentes no Trama UI são distribuídos nas 8 categorias quando possuírem encaixe semântico natural (ex.: esqueleto de carregamento e estado vazio em `Feedback`) e reunidos na seção `Especializados` quando forem específicos de negócio.
- **RN-05** -- Paridade documental obrigatória: nenhum componente é considerado concluído sem sua página interativa no catálogo, estruturada em abas navegáveis com cobertura obrigatória de `Visão Geral` interativa, exemplos de uso/código e `Acessibilidade`, complementadas por abas específicas proporcionais à complexidade do componente.
- **RN-06** -- Ordem de dependência entre ondas: a entrega ocorre em 4 ondas sequenciais — Onda 1 (`Foundation`, `Layout`, `Feedback`), Onda 2 (`Overlay`, `Tile`, `Data Presentation`), Onda 3 (`Form`) e Onda 4 (`Navigation` e consolidação da transição dos legados) — garantindo que primitivas fundamentais sejam validadas antes de componentes compostos.
- **RN-07** -- Autonomia evolutiva e conformidade de licença: a cópia constitui um derivado independente mantido dentro do Trama UI, livre para evoluir segundo necessidades próprias do produto, desde que preserve os créditos e avisos exigidos pela licença de origem.
- **RN-08** -- Delimitação de escopo: itens da fonte externa que não constem na lista fechada dos 52 componentes permanecem fora desta versão.

---

## 7. Fluxo Comportamental (não técnico)

### 7.1 Fluxo Principal
1. O usuário (desenvolvedor, designer ou avaliador) abre o catálogo interativo de documentação do Trama UI.
2. O catálogo exibe o menu lateral organizado nas seções de fundamentos (`Tema`, `Iconografia`), nas 8 categorias de componentes (`Foundation`, `Layout`, `Feedback`, `Overlay`, `Tile`, `Data Presentation`, `Form`, `Navigation`), em `Especializados` e em `Exemplos`.
3. O usuário expande uma categoria (por exemplo, `Form`) e seleciona um componente (por exemplo, `Autocomplete`).
4. O catálogo apresenta a página do componente com barra de abas adaptada à sua complexidade (`Visão Geral`, abas específicas de cenários/variantes quando aplicável, `Código` e `Acessibilidade`), iniciando na `Visão Geral`.
5. O usuário interage com os exemplos ao vivo do componente, testa estados e alterna entre tema claro e tema escuro no cabeçalho do catálogo para verificar a adaptação visual.
6. O usuário navega para as demais abas para explorar variações, copiar exemplos de uso prontos e consultar as recomendações de acessibilidade.
7. Ao adotar o componente em sua própria aplicação com o tema do Trama UI configurado, o desenvolvedor obtém o mesmo comportamento e identidade visual observados no catálogo.

### 7.2 Fluxos Alternativos
- **Acesso direto a uma aba específica**: quando o usuário compartilha ou acessa diretamente uma referência para determinada aba de um componente (por exemplo, a aba de `Acessibilidade` ou `Código`), o catálogo abre diretamente na aba solicitada.
- **Uso de componente legado em transição**: caso um consumidor ainda referencie um dos ~10 componentes substituídos durante o período de transição, o componente legado continua funcionando normalmente enquanto exibe aviso formal de descontinuidade orientando a migração para o substituto.
- **Consulta a componente exclusivo de negócio**: quando o usuário busca um componente específico de domínio já existente no Trama UI (como tabela de dados avançada, linha do tempo ou visualizador de documentos), ele o encontra na seção `Especializados` (ou na categoria temática correspondente quando houver encaixe natural, como estado vazio e esqueleto de carregamento em `Feedback`).
- **Visualização em tela compacta**: quando o catálogo é acessado em largura reduzida, o usuário continua conseguindo navegar pelas categorias do menu e pelas abas do componente sem perda de conteúdo.

---

## 8. Critérios de Aceite (O QUE deve acontecer)

- [ ] **CA-01**: DADO o catálogo do Trama UI concluído ao final das 4 ondas QUANDO um desenvolvedor verifica os componentes disponibilizados nas 8 categorias temáticas ENTÃO todos os 52 componentes listados no escopo estão presentes, operacionais e nomeados segundo a convenção do Design System.
- [ ] **CA-02**: DADO qualquer um dos 52 componentes renderizado em uma interface QUANDO o usuário alterna entre tema claro e tema escuro ou altera tokens da identidade visual do Trama UI ENTÃO cores, tipografia, espaçamentos, bordas, sombras e ícones do componente respondem integralmente ao tema ativo sem divergência visual.
- [ ] **CA-03**: DADO um consumidor que ainda utiliza qualquer um dos ~10 componentes legados substituídos QUANDO ele atualiza para a versão com a nova linha durante o período de transição ENTÃO o componente legado permanece funcional e apresenta sinalização clara de descontinuidade indicando o componente substituto.
- [ ] **CA-04**: DADO um novo componente que substitui um legado portador de recursos extras úteis (como máscaras de entrada no campo de texto ou busca/agrupamento em seletores) QUANDO o consumidor utiliza o componente substituto ENTÃO esses recursos extras permanecem disponíveis sem regressão funcional.
- [ ] **CA-05**: DADO um usuário acessando o catálogo interativo de documentação QUANDO ele inspeciona o menu lateral ENTÃO as 8 categorias temáticas (`Foundation`, `Layout`, `Feedback`, `Overlay`, `Tile`, `Data Presentation`, `Form`, `Navigation`) estão organizadas ao lado de `Tema`, `Iconografia`, `Especializados` e `Exemplos`, com cada um dos 52 componentes posicionado em sua respectiva categoria.
- [ ] **CA-06**: DADO um componente exclusivo pré-existente no Trama UI QUANDO o usuário navega pelo menu lateral do catálogo ENTÃO componentes com encaixe semântico natural aparecem no respectivo grupo temático (ex.: esqueleto de carregamento e estado vazio em `Feedback`) e componentes específicos de domínio aparecem na seção `Especializados`.
- [ ] **CA-07**: DADO um usuário selecionando qualquer um dos 52 componentes no catálogo interativo QUANDO a página documental é exibida ENTÃO ela apresenta navegação por abas contendo no mínimo `Visão Geral` interativa, exemplos de uso/código e `Acessibilidade` (além de abas específicas quando aplicável), permitindo alternar e referenciar cada aba diretamente.
- [ ] **CA-08**: DADO um designer ou avaliador inspecionando qualquer um dos 52 componentes no catálogo interativo QUANDO ele interage com os controles ao vivo, alterna claro/escuro e confere as orientações de acessibilidade ENTÃO os estados interativos, a adaptação de tema e as diretrizes descritas comportam-se de maneira consistente e verificável.
- [ ] **CA-09**: DADO o encerramento de qualquer uma das 4 ondas de entrega QUANDO o mantenedor verifica os entregáveis da onda ENTÃO 100% dos componentes previstos na onda estão disponíveis com suporte a tema claro/escuro e com sua respectiva página completa no catálogo interativo antes do início de ondas dependentes.
- [ ] **CA-10**: DADO o Design System Trama UI entregue após a incorporação QUANDO o mantenedor audita atribuição legal e autonomia do pacote ENTÃO consta atribuição formal conforme a licença da fonte de referência e nenhum dos 52 componentes depende de sincronização ou pacote externo da fonte em tempo de execução.

---

## 9. Restrições & Considerações

- **Conformidade legal e atribuição**: é obrigatório confirmar o texto exato da licença na versão de referência selecionada e manter o aviso de atribuição/copyright exigido no Design System (`[DELEGAR_TECH_SPEC]`: fixar a versão/snapshot exato da fonte externa de referência e o formato do arquivo de atribuição).
- **Estrutura de diretórios, convenções de código e roteamento**: a organização física dos arquivos dos componentes, a adoção do modelo de página com abas sincronizadas por parâmetro de navegação, a estratégia de integração com o sistema de temas/tokens e o mecanismo de marcação de descontinuados seguem as convenções estabelecidas no projeto e no pré-refinamento (`[DELEGAR_TECH_SPEC]`).
- **Inventário de recursos dos legados**: antes de concluir a substituição de cada um dos ~10 componentes sobrepostos, deve-se inventariar seus recursos extras atuais para assegurar que nenhuma capacidade útil seja perdida durante a transição (`[DELEGAR_TECH_SPEC]`).
- **Acessibilidade e usabilidade**: todos os 52 componentes devem preservar suporte a foco, navegação assistiva, contraste adequado em claro/escuro e documentação dedicada na aba de `Acessibilidade`.
- **Risco de fadiga de escopo**: por se tratar de 52 componentes + 52 páginas documentais ricas, a validação rigorosa da Onda 1 como molde padrão é condição essencial para evitar deriva de qualidade nas ondas seguintes.

---

## 10. Métricas de Sucesso

- **Cobertura integral e validada do catálogo (meta: 100%)**: 52 de 52 componentes disponíveis no Design System com suporte verificado a tema claro e escuro e página interativa validada no catálogo (contendo obrigatoriamente `Visão Geral`, exemplos de uso/código e `Acessibilidade`).
- **Acompanhamento incremental por onda**:
  - Onda 1: 9/9 componentes (100%) validados + menu lateral reorganizado.
  - Onda 2: 20/20 componentes (100%) validados (acumulado: 29/52).
  - Onda 3: 17/17 componentes (100%) validados (acumulado: 46/52).
  - Onda 4: 6/6 componentes (100%) validados + transição dos ~10 legados consolidada (acumulado: 52/52).

---

## 11. Roadmap / Fases

- **Fase 1 (Onda 1 — Base e Estrutura | 9 componentes)**:
  - Categorias: **Foundation** (4: Collapsible, Focused Outline, Portal, Tappable), **Layout** (3: Divider, Resizable, Scaffold) e **Feedback** (2: Alert, Progress).
  - Reorganização do menu lateral do catálogo nos 8 grupos + seção `Especializados`, estabelecimento do molde padrão de página por abas e inclusão da atribuição formal de licença.
- **Fase 2 (Onda 2 — Sobreposições, Blocos e Dados | 20 componentes)**:
  - Categorias: **Overlay** (8: Context Menu, Dialog, Sheet, Persistent Sheet, Popover, Popover Menu, Tooltip, Toast/Sonner), **Tile** (4: Tile, Tile Group, Select Tile Group, Select Menu Tile) e **Data Presentation** (8: Accordion, Avatar, Badge, Calendar, Card, Item, Item Group, Line Calendar).
  - Transição dos legados sobrepostos pertencentes a estas categorias (como cartão e notificação).
- **Fase 3 (Onda 3 — Formulários | 17 componentes)**:
  - Categoria: **Form** (17: Autocomplete, Button, Checkbox, Date Field, Label, Picker, Radio, Multi-select, OTP Field, Select, Select Group, Slider, Switch, Text Field, Text Form Field, Time Field, Time Picker).
  - Transição dos legados de formulário (botão, campo de texto, seletores/grupos) com preservação dos recursos extras úteis (como máscaras de entrada e seleção com busca/grupos).
- **Fase 4 (Onda 4 — Navegação e Consolidação da Transição | 6 componentes)**:
  - Categoria: **Navigation** (6: Bottom Navigation Bar, Breadcrumb, Header, Pagination, Sidebar, Tabs).
  - Transição dos legados de navegação (barra inferior, paginação, menu lateral, barra superior) e auditoria final dos 52 componentes no catálogo.

---

## 12. Rastreabilidade de User Stories

| User Story | Descrição Resumida | Critério de Aceite Relacionado |
|------------|-------------------|-------------------------------|
| US-01      | Disponibilizar todos os 52 componentes nas 8 categorias temáticas | CA-01 |
| US-02      | Adaptação integral à identidade visual e temas claro/escuro do Trama UI | CA-02 |
| US-03      | Período de transição nos ~10 componentes substituídos com preservação de recursos extras úteis | CA-03, CA-04 |
| US-04      | Menu lateral do catálogo reorganizado nas 8 categorias + seção Especializados | CA-05, CA-06 |
| US-05      | Página interativa com abas adaptativas completas (Visão Geral, Código, Acessibilidade e específicas) para cada componente | CA-07 |
| US-06      | Homologação interativa de estados, variantes, claro/escuro e acessibilidade no catálogo | CA-02, CA-08 |
| US-07      | Entrega e validação incremental em 4 ondas ordenadas por dependência | CA-09 |
| US-08      | Atribuição formal de licença e autonomia evolutiva sem dependência externa | CA-10 |

---

## 13. Checklist Final
- [x] PRD descreve apenas O QUE / POR QUÊ
- [x] Escopo fechado
- [x] User Stories definidas e numeradas (US-01 a US-08)
- [x] Critérios de aceite claros (CA-01 a CA-10 em formato DADO/QUANDO/ENTÃO)
- [x] Tabela de rastreabilidade preenchida (zero US órfãs, zero CAs órfãos, zero IDs pulados)
- [x] Pronto para criar o TECH_SPEC (COMO)

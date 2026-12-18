Crie a arquitetura de abstração de páginas de documentação de componentes da
trama_ui em example/lib/core/pages/.

IMPORTANTE: esta tarefa é só a arquitetura. Não implemente nenhuma página de
componente, não crie pasta name_component, não migre search_field, divider ou
qualquer página existente, não altere rotas, menu ou app_router. As páginas
atuais continuam funcionando como estão. A migração de cada componente para a
nova arquitetura será feita depois, uma por vez.

CONTEXTO

Projeto: https://github.com/jheimes-silveira/trama_ui
App de exemplo: example/
Referências atuais de estrutura:
- example/lib/presentation/pages/inputs/search_field_page.dart
- example/lib/presentation/pages/inputs/search_field/ com as 5 abas
- example/lib/presentation/pages/layout/divider_page.dart
- example/lib/presentation/pages/layout/divider/ com as 5 abas
- example/lib/presentation/widgets/component_doc_tabs_scaffold.dart
- example/lib/presentation/widgets/documentation_widgets.dart
- example/lib/presentation/widgets/do_and_dont_widgets.dart

Hoje example/lib/core/ ainda não existe. Crie example/lib/core/pages/ como o
núcleo fechado do padrão de documentação. O objetivo é que, no futuro, criar a
documentação de um componente obrigue o desenvolvedor, pelo próprio compilador
e por asserts em debug, a seguir as regras da skill
.agents/skills/create-new-componente-doc, sem precisar editar o núcleo.

Leia antes de codar:
1. .agents/skills/create-new-componente-doc/SKILL.md por inteiro.
2. .agents/skills/create-new-storybook-ds/SKILL.md por inteiro.
3. search_field_page.dart, divider_page.dart e as 5 abas de search_field e
   divider, para entender o padrão visual e de nomenclatura atual.
4. component_doc_tabs_scaffold.dart, documentation_widgets.dart e
   do_and_dont_widgets.dart, com as assinaturas reais dos widgets
   compartilhados.
5. A API real do TrJsonView, para o DocumentationCodeBlock da skill.
6. Os testes existentes em example/test/, em especial
   component_pages_tabs_test.dart e catalog_integrity_test.dart, para não
   quebrar contratos atuais.

ESTRUTURA FUTURA QUE A ARQUITETURA DEVE OBRIGAR

Quando um componente for documentado no futuro, a estrutura será:

example/lib/presentation/pages/<categoria>/<name_component>/
  <name_component>_page.dart
  tabs/
    <name_component>_overview.dart
    <name_component>_variants.dart
    <name_component>_code.dart
    <name_component>_accessibility.dart
    <name_component>_storybook.dart

E as classes serão, por exemplo para um TrSearchField:

final class SearchFieldPage
    extends ComponentDocumentationPage<TrSearchField> { ... }

final class SearchFieldOverview
    extends ComponentOverviewTab<TrSearchField> { ... }

final class SearchFieldVariants
    extends ComponentVariantsTab<TrSearchField> { ... }

final class SearchFieldCode
    extends ComponentCodeTab<TrSearchField> { ... }

final class SearchFieldAccessibility
    extends ComponentAccessibilityTab<TrSearchField> { ... }

final class SearchFieldStorybook
    extends ComponentStorybookTab<TrSearchField> { ... }

Ou seja: as bases em core/pages são genéricas em T, onde T é o tipo do
componente documentado, e cada página concreta fixa o T. Não crie uma página
genérica solta do tipo NameComponentPage<Component> sem fixar o componente:
quem fixa o tipo é a subclasse concreta, e as 5 abas são obrigadas a usar o
mesmo T da página, com erro de compilação se divergirem.

ARQUITETURA A CRIAR EM example/lib/core/pages/

Organize em arquivos pequenos, um conceito por arquivo, seguindo as
convenções de naming do projeto. Estrutura sugerida, ajuste apenas se o padrão
do repositório pedir outro nome:

example/lib/core/pages/
  component_documentation.dart            barrel file público do núcleo
  component_documentation_page.dart       ComponentDocumentationPage<T>
  models/
    component_documentation_info.dart     ComponentDocumentationInfo
    documentation_example.dart            DocumentationExample<T> e variante
    documentation_do_and_dont.dart        DocumentationDoAndDont<T>
    documentation_api_reference.dart      parâmetro, construtor, enum, snippet
    documentation_storybook_spec.dart     contextos, cenários e spec
  tabs/
    component_overview_tab.dart           ComponentOverviewTab<T>
    component_variants_tab.dart           ComponentVariantsTab<T>
    component_code_tab.dart               ComponentCodeTab<T>
    component_accessibility_tab.dart      ComponentAccessibilityTab<T>
    component_storybook_tab.dart          ComponentStorybookTab<T>
  widgets/
    documentation_api_table.dart          tabela de API responsiva
  README.md                               guia de uso e template futuro

PRINCÍPIO CENTRAL: TEMPLATE METHOD + OPEN/CLOSED

Aplique SOLID, com ênfase no Open/Closed Principle:

- Fechado para modificação: ordem das 5 abas, ids, labels, ícones, títulos de
  seção, ordem das seções dentro de cada aba, validações de mínimos da skill e
  renderização comum ficam nas classes base de core/pages. Documentar um
  componente novo não pode exigir editar core/pages.
- Aberto para extensão: cada componente novo entra criando subclasses novas e
  fornecendo dados e builders pelos hooks abstratos. Hooks opcionais têm
  implementação padrão vazia ou nula, para uma seção opcional nova não quebrar
  subclasses existentes.
- As bases de página e de aba devem ser abstract base class, para forçar
  extends e impedir implements fora do núcleo. As subclasses concretas devem
  ser final class. Os modelos de dados devem ser final class imutáveis.
- O método build de cada base é o template fechado: marque com @nonVirtual,
  usando o import correto já disponível no projeto, sem adicionar dependência
  nova só pela anotação. A subclasse não sobrescreve build; ela implementa os
  hooks. Se @nonVirtual não estiver disponível sem dependência nova, não
  adicione a dependência: documente no README que build não deve ser
  sobrescrito e reporte isso no resumo final.
- Responsabilidade única: página monta as abas; cada aba renderiza só a sua
  pergunta; modelos só carregam dados; tabela só renderiza referência de API.
- Inversão de dependência: a página depende das abstrações de aba, nunca de
  uma aba concreta de um componente específico.

CONTRATO DA PÁGINA: ComponentDocumentationPage<T extends Widget>

- Construtor const com super.key e initialTabId opcional, preservando o
  comportamento atual de testes standalone sem GoRouter.
- Hooks abstratos obrigatórios:
  ComponentDocumentationInfo get info;
  ComponentOverviewTab<T> get overview;
  ComponentVariantsTab<T> get variants;
  ComponentCodeTab<T> get code;
  ComponentAccessibilityTab<T> get accessibility;
  ComponentStorybookTab<T> get storybook;
- ComponentDocumentationInfo carrega title, description, componentPath e
  routePath, com igualdade por valor. Cada aba recebe o mesmo info no
  construtor, e a página valida em assert que o info das 5 abas é igual ao
  info da página, para título e caminho não divergirem entre abas.
- O build fechado monta o ComponentDocTabsScaffold existente, reutilizando a
  sincronização com ?tab=, sempre nesta ordem e com estes ids, labels e
  ícones atuais: overview/Visão Geral, variants/Variantes, code/Código,
  accessibility/Acessibilidade, storybook/Storybook. A subclasse não pode
  reordenar, renomear, remover ou adicionar aba.
- Exponha Type get componentType => T para testes e diagnósticos.

MODELOS TIPADOS PELO COMPONENTE

DocumentationExample<T extends Widget>:
- title, description e componentBuilder do tipo T Function(BuildContext),
  para o exemplo ser obrigado a construir o componente documentado, e não um
  widget qualquer.
- contextBuilder opcional do tipo
  Widget Function(BuildContext context, T component), para inserir o
  componente numa composição real ao redor, como pede a skill.
- Método de renderização no próprio modelo ou em widget interno do núcleo,
  sem expor isso como obrigação para a subclasse.

DocumentationVariant<T extends Widget>:
- name, description e um DocumentationExample<T> ou os mesmos campos dele,
  para cada variante ser demonstrada com o componente real em mini contexto.

DocumentationDoAndDont<T extends Widget>:
- type (do ou dont, reutilizando DoAndDontType existente), title, description,
  example opcional como DocumentationExample<T> e code opcional.
- Assert: pelo menos um entre example e code, como a skill exige exemplo
  prático em cada item.
- O núcleo converte para o DoAndDontItem e DoAndDontList existentes.

Modelos de referência de API, todos com os campos que a skill exige:
- DocumentationParameter: name, type, isRequired, acceptsNull, defaultValue,
  availableIn (lista de construtores, vazia quando só há o padrão) e
  description. Obrigatoriedade e nulidade são campos separados e obrigatórios
  no construtor, para ninguém esquecer de declarar.
- DocumentationConstructor: signature, whenToUse, requiredParameters e
  differencesFromDefault, com marcação de qual é o construtor padrão e quais
  são nomeados.
- DocumentationEnumReference: name e valores com efeito de cada valor.
- DocumentationCodeSnippet: title, code e kind, com enum de tipos cobrindo
  uso básico, construtor nomeado, situação real, estilo e acessibilidade, e
  campo constructorName para amarrar snippet de construtor nomeado ao
  construtor correspondente.

CONTRATO DE CADA ABA

Todas as abas são StatelessWidget pela base, com construtor const recebendo
info. Estado interativo de playground e storybook fica em widgets folha
Stateful criados pela subclasse, nunca na aba. Título de cada aba é derivado
do info pela base, no padrão atual: Visão Geral usa só o nome do componente e
as demais usam "<Componente> — Variantes", "<Componente> — Código",
"<Componente> — Acessibilidade" e "<Componente> — Storybook", reutilizando
DocumentationPage e ComponentSection existentes.

ComponentOverviewTab<T> responde "O que é e quando uso?":
- Hooks obrigatórios: buildPlayground(BuildContext),
  usageDoAndDont e realExamples.
- A base renderiza, nesta ordem fixa: Playground Interativo, Onde usar e onde
  não usar, Exemplos em Situações Reais.
- Asserts em debug: 3 a 5 itens Do e 3 a 5 itens Don't de uso, e 3 a 4
  exemplos reais. Fora disso, a página não compila o padrão da skill e deve
  falhar em debug com mensagem clara dizendo qual mínimo foi violado.

ComponentVariantsTab<T> responde "Quais formas ele pode assumir?":
- Hook obrigatório: variants, lista não vazia de DocumentationVariant<T>.
- Hook opcional com padrão vazio: states, reutilizando StateItem existente,
  com seção renderizada só quando houver estados.
- A base renderiza as demonstrações visuais em TrCard e o Catálogo de
  Variantes com VariantList existente. Sem tabela de parâmetros nesta aba.

ComponentCodeTab<T> responde "Como uso na prática e qual é a API completa?":
- Hooks obrigatórios: snippets, constructors e parameters.
- Hooks opcionais com padrão vazio: styleParameters, styleName e enums.
- A base renderiza nesta ordem fixa: snippets com DocumentationCodeBlock,
  tabela de construtores apenas quando houver construtor nomeado, tabela
  única de parâmetros, tabela de propriedades do Style quando houver, e
  mini-tabelas de enum quando houver.
- Asserts em debug: pelo menos um snippet de uso básico e um de situação
  real; cada construtor nomeado declarado tem pelo menos um snippet do tipo
  construtor nomeado com constructorName correspondente; nenhum nome de
  parâmetro duplicado na tabela única.
- A tabela de API é renderizada pelo núcleo, responsiva: em largura estreita
  as colunas viram selos e linhas empilhadas sob o nome do parâmetro, sem
  rolagem horizontal e sem espremer colunas ilegíveis, como manda a skill.
  Rolagem horizontal é só para snippet de código.

ComponentAccessibilityTab<T> responde "Como uso sem excluir ninguém?":
- Hooks obrigatórios: wcagRules, lista não vazia com critério, título e
  descrição, e accessibilityDoAndDont.
- Hook opcional: buildDemo(BuildContext) retornando Widget?, padrão nulo,
  para demonstração de escala de texto ou teclado quando aplicável.
- A base renderiza Critérios WCAG 2.1 AA Atendidos com UsageRule existente e
  Boas Práticas (Do & Don't) exclusivo de acessibilidade.
- Asserts em debug: 2 a 4 itens Do e 2 a 4 itens Don't de acessibilidade.

ComponentStorybookTab<T> responde "Quero testar combinações.":
- Hooks obrigatórios: contexts, scenarios e
  buildStorybook(BuildContext context, DocumentationStorybookSpec<T> spec).
- contexts são exatamente 3 contextos reais, cada um com label, caption e
  contextBuilder que recebe o componente T. O modo Isolado é acrescentado
  pela base na spec, não pela subclasse.
- scenarios são 4 a 6 cenários prontos, com nome e descrição do caso real.
- Asserts em debug: exatamente 3 contextos e 4 a 6 cenários.
- A implementação concreta da story continua seguindo a skill
  create-new-storybook-ds: atributos reais, instância única do componente no
  preview, Scaffold dentro do device, tema claro e escuro e dispose de
  notifiers. A base não conhece storybook_ds; quem conhece é a subclasse.

PRÉ-REQUISITOS COMPARTILHADOS DA SKILL

A skill tem uma seção de adoção única. Resolva só o necessário para a
arquitetura funcionar, sem migrar página nenhuma:

1. DocumentationCodeBlock usando TrJsonView, centralizando título, tema,
   altura máxima, rolagem horizontal, botão de copiar e feedback, com cópia
   do snippet Dart exato. Leia a API real do TrJsonView antes: se ele só
   aceitar JSON ou Map, estenda o componente com um modo de código, com
   testes, em vez de forçar snippet como string JSON.
2. ParamRow estendido de forma retrocompatível com obrigatoriedade, nulidade
   e disponibilidade, ou a tabela nova do núcleo ao lado dele, sem quebrar as
   páginas que já usam ParamRow.
3. Se fizer sentido para a camada, mova os widgets compartilhados de
   documentação para dentro de core/pages/widgets/ deixando re-exports
   retrocompatíveis nos arquivos antigos de presentation/widgets/, para
   nenhuma página existente precisar mudar import. Se a movimentação gerar
   risco ou churn grande, mantenha onde está, importe de lá e justifique no
   resumo final. Não faça refatoração ampla fora disso.

ATUALIZAÇÃO DA SKILL

Atualize .agents/skills/create-new-componente-doc/SKILL.md para o novo padrão,
sem mudar as regras de conteúdo:
- Nova estrutura de pastas com <name_component>_page.dart dentro da pasta do
  componente e as 5 abas dentro de tabs/.
- Classes concretas final class estendendo ComponentDocumentationPage<T> e as
  bases de aba com o mesmo T, hooks obrigatórios e build fechado.
- Referência canônica passa a ser core/pages mais a primeira página migrada
  quando ela existir; enquanto nenhuma página usar a arquitetura, divider
  continua referência visual e de conteúdo.
- A seção de adoção registra que a arquitetura foi criada e que páginas
  existentes migram sob demanda, sem migração gigante.

README DO NÚCLEO

Crie example/lib/core/pages/README.md com:
- O desenho da arquitetura e onde o Open/Closed aparece: o que é fechado, o
  que é extensão e a regra de que componente novo não edita core/pages.
- O template completo e copiável da estrutura futura, com a página e as 5
  abas em esqueleto, usando um componente fictício apenas como exemplo de
  forma, deixando claro que ele não deve ser criado como página real.
- A tabela de correspondência entre cada regra da skill e onde ela é
  garantida: compilador, assert em debug, teste ou conferência manual.
- O que a arquitetura não consegue garantir sozinha e continua sendo
  responsabilidade de quem documenta: inventário fiel da API a partir do
  código-fonte, qualidade e realismo dos cenários, validade dos snippets
  contra a API real e não duplicação de Do & Don't entre Visão Geral e
  Acessibilidade.
- A regra de evolução do núcleo: hook novo entra como opcional com padrão,
  para não quebrar subclasses existentes; mudança incompatível exige migração
  planejada das páginas que já usam a arquitetura.

TESTES DA ARQUITETURA

Crie testes em example/test/core/pages/ usando um componente falso e abas
falsas definidos só no teste, sem criar página real em presentation/pages.
Cubra no mínimo:
1. A página renderiza as 5 abas na ordem, ids e labels fixos, e respeita
   initialTabId.
2. Cada aba renderiza suas seções na ordem fixa, com títulos derivados do
   info.
3. Os builders tipados recebem e renderizam o componente falso do tipo T em
   exemplos reais, variantes e contextos de storybook.
4. Asserts disparam para: exemplos reais fora de 3 a 4, Do & Don't de uso fora
   de 3 a 5 por tipo, Do & Don't de acessibilidade fora de 2 a 4 por tipo,
   contextos de storybook diferentes de 3, cenários fora de 4 a 6, snippet de
   uso básico ou de situação real ausente, construtor nomeado sem snippet e
   parâmetro duplicado.
5. A aba Código renderiza snippet via DocumentationCodeBlock, tabela de
   construtores só quando há nomeado e tabela de parâmetros com
   obrigatoriedade, nulidade, padrão e disponibilidade.
6. Largura estreita e temas claro e escuro sem overflow nem texto ilegível
   nas seções renderizadas pela base.

FORA DO ESCOPO

- Não implementar, migrar ou registrar página de componente nenhuma.
- Não alterar app_router, menu, rotas ou catálogo.
- Não adicionar dependência nova ao example nem à biblioteca.
- Não mudar a API pública de componentes da trama_ui, exceto a extensão do
  TrJsonView com modo de código se ela for necessária para o
  DocumentationCodeBlock, com testes cobrindo o comportamento atual.
- Não fazer commit nem publicar versão.

VALIDAÇÃO OBRIGATÓRIA

Ao final, rode e reporte:
- dart format nos arquivos criados e alterados.
- flutter analyze em example/lib/core/pages/, nos widgets compartilhados
  tocados e nos testes novos, com 0 issues.
- flutter test nos testes novos de core/pages e nos testes existentes que
  tocam documentação e abas, incluindo component_pages_tabs_test.dart e
  catalog_integrity_test.dart, sem regressão.

Entregue um resumo curto com: arquivos criados e alterados, como o
Open/Closed ficou garantido, quais regras da skill viraram compilador, assert
ou teste, o que foi feito nos pré-requisitos compartilhados, resultado de
format, analyze e testes, e qualquer desvio em relação a este comando, com o
motivo.
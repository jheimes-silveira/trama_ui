---
name: create-new-componente-doc
description: >-
  Cria ou enriquece a documentação completa de um componente Flutter no app de
  exemplo (`example/lib/presentation/pages/<categoria>/<componente>/`) usando
  a arquitetura fechada em `example/lib/core/pages/` (página + 5 abas padrão:
  Visão Geral, Variantes, Código, Acessibilidade e Storybook), escrita para o
  desenvolvedor que consome a trama_ui. A estrutura em `core/pages/` define
  todo o layout, renderização e componentes visuais padrão da tela; a skill
  orienta apenas o preenchimento correto dos hooks e modelos tipados com
  explicação clara, exemplos obrigatórios em situações reais de uso, diretrizes
  Do & Don't sem duplicação, playground interativo, snippets Dart válidos e
  referência completa da API (construtores, parâmetros, `*Style` e enums).
---

# Create / Upgrade Component Documentation (`create-new-componente-doc`)

Skill para **criar** ou **enriquecer/padronizar** a documentação completa de um
componente no app `example` do `trama_ui`, seguindo a arquitetura fechada em
`example/lib/core/pages/` (ver `example/lib/core/pages/README.md`) e a primeira
página migrada quando ela existir. Enquanto nenhuma página existente usar a
arquitetura nova, `example/lib/presentation/pages/layout/divider/` continua
como referência visual e de conteúdo.

Estrutura obrigatória de pastas e arquivos para cada componente:

- `example/lib/presentation/pages/<categoria>/<name_component>/`
  - `<name_component>_page.dart` (`final class ... extends ComponentDocumentationPage<T>`)
  - `tabs/`
    - `<name_component>_overview.dart` (`final class ... extends ComponentOverviewTab<T>`)
    - `<name_component>_variants.dart` (`final class ... extends ComponentVariantsTab<T>`)
    - `<name_component>_code.dart` (`final class ... extends ComponentCodeTab<T>`)
    - `<name_component>_accessibility.dart` (`final class ... extends ComponentAccessibilityTab<T>`)
    - `<name_component>_storybook.dart` (`final class ... extends ComponentStorybookTab<T>`)

As classes base em `example/lib/core/pages/` são `abstract base class` com
`build` fechado (`@nonVirtual`). A subclasse concreta deve ser `final class`,
fixar o tipo real `T` do componente (o mesmo `T` na página e nas 5 abas) e
implementar apenas os hooks obrigatórios (e opcionais quando aplicável), nunca
sobrescrevendo `build` nem editando `core/pages/`.

A referência visual (`divider`) define densidade e tom, mas **não** define o
conteúdo: todo conteúdo (parâmetros, padrões, construtores, comportamento) vem
do código-fonte real do componente alvo.

**Público principal**: o desenvolvedor que consome a `trama_ui` e abre a
documentação para decidir se usa o componente e como chama a API. Não
explique arquitetura interna da biblioteca nas abas; o máximo de bastidor é o
`componentPath`. O contribuidor é atendido pela precisão da referência de API
e pelo checklist desta skill.

Cada aba responde a uma pergunta, e conteúdo fora da pergunta da aba não
entra nela:

| Aba | Pergunta que responde |
| --- | --- |
| Visão Geral | O que é e quando uso? |
| Variantes | Quais formas ele pode assumir? |
| Código | Como uso na prática e qual é a API completa? |
| Acessibilidade | Como uso sem excluir ninguém? |
| Storybook | Quero testar combinações. |

---

## Princípios obrigatórios

1. **Nunca documente no escuro**: leia primeiro o código-fonte real do
   componente alvo (`lib/src/components/<componente>/`), sua classe `*Style`,
   enums, construtores nomeados e comportamento de acessibilidade/tema.
   - Se um comentário de documentação (`///`) divergir do código, **o código
     vence**; registre a divergência no relatório final em vez de propagá-la.
   - Nunca invente parâmetro, valor padrão, construtor ou comportamento que
     não exista no fonte.
2. **Estrutura completa de página + 5 abas tipadas em `core/pages/`**: todo
   componente documentado deve ficar em
   `example/lib/presentation/pages/<categoria>/<name_component>/`, com
   `<name_component>_page.dart` (`final class ... extends ComponentDocumentationPage<T>`)
   e as 5 abas dentro de `tabs/`:
   - `tabs/<name_component>_overview.dart` — **Visão Geral** (`ComponentOverviewTab<T>`)
   - `tabs/<name_component>_variants.dart` — **Variantes** (`ComponentVariantsTab<T>`)
   - `tabs/<name_component>_code.dart` — **Código** (`ComponentCodeTab<T>`)
   - `tabs/<name_component>_accessibility.dart` — **Acessibilidade** (`ComponentAccessibilityTab<T>`)
   - `tabs/<name_component>_storybook.dart` — **Storybook** (`ComponentStorybookTab<T>`)
   - Todas as abas recebem o mesmo `ComponentDocumentationInfo` da página e
     usam o mesmo tipo `T`. Estado interativo (playground e storybook) fica em
     widgets folha `StatefulWidget`, nunca nas abas.
3. **Exemplos em situações reais de uso são obrigatórios, sem exceção.**
   Documentação sem os mínimos abaixo é considerada **incompleta** e a tarefa
   não pode ser concluída:
   - **Visão Geral**: 3 a 4 exemplos visuais em situações reais.
   - **Código**: pelo menos 1 snippet de situação real, de preferência o
     código de um dos exemplos mostrados na Visão Geral, para o
     desenvolvedor conectar o visual com a implementação. Componente
     complexo ou interativo pede 2.
   - **Storybook**: 3 contextos reais, além do modo Isolado.
   - **Variantes**: cada variante ancorada num mini contexto de uso quando
     fizer sentido, em vez de só mudar cor ou tamanho num card vazio.
   - **O que conta como situação real**: tela ou fluxo nomeado (resumo de
     pedido/checkout, configurações de conta, painel de métricas/KPIs,
     formulário de cadastro, tela de detalhe, barra de metadados/ações),
     com objetivo claro do usuário, dados plausíveis de produto (nomes,
     valores e textos que poderiam existir de verdade) e o componente
     inserido numa composição com outros elementos ao redor, resolvendo um
     problema daquela tela. Quando aplicável, inclua um estado de borda
     realista (texto longo, lista vazia, erro, carregamento, valor zerado).
   - **O que não conta**: "Item 1 / Item 2", Lorem ipsum, texto placeholder,
     componente isolado num card vazio sem contexto, ou exemplo que só troca
     cor, tamanho ou variante sem mudar o cenário.
   - Isso vale também para componente decorativo ou de layout: ele aparece
     dentro de uma composição de tela real, nunca sozinho.
4. **Do & Don't existe em duas abas, com escopos diferentes e sem duplicação**:
   - **Visão Geral — Do & Don't de uso** (`DoAndDontList`, mínimo 3–5 *Do* e
     3–5 *Don't* práticos): responde **"quando uso este componente?"**.
     Cobre adequação ao contexto de produto, hierarquia visual, composição
     com outros componentes, restrições de layout e antipadrões de uso.
   - **Acessibilidade — Do & Don't de acessibilidade** (`DoAndDontList`,
     mínimo 2–4 *Do* e 2–4 *Don't*): responde **"como uso sem excluir
     ninguém?"**. Cobre somente semântica (`semanticsLabel`, quando informar
     e quando omitir), contraste, foco/teclado, área de toque, escala de
     texto e não depender apenas de cor/ícone para transmitir informação.
   - **Regra anti-duplicação**: nenhum item pode aparecer nas duas listas,
     nem reescrito com outras palavras. Se um item couber nos dois escopos,
     ele fica na aba da sua **consequência principal** (erro de produto →
     Visão Geral; barreira para tecnologia assistiva → Acessibilidade) e a
     outra aba, se precisar, faz apenas uma referência curta em texto
     (ex.: "ver também Boas Práticas na aba Acessibilidade").
   - Justificativa do padrão: deixar o Do & Don't só na Acessibilidade
     esconde os antipadrões de quem lê apenas a Visão Geral (a aba mais
     lida); deixar só na Visão Geral transforma a aba Acessibilidade em
     lista teórica de critérios WCAG, sem orientação prática de uso.
5. **A estrutura em `example/lib/core/pages/` é a fonte única de verdade da
   apresentação padrão**: toda a renderização padrão de tela (ordem das abas,
   cabeçalhos, seções, blocos de código, tabelas de construtores/parâmetros/
   `*Style`/enums e responsividade) é definida exclusivamente pelas classes
   base e widgets internos de `example/lib/core/pages/`.
   - **Nunca** monte blocos de código nem tabelas de API manualmente nas
     páginas dos componentes.
   - Sempre forneça os dados pelos hooks e modelos tipados das classes base
     (`DocumentationCodeSnippet`, `DocumentationConstructor`,
     `DocumentationParameter`, `DocumentationEnumReference`, etc.). Assim,
     qualquer evolução visual na arquitetura de `core/pages/` passa a valer
     automaticamente para todas as páginas sem precisar alterar esta skill.
   - **A cópia dos snippets é o código Dart exato**: cada
     `DocumentationCodeSnippet.code` deve conter apenas código Dart puro,
     pronto para colar, sem título, sem numeração de linha e sem marcação
     visual.
6. **Referência de API completa e auditável na aba Código**: a aba Código é a
   fonte de verdade da API pública do componente. Ela deve fornecer **todos**
   os construtores e **todos** os parâmetros públicos, sem exceção, através
   dos hooks `constructors`, `parameters`, `styleParameters` e `enums` de
   `ComponentCodeTab<T>`, conforme especificado na Etapa 2.3. A contagem de
   itens fornecidos deve bater com a contagem extraída do código-fonte na
   Etapa 1.
7. **Contraste e suporte a tema claro e escuro**:
   - Derive todas as cores, bordas e espaçamentos de `TrTheme.of(context)`.
   - Nunca use `RichText` sem cor explícita (prefira `Text.rich` com
     `color: ds.colors.onSurface`), evitando texto escuro ilegível no tema
     dark.
   - Reutilize os widgets compartilhados em:
     - `example/lib/presentation/widgets/documentation_widgets.dart`
       (`DocumentationPage`, `ComponentSection`, `ParamRow`, `UsageRule`,
       `DocumentationCodeBlock`)
     - `example/lib/presentation/widgets/do_and_dont_widgets.dart`
       (`DoAndDontList`, `DoAndDontItem`, `DoAndDontType`, `VariantList`,
       `VariantItem`, `StateList`, `StateItem`)
   - Antes de usar um widget compartilhado, leia a assinatura real dele. Se
     ele não suportar um campo exigido por esta skill (ex.: `ParamRow` sem
     campos de obrigatoriedade/nulidade), **estenda o widget compartilhado de
     forma retrocompatível** (novos campos opcionais com valor padrão) ou
     crie o widget de tabela ao lado dele em `documentation_widgets.dart`.
     Nunca contorne a limitação omitindo a informação da documentação, e
     nunca quebre as páginas que já usam o widget.
8. **Storybook seguindo `create-new-storybook-ds`**: para a aba
   `<componente>_storybook.dart`, siga integralmente a skill
   `.agents/skills/create-new-storybook-ds/SKILL.md` (contextos reais + modo
   Isolado, cenários prontos em 1 clique, instância única do componente no
   preview e carregamento assíncrono em isolate quando aplicável).
9. **Mapeamento obrigatório no `README.md` raiz (Live Demo)**: sempre que uma
   nova documentação de componente for criada (ou sua rota no app de exemplo
   for alterada), atualize a tabela `## Componentes Trama_ui` no `README.md`
   da raiz do repositório, na categoria correspondente, com:
   - nome da classe (`Tr<Componente>`);
   - descrição curta de 1 linha ("O que faz");
   - links diretos para a Live Demo (`https://trama-ui-demo.web.app/#/<routePath>?tab=variants`,
     `?tab=code` e `?tab=accessibility`), usando exatamente o `routePath`
     registrado nas rotas do app `example` e no `ComponentDocumentationInfo`.
10. **Visibilidade no menu lateral, navegação e troca de abas**: toda página de
    componente criada ou editada deve estar devidamente registrada no
    roteador (`example/lib/app_router.dart`, repassando `initialTabId` via
    `?tab=`) e visível na categoria correta do menu lateral
    (`example/lib/presentation/widgets/documentation_sidebar.dart`). Ao clicar
    no item do menu, o app deve navegar para a página correspondente e
    permitir alternar normalmente entre todas as 5 abas (`overview`,
    `variants`, `code`, `accessibility`, `storybook`).

---

## Fluxo de execução

### Etapa 0 — Identificar o componente e o modo

Verifique o que o usuário informou:
- **Modo Criar**: o usuário informou o componente (nome da classe `Tr*` ou
  caminho em `lib/src/components/...`) e a categoria (`layout`, `inputs`,
  `feedback`, `navigation`, `display`, etc.).
- **Modo Enriquecer / Padronizar**: o usuário informou a pasta de
  documentação existente em
  `example/lib/presentation/pages/<categoria>/<componente>/`.
- **Sem referência**: peça ao usuário qual componente deve ser documentado
  antes de gerar arquivos.

### Etapa 1 — Inspecionar o componente real e montar o inventário da API

1. Leia o arquivo do componente em `lib/src/components/<componente>/`, sua
   classe de estilo (`*_style.dart`) e os enums/tipos públicos associados.
2. Monte um **inventário interno da API** (não precisa virar arquivo, mas
   deve guiar a escrita e a conferência final). Para **cada construtor**
   (padrão e nomeados), extraia:
   - Nome do construtor e para que ele existe (diferença para o padrão).
   - Todos os parâmetros, **na ordem de declaração no construtor**, com:
     - nome exato;
     - tipo exato, incluindo genéricos e assinatura de callbacks/builders
       (ex.: `ValueChanged<String>?`, `Widget Function(BuildContext, int)`);
     - se é posicional ou nomeado;
     - se é **obrigatório** (`required` ou posicional sem padrão);
     - se **aceita `null`** (tipo anulável, ex.: `String?`);
     - **valor padrão** literal, quando existir;
     - restrições: `assert`s, combinações inválidas com outros parâmetros,
       parâmetros que só fazem efeito em conjunto;
     - efeito prático do parâmetro e, quando aplicável, o token de
       `TrTheme` usado como fallback.
   - Parâmetros depreciados (`@Deprecated`): entram no inventário marcados
     como depreciados, com a alternativa recomendada.
3. Extraia também:
   - Tokens de `TrTheme` consumidos (`colors`, `spacing`, `typography`,
     `borderRadius`) e o que acontece quando o `*Style` não é informado.
   - Propriedades da classe `*Style`, com o mesmo nível de detalhe dos
     parâmetros (tipo, nulidade, padrão/fallback de token, descrição).
   - Valores de cada enum público usado como parâmetro e o efeito de cada
     valor.
   - Comportamento de acessibilidade (`Semantics`, `ExcludeSemantics`,
     `semanticsLabel`, foco/teclado, área de toque, contraste).
   - Responsabilidade de ciclo de vida: se o componente recebe
     `TextEditingController`, `FocusNode`, `ScrollController` ou similar,
     quem cria e quem deve chamar `dispose`.
4. Defina os **cenários reais** que serão usados (Princípio 3) antes de
   escrever as páginas, reaproveitando os mesmos cenários entre Visão Geral,
   Código e Storybook sempre que possível.
5. Quando necessário, consulte a referência canônica em
   `example/lib/presentation/pages/layout/divider/` para manter consistência
   de layout, nomenclatura e densidade visual, e leia as assinaturas reais
   dos widgets compartilhados que serão usados, incluindo o `TrJsonView`.

### Etapa 2 — Implementar a página e as 5 abas (estendendo `core/pages/`)

Importe `example/lib/core/pages/component_documentation.dart` (ver template
copiável em `example/lib/core/pages/README.md`). Defina um
`ComponentDocumentationInfo` compartilhado entre `<Componente>Page` e as 5
abas.

#### 0. Página (`<name_component>_page.dart`)

Classe: `final class <Componente>Page extends ComponentDocumentationPage<TrComponente>`.
Implementa `info`, `overview`, `variants`, `code`, `accessibility` e
`storybook` usando o mesmo `T` e o mesmo `info`. O `build` fechado monta o
`ComponentDocTabsScaffold` na ordem fixa.

#### 1. Visão Geral (`tabs/<name_component>_overview.dart`)

Classe: `final class <Componente>Overview extends ComponentOverviewTab<TrComponente>`.
Implementa os hooks obrigatórios `buildPlayground(context)`, `usageDoAndDont`
e `realExamples` (estado do playground em widget folha `StatefulWidget`).
A base renderiza `DocumentationPage` com `info` e as 3 seções na ordem fixa:
- **Seção 1 — `Playground Interativo`**:
  - Controles reais para alternar propriedades principais (orientação,
    variante, estado, espaçamento, espessura/tamanho) com preview imediato
    dentro de um `TrCard`.
  - Os controles só podem expor parâmetros que existem de verdade na API
    (conferir com o inventário da Etapa 1).
- **Seção 2 — `Onde usar e onde não usar`**:
  - `DoAndDontList` de **uso/produto** (organizado com `TrAccordion`), com
    3–5 *Do* e 3–5 *Don't* práticos, cobrindo casos adequados, restrições
    de layout e antipadrões comuns.
  - **Obrigatório**: cada `DoAndDontItem` deve incluir um exemplo prático
    (`example: Widget` visual e/ou `code: String` quando for um antipadrão
    de escala/API) exibido ao expandir o item no acordeão.
  - Não incluir aqui itens de acessibilidade; eles pertencem à aba
    Acessibilidade (ver Princípio 4).
- **Seção 3 — `Exemplos em Situações Reais`** (obrigatória, Princípio 3):
  - De **3 a 4 cards reais de aplicação** demonstrando o componente em
    contextos autênticos de produção (ex.: Resumo de Pedido/Checkout,
    Configurações de Conta, Painel de Métricas/KPIs, Barra de
    Metadados/Ações), com dados plausíveis e composição ao redor.
  - Proteja textos em `Row` com `Expanded` + `TextOverflow.ellipsis` para
    não estourar em telas estreitas.
- Não entra nesta aba: tabela de parâmetros, critérios WCAG detalhados nem
  assinatura completa da API.

#### 2. Variantes (`tabs/<name_component>_variants.dart`)

Classe: `final class <Componente>Variants extends ComponentVariantsTab<TrComponente>`.
Implementa o hook obrigatório `variants` (`List<DocumentationVariant<T>>`) e,
opcionalmente, `states` (`List<StateItem>`). A base renderiza:
- `DocumentationPage` com `title: '<Componente> — Variantes'`.
- Demonstrações visuais em `TrCard` de todas as variações reais do
  componente (construtores nomeados, tamanhos, estados e customizações via
  `*Style`), cada variante ancorada num mini contexto de uso quando fizer
  sentido (Princípio 3).
- Seção **`Catálogo de Variantes`** usando `VariantList` e `VariantItem` (e
  `StateList` quando houver estados interativos como hover/focus/disabled).
- Fronteira com a aba Código: Variantes mostra **como cada variação se
  parece**; a assinatura completa de cada construtor e parâmetro fica só na
  aba Código. Não duplicar a tabela de parâmetros nem snippets longos aqui.

#### 3. Código (`tabs/<name_component>_code.dart`)

Classe: `final class <Componente>Code extends ComponentCodeTab<TrComponente>`.
Implementa os hooks obrigatórios `snippets`, `constructors` e `parameters` (e
os opcionais `styleParameters`, `styleName` e `enums`). A base renderiza,
**nesta ordem**: exemplos de código primeiro, tabelas de referência da API
abaixo deles. A maioria dos desenvolvedores chega nesta aba querendo copiar
algo que funciona; quem já conhece o componente rola até as tabelas.

- `DocumentationPage` com `title: '<Componente> — Código'`.

**Parte A — Exemplos de código (`snippets`)**

Forneça `List<DocumentationCodeSnippet>` no hook `snippets` (a base
`ComponentCodeTab<T>` cuida da renderização e cópia), cobrindo no mínimo:

1. **Importação e uso básico**: o menor exemplo que compila e renderiza,
   incluindo o `import` do pacote.
2. **Um snippet por construtor nomeado** (quando existirem): cada construtor
   nomeado aparece em pelo menos um exemplo próprio, mostrando os
   parâmetros que o diferenciam do construtor padrão.
3. **Uso em situação real** (obrigatório, Princípio 3): pelo menos 1 snippet
   de cenário real de produto, de preferência o código de um dos exemplos
   da Visão Geral. Componente complexo ou interativo pede 2.
4. **Customização de estilo/tema** (quando houver `*Style`):
   `*Style.inherit(theme).copyWith(...)` ou o mecanismo real da classe.
5. **Acessibilidade** (quando aplicável): `semanticsLabel` ou o parâmetro
   equivalente, mostrando quando informar e quando omitir.

Regras dos snippets:
- Todo snippet deve ser **válido contra a API real**: nomes de parâmetros,
  tipos e construtores conferidos com o inventário da Etapa 1. Snippet é
  string e não passa pelo compilador, então a conferência é manual e
  obrigatória.
- Quando o mesmo código também é renderizado na página, prefira derivar o
  snippet do código real (ou manter os dois idênticos) para não divergirem.
- Snippets curtos e focados: um conceito por snippet, sem boilerplate de
  `MaterialApp` repetido.
- A cópia entrega o snippet Dart exato, sem título nem numeração de linha
  (Princípio 5).

**Parte B — Construtores (`constructors`)**

- Forneça `List<DocumentationConstructor>` no hook `constructors` (incluindo o
  construtor padrão com `isDefault: true` e todos os nomeados).
- A base `ComponentCodeTab<T>` decide automaticamente quando exibir a seção de
  construtores (omite quando há apenas o construtor padrão) e renderiza a
  tabela no padrão de `core/pages/`.
- Campos de cada `DocumentationConstructor`:
  - **`signature`**: assinatura curta (ex.: `TrButton.icon(...)`).
  - **`whenToUse`**: o caso de uso que justifica o construtor.
  - **`requiredParameters`**: lista dos parâmetros `required`/posicionais
    daquele construtor (vazia quando não houver).
  - **`differencesFromDefault`**: parâmetros exclusivos, parâmetros ausentes
    e padrões diferentes dos do construtor padrão.

**Parte C — Parâmetros (`parameters`)**

Forneça `List<DocumentationParameter>` no hook `parameters` com **um item para
cada parâmetro público de todos os construtores, sem duplicar** parâmetro
compartilhado (a base `ComponentCodeTab<T>` renderiza a tabela padrão de
`core/pages/`). Campos obrigatórios:

| Coluna | Conteúdo |
| --- | --- |
| **Parâmetro** | Nome exato, como aparece no código. |
| **Tipo** | Tipo exato, com genéricos e assinatura de callback/builder. |
| **Obrigatório** | `Sim` se for `required` ou posicional sem padrão; `Não` caso contrário. |
| **Aceita null** | `Sim` se o tipo for anulável; `Não` caso contrário. |
| **Valor padrão** | Literal exato do código (ex.: `false`, `TrSize.md`, `EdgeInsets.zero`). |
| **Disponível em** | Construtores que aceitam o parâmetro (só quando houver construtores nomeados; omitir a coluna se houver só o padrão). |
| **Descrição** | Breve descrição do que o parâmetro faz e quando usá-lo. |

Regras de preenchimento:
- **Tabela única é o padrão.** Tabela separada por construtor só é permitida
  quando os construtores tiverem APIs muito diferentes, com menos da metade
  dos parâmetros em comum; nesse caso, cada tabela segue as mesmas colunas,
  sem a coluna "Disponível em".
- **Ordem das linhas = ordem de declaração** no construtor (a mesma que o
  desenvolvedor vê no autocomplete da IDE), não ordem alfabética.
  Parâmetros exclusivos de construtores nomeados entram logo após os do
  construtor padrão, agrupados por construtor.
- **Obrigatório e Aceita null são independentes** e devem ser preenchidos
  separadamente: `required String? label` é Obrigatório `Sim` e Aceita null
  `Sim` (o chamador precisa passar o argumento, mas pode passar `null`).
- **Valor padrão quando não há literal no código**:
  - parâmetro anulável sem padrão explícito → `null (implícito)`;
  - `null` que cai para um token do tema → `null → colors.border do TrTheme`
    (nomear o token real);
  - valor calculado em inicializador/`assert` → descrever a regra
    (ex.: `derivado de size quando omitido`);
  - parâmetro obrigatório → `—` (não inventar padrão).
- **Descrição** explica efeito e uso, sem repetir o nome do parâmetro.
  Inclua restrições relevantes: `assert`s, dependência de outro parâmetro
  ("só tem efeito se `enabled` for `true`"), e quem é responsável pelo
  `dispose` em controllers/`FocusNode`.
- **`super.key`** não vira linha da tabela, salvo se o componente tratar a
  chave de forma especial; nesse caso, uma nota curta abaixo da tabela.
- **Parâmetro depreciado** continua na tabela, marcado como depreciado na
  descrição, com a alternativa recomendada.
- **Enum público** usado como parâmetro: liste os valores e o efeito de cada
  um, na descrição do parâmetro ou em uma mini-tabela
  **`Valores de <Enum>`** logo abaixo, quando houver mais de 3 valores.
- **Layout e responsividade**: delegados integralmente a `ComponentCodeTab<T>`
  em `example/lib/core/pages/` — não sobrescreva nem reimplemente a tabela na
  página do componente.

**Parte D — Propriedades do `*Style` (`styleParameters` e `styleName`)**

Quando existir classe `*Style`, forneça `List<DocumentationParameter>` no hook
`styleParameters` (e `styleName` se o nome diferir de `<Componente>Style`),
onde `defaultValue` nomeia o token de `TrTheme` usado como fallback quando a
propriedade é `null`. A base renderiza a tabela no mesmo padrão de `core/pages/`.

- Não entra nesta aba: explicação conceitual longa nem Do & Don't.

#### 4. Acessibilidade (`tabs/<name_component>_accessibility.dart`)

Classe: `final class <Componente>Accessibility extends ComponentAccessibilityTab<TrComponente>`.
Implementa os hooks obrigatórios `wcagRules` e `accessibilityDoAndDont` (e o
opcional `buildDemo(context)`). A base renderiza:
- `DocumentationPage` com `title: '<Componente> — Acessibilidade'`.
- Seção **`Critérios WCAG 2.1 AA Atendidos`** com `UsageRule` detalhando:
  - Semântica (ex.: `1.3.1 Informações e Relações`,
    `4.1.2 Nome, Papel, Valor`).
  - Contraste / tema claro e escuro (ex.: `1.4.11 Contraste Não Textual`
    ou `1.4.3 Contraste Mínimo`).
  - Teclado/foco/área de toque quando o componente for interativo.
  - Só cite critérios que o componente realmente atende, verificados no
    código (ex.: não citar foco/teclado para componente não interativo).
- Seção **`Boas Práticas (Do & Don't)`** com `DoAndDontList` **exclusivo de
  acessibilidade** (2–4 *Do* e 2–4 *Don't*), ex.: quando informar ou omitir
  `semanticsLabel`, não transmitir estado só por cor, manter área de toque
  mínima, não remover o foco visível.
  - Nenhum item repetido da lista de uso da Visão Geral (Princípio 4).
  - Cada item com exemplo prático (`example: Widget` e/ou `code: String`),
    como na Visão Geral.
- Quando aplicável, uma demonstração do comportamento com escala de texto
  ampliada e/ou navegação por teclado, em vez de apenas descrever.
- Não entra nesta aba: antipadrão de produto ou layout sem impacto de
  acessibilidade.

#### 5. Storybook (`tabs/<name_component>_storybook.dart`)

Classe: `final class <Componente>Storybook extends ComponentStorybookTab<TrComponente>`.
Implementa os hooks obrigatórios `contexts` (exatamente 3 contextos reais; a
base acrescenta o modo `Isolado` na `DocumentationStorybookSpec<T>`),
`scenarios` (4 a 6 cenários prontos) e `buildStorybook(context, spec)` (que
retorna um widget folha `StatefulWidget` com `storybook_ds`).
- Implemente seguindo `.agents/skills/create-new-storybook-ds/SKILL.md`:
  - Todos os construtores (`builders`) e atributos editáveis reais.
  - Seletor de **3 contextos reais + Isolado** direto no preview
    (obrigatório, Princípio 3).
  - **4 a 6 cenários prontos** em `extraAttributesConfigCustom`.
  - Exatamente **1** instância do componente alvo no preview.
  - Sempre envolver o preview dentro do device com um `Scaffold`
    (`backgroundColor: ds.colors.background`) para evitar linhas amarelas
    em `Text` e garantir ancestral `Material`.
  - Suporte a tema claro/escuro via `TrStorybookThemeMixin`.
- Não entra nesta aba: texto explicativo longo, que já está nas outras abas.

### Etapa 2.4 — Integrar no menu lateral e roteador (`example`)

Sempre que criar ou editar uma página de componente:
1. **Roteador (`example/lib/app_router.dart`)**: garanta que a rota do
   componente esteja registrada com o mesmo `routePath` de
   `ComponentDocumentationInfo`, instanciando `<Componente>Page(initialTabId: ...)`
   para suportar deep-link por `?tab=` e navegação entre abas.
2. **Menu lateral (`example/lib/presentation/widgets/documentation_sidebar.dart`)**:
   garanta que o componente esteja visível na categoria correta do menu
   lateral, apontando para a rota registrada.
3. **Navegação e abas**: valide que clicar no item do menu abre a página do
   componente e que todas as 5 abas (`Visão Geral`, `Variantes`, `Código`,
   `Acessibilidade` e `Storybook`) alternam sem exceções.

### Etapa 2.5 — Atualizar o `README.md` raiz (Live Demo)

Sempre que um novo componente for documentado (ou tiver sua rota atualizada):
1. Confira o `routePath` real registrado no roteador do app `example` e no
   `ComponentDocumentationInfo` da página.
2. Abra o `README.md` na raiz do repositório, localize a seção
   `## Componentes Trama_ui` e adicione (ou atualize) a linha do componente na
   categoria adequada, seguindo exatamente o formato da tabela:
   `| \`Tr<Componente>\` | <descrição curta> | [Variantes](https://trama-ui-demo.web.app/#/<routePath>?tab=variants) | [Código](https://trama-ui-demo.web.app/#/<routePath>?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/<routePath>?tab=accessibility) |`

### Etapa 3 — Conferência de paridade e dos exemplos reais (obrigatória)

Antes de validar, confronte a documentação com o inventário da Etapa 1 e
com os mínimos do Princípio 3:

- [ ] A página e as 5 abas estendem as classes base de `example/lib/core/pages/`
      usando apenas seus hooks e modelos tipados, sem reimplementar blocos de
      código ou tabelas manualmente.
- [ ] Nº de itens em `constructors` = nº de construtores públicos no fonte.
- [ ] Nº de itens em `parameters` = nº de parâmetros públicos distintos no
      fonte, sem faltar nenhum e sem nenhum inventado.
- [ ] Cada construtor nomeado tem pelo menos um snippet na aba Código e uma
      demonstração na aba Variantes.
- [ ] Obrigatoriedade, nulidade e valor padrão de cada `DocumentationParameter`
      conferem com a assinatura real.
- [ ] Todos os snippets em `snippets` contêm código Dart puro, válido contra a
      API real.
- [ ] Exemplos reais atingem os mínimos: 3–4 na Visão Geral, pelo menos 1
      snippet real no Código e 3 contextos reais no Storybook, todos com
      tela/fluxo nomeado e dados plausíveis, sem placeholder.
- [ ] Nenhum item de Do & Don't repetido entre Visão Geral e
      Acessibilidade.
- [ ] Playground e Storybook só expõem parâmetros que existem na API.
- [ ] O componente está visível no menu lateral (`documentation_sidebar.dart`),
      registrado no roteador (`app_router.dart` com suporte a `?tab=`), abre ao
      ser clicado e permite navegar entre todas as 5 abas.
- [ ] O componente está mapeado na tabela `## Componentes Trama_ui` do
      `README.md` raiz, com os links de `Variantes`, `Código` e
      `Acessibilidade` apontando para o `routePath` correto na Live Demo.

Se algum mínimo de exemplos reais não for atingido, volte e complete antes
de concluir. Liste os cenários reais criados no relatório final.

### Etapa 4 — Validar (obrigatório antes de concluir)

Formate e analise os arquivos criados/alterados:

```powershell
dart format example/lib/presentation/pages/<categoria>/<componente>/
cd example
flutter analyze lib/presentation/pages/<categoria>/<componente>/
```

Se um widget compartilhado foi estendido (`ParamRow`,
`DocumentationCodeBlock` ou o `TrJsonView`), analise também quem o usa:

```powershell
flutter analyze lib/presentation/widgets/ lib/presentation/pages/
```

Se houver testes de widget para a documentação ou storybook do componente,
execute também:

```powershell
flutter test test/...
```

Confira visualmente a página nos temas claro e escuro e em largura estreita
(tabela de parâmetros, snippets no `TrJsonView` e exemplos reais não podem
estourar nem ficar ilegíveis).

Só finalize quando `flutter analyze` retornar **0 issues**.

---

## Adoção deste padrão (status atual)

A arquitetura fechada em `example/lib/core/pages/` (junto com
`DocumentationCodeBlock`/`TrJsonView.code`, `ParamRow` estendido e
`DocumentationApiTable`) **já foi criada e validada**.

- **Novos componentes** devem nascer diretamente nesta arquitetura
  (`ComponentDocumentationPage<T>` + 5 abas em `tabs/`).
- **Componentes já documentados** migram **sob demanda**, um por vez, quando
  forem enriquecidos ou atualizados — sem migração gigante de uma vez.
- Não edite `example/lib/core/pages/` ao documentar um componente novo; use
  apenas os hooks das classes base.

---

## Checklist final de qualidade

- [ ] As 5 abas existem e seguem a nomenclatura padrão (`overview`,
      `variants`, `code`, `accessibility`, `storybook`), cada uma respondendo
      apenas à sua pergunta.
- [ ] A aba **Visão Geral** explica o componente, traz **Playground
      Interativo**, **Onde usar e onde não usar** (`DoAndDontList` de uso,
      3–5 *Do* e 3–5 *Don't* com exemplos) e **3–4 exemplos em situações
      reais**.
- [ ] A aba **Variantes** demonstra construtores, estilos customizados e
      `VariantList`, com mini contexto de uso, sem duplicar a tabela de
      parâmetros.
- [ ] A aba **Código** usa os hooks de `ComponentCodeTab<T>` (`snippets`,
      `constructors`, `parameters`, `styleParameters`, `enums`) sem
      reimplementar renderização manual; os snippets cobrem uso básico, um por
      construtor nomeado, pelo menos 1 situação real, estilo e acessibilidade.
- [ ] `constructors` lista o construtor padrão e todos os nomeados com quando
      usar, parâmetros obrigatórios e diferenças para o padrão.
- [ ] `parameters` lista todos os parâmetros públicos distintos na ordem de
      declaração, com tipo, obrigatório, aceita null, valor padrão,
      disponibilidade por construtor e descrição breve.
- [ ] `styleParameters` segue o mesmo formato, com o token de fallback nomeado
      (quando a classe de estilo existir).
- [ ] A aba **Acessibilidade** documenta WCAG 2.1 AA (`UsageRule`) e traz
      `DoAndDontList` exclusivo de acessibilidade (2–4 *Do* e 2–4 *Don't*),
      sem repetir itens da Visão Geral, com leitura nítida nos temas claro e
      escuro.
- [ ] A aba **Storybook** segue `create-new-storybook-ds` com **3 contextos
      reais + Isolado**, cenários prontos e `Scaffold` dentro do device (sem
      linhas amarelas).
- [ ] Os **exemplos em situações reais** atingem os mínimos obrigatórios em
      Visão Geral, Código e Storybook, sem placeholder nem componente isolado
      em card vazio.
- [ ] A conferência de paridade da Etapa 3 passou (contagens e assinaturas
      batem com o código-fonte).
- [ ] O componente está visível no menu lateral, navega corretamente para sua
      página ao ser clicado e permite alternar entre todas as 5 abas (incluindo
      via `?tab=`).
- [ ] O `README.md` raiz foi atualizado com o componente mapeado e os links da
      Live Demo apontando para o `routePath` correto.
- [ ] `flutter analyze` passou com **0 issues**.

---
name: create-new-componente-doc
description: >-
  Cria ou enriquece a documentação completa de um componente Flutter no app de
  exemplo (`example/lib/presentation/pages/<categoria>/<componente>/`) com as 5
  abas padrão: Visão Geral, Variantes, Código, Acessibilidade e Storybook.
  Sempre inclui explicação clara, diretrizes de onde usar e onde não usar
  (Do & Don't), playground interativo e exemplos em situações reais de
  aplicação, seguindo o padrão de referência de `layout/divider`.
---

# Create / Upgrade Component Documentation (`create-new-componente-doc`)

Skill para **criar** ou **enriquecer/padronizar** a documentação completa de um
componente no app `example` do `trama_ui`, tomando como referência canônica a
implementação em:

- `example/lib/presentation/pages/layout/divider/`
  - `divider_overview.dart` (**Visão Geral**)
  - `divider_variants.dart` (**Variantes**)
  - `divider_code.dart` (**Código**)
  - `divider_accessibility.dart` (**Acessibilidade**)
  - `divider_storybook.dart` (**Storybook**)

---

## Princípios obrigatórios

1. **Nunca documente no escuro**: leia primeiro o código-fonte real do
   componente alvo (`lib/src/components/<componente>/`), sua classe `*Style`,
   enums, construtores nomeados e comportamento de acessibilidade/tema.
2. **Estrutura completa de 5 abas**: todo componente documentado deve ter as 5
   abas padronizadas na pasta `example/lib/presentation/pages/<categoria>/<componente>/`:
   - `<componente>_overview.dart` — **Visão Geral**
   - `<componente>_variants.dart` — **Variantes**
   - `<componente>_code.dart` — **Código**
   - `<componente>_accessibility.dart` — **Acessibilidade**
   - `<componente>_storybook.dart` — **Storybook**
3. **Explicação clara + Onde usar e onde não usar**: a aba **Visão Geral** deve
   explicar o papel do componente na hierarquia/UX, como ele herda tokens do
   `TrTheme` e apresentar uma seção explícita **"Onde usar e onde não usar"**
   usando `DoAndDontList` (mínimo 2–3 *Do* e 2–3 *Don't* práticos).
4. **Exemplos em situações reais de aplicação**: evite apenas exemplos abstratos
   ou "Item 1 / Item 2". Demonstre o componente inserido em cenários reais de
   produto (ex.: resumo financeiro/checkout, card de configurações de conta,
   barra de métricas/KPIs, barra de metadados/ações, formulários reais, etc.).
5. **Contraste e suporte a tema claro e escuro**:
   - Derive todas as cores, bordas e espaçamentos de `TrTheme.of(context)`.
   - Nunca use `RichText` sem cor explícita (prefira `Text.rich` com
     `color: ds.colors.onSurface`), evitando texto escuro ilegível no tema dark.
   - Reutilize os widgets compartilhados em:
     - `example/lib/presentation/widgets/documentation_widgets.dart`
       (`DocumentationPage`, `ComponentSection`, `ParamRow`, `UsageRule`)
     - `example/lib/presentation/widgets/do_and_dont_widgets.dart`
       (`DoAndDontList`, `DoAndDontItem`, `DoAndDontType`, `VariantList`,
       `VariantItem`, `StateList`, `StateItem`)
6. **Storybook seguindo `create-new-storybook-ds`**: para a aba
   `<componente>_storybook.dart`, siga integralmente a skill
   `.agents/skills/create-new-storybook-ds/SKILL.md` (contextos reais + modo
   Isolado, cenários prontos em 1 clique, instância única do componente no
   preview e carregamento assíncrono em isolate quando aplicável).

---

## Fluxo de execução

### Etapa 0 — Identificar o componente e o modo

Verifique o que o usuário informou:
- **Modo Criar**: o usuário informou o componente (nome da classe `Tr*` ou
  caminho em `lib/src/components/...`) e a categoria (`layout`, `inputs`,
  `feedback`, `navigation`, `display`, etc.).
- **Modo Enriquecer / Padronizar**: o usuário informou a pasta de documentação
  existente em `example/lib/presentation/pages/<categoria>/<componente>/`.
- **Sem referência**: peça ao usuário qual componente deve ser documentado antes
  de gerar arquivos.

### Etapa 1 — Inspecionar o componente real e a referência

1. Leia o arquivo do componente em `lib/src/components/<componente>/` e sua
   classe de estilo (`*_style.dart`), extraindo:
   - Construtores padrão e nomeados.
   - Todos os parâmetros públicos, tipos e valores padrão.
   - Tokens de `TrTheme` consumidos (`colors`, `spacing`, `typography`,
     `borderRadius`).
   - Comportamento de acessibilidade (`Semantics`, `ExcludeSemantics`,
     `semanticsLabel`, foco/teclado, contraste).
2. Quando necessário, consulte a referência canônica em
   `example/lib/presentation/pages/layout/divider/` para manter consistência de
   layout, nomenclatura e densidade visual.

### Etapa 2 — Implementar as 5 abas

#### 1. Visão Geral (`<componente>_overview.dart`)
Classe: `<Componente>OverviewPage` (`StatefulWidget`).
Deve conter:
- `DocumentationPage` com:
  - `title`: nome do componente (ex.: `'TrDivider'`).
  - `description`: explicação clara do que o componente faz, seu papel na UI e
    como herda tokens do `TrTheme` (light/dark).
  - `componentPath`: caminho relativo em `lib/src/components/...`.
- **Seção 1 — `Playground Interativo`**:
  - Controles reais para alternar propriedades principais (orientação,
    variante, estado, espaçamento, espessura/tamanho) com preview imediato
    dentro de um `TrCard`.
- **Seção 2 — `Onde usar e onde não usar`**:
  - `DoAndDontList` (organizado com `TrAccordion`) com orientações práticas (3 *Do* e 3 *Don't*), cobrindo casos adequados, restrições de layout e antipadrões comuns.
  - **Obrigatório**: cada `DoAndDontItem` deve incluir um exemplo prático (`example: Widget` visual e/ou `code: String` quando for um antipadrão de escala/API) exibido ao expandir o item no acordeão.
- **Seção 3 — `Exemplos em Situações Reais`**:
  - De **3 a 4 cards reais de aplicação** demonstrando o componente em contextos
    autênticos de produção (ex.: Resumo de Pedido/Checkout, Configurações de
    Conta, Painel de Métricas/KPIs, Barra de Metadados/Ações).
  - Proteja textos em `Row` com `Expanded` + `TextOverflow.ellipsis` para não
    estourar em telas estreitas.

#### 2. Variantes (`<componente>_variants.dart`)
Classe: `<Componente>VariantsPage` (`StatelessWidget`).
Deve conter:
- `DocumentationPage` com `title: '<Componente> — Variantes'`.
- Demonstrações visuais em `TrCard` de todas as variações reais do componente
  (construtores nomeados, tamanhos, estados e customizações via `*Style`).
- Seção **`Catálogo de Variantes`** usando `VariantList` e `VariantItem` (e
  `StateList` quando houver estados interativos como hover/focus/disabled).

#### 3. Código (`<componente>_code.dart`)
Classe: `<Componente>CodePage` (`StatelessWidget`).
Deve conter:
- `DocumentationPage` com `title: '<Componente> — Código'`.
- Snippets copiáveis (`SelectableText` + `TrIconButton` com `Clipboard.setData`
  e `SnackBar` de confirmação) cobrindo:
  1. Uso básico.
  2. Uso em situação real (ex.: composição com `IntrinsicHeight`, `Row`, card,
     formulário ou estilo customizado).
  3. Uso avançado / acessibilidade (`semanticsLabel`, `*Style.inherit(theme).copyWith(...)`).
- Seção **`Parâmetros de <Componente>`** com `ParamRow` para cada parâmetro
  público (nome, tipo, valor padrão, descrição).
- Seção **`Propriedades de <Componente>Style`** (quando existir classe de
  estilo) documentando os tokens customizáveis.

#### 4. Acessibilidade (`<componente>_accessibility.dart`)
Classe: `<Componente>AccessibilityPage` (`StatelessWidget`).
Deve conter:
- `DocumentationPage` com `title: '<Componente> — Acessibilidade'`.
- Seção **`Critérios WCAG 2.1 AA Atendidos`** com `UsageRule` detalhando:
  - Semântica (ex.: `1.3.1 Informações e Relações`, `4.1.2 Nome, Papel, Valor`).
  - Contraste / tema claro e escuro (ex.: `1.4.11 Contraste Não Textual` ou
    `1.4.3 Contraste Mínimo`).
  - Teclado/foco/área de toque quando o componente for interativo.
- Seção **`Boas Práticas (Do & Don't)`** com `DoAndDontList` específico de
  acessibilidade (ex.: quando informar ou omitir `semanticsLabel`).

#### 5. Storybook (`<componente>_storybook.dart`)
Classe: `<Componente>StorybookPage` (`StatefulWidget`).
- Implemente seguindo `.agents/skills/create-new-storybook-ds/SKILL.md`:
  - Todos os construtores (`builders`) e atributos editáveis reais.
  - Seletor de **3 contextos reais + Isolado** direto no preview.
  - **4 a 6 cenários prontos** em `extraAttributesConfigCustom`.
  - Exatamente **1** instância do componente alvo no preview.
  - Sempre envolver o preview dentro do device com um `Scaffold` (`backgroundColor: ds.colors.background`) para evitar linhas amarelas em `Text` e garantir ancestral `Material`.
  - Suporte a tema claro/escuro via `TrStorybookThemeMixin`.

### Etapa 3 — Validar (obrigatório antes de concluir)

Execute no diretório `example/`:

```powershell
cd example
flutter analyze lib/presentation/pages/<categoria>/<componente>/
```

Se houver testes de widget para a documentação ou storybook do componente,
execute também:

```powershell
flutter test test/...
```

Só finalize quando `flutter analyze` retornar **0 issues**.

---

## Checklist final de qualidade

- [ ] As 5 abas existem e seguem a nomenclatura padrão (`overview`, `variants`, `code`, `accessibility`, `storybook`).
- [ ] A aba **Visão Geral** explica o componente, traz **Playground Interativo**, **Onde usar e onde não usar** (`DoAndDontList`) e **3+ exemplos em situações reais**.
- [ ] A aba **Variantes** demonstra construtores, estilos customizados e `VariantList`.
- [ ] A aba **Código** possui snippets copiáveis realistas e tabelas `ParamRow` fiéis à API real do componente e do `*Style`.
- [ ] A aba **Acessibilidade** documenta WCAG 2.1 AA (`UsageRule`) e `DoAndDontList`, com leitura nítida nos temas claro e escuro.
- [ ] A aba **Storybook** segue `create-new-storybook-ds` com contextos reais, cenários prontos e `Scaffold` dentro do device (sem linhas amarelas).
- [ ] `flutter analyze` passou com **0 issues**.

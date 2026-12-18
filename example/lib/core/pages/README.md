# Arquitetura de Páginas de Documentação (`example/lib/core/pages/`)

Núcleo fechado do padrão de documentação de componentes da `trama_ui`, aplicando
**Template Method** e **Open/Closed Principle (SOLID)**.

## 1. Desenho da Arquitetura e Open/Closed

- **Fechado para modificação**:
  - As classes base (`ComponentDocumentationPage<T>` e as 5 bases de aba) são
    `abstract base class` com `build` marcado com `@nonVirtual`.
  - Ordem das 5 abas, IDs (`overview`, `variants`, `code`, `accessibility`,
    `storybook`), rótulos, ícones, sincronização `?tab=`, títulos derivados de
    `ComponentDocumentationInfo`, ordem das seções internas e asserts de mínimos
    da skill `create-new-componente-doc` ficam centralizados neste núcleo.
  - **Regra de ouro**: documentar um componente novo **nunca** exige editar
    arquivos dentro de `example/lib/core/pages/`.
- **Aberto para extensão**:
  - Cada componente novo cria uma pasta em
    `example/lib/presentation/pages/<categoria>/<name_component>/` com
    subclasses `final class` que estendem as bases fixando o tipo real `T` do
    componente (ex.: `TrSearchField`, `TrDivider`) e preenchem os hooks
    abstratos.
  - Hooks opcionais (`states`, `styleParameters`, `styleName`, `enums`,
    `buildDemo`) possuem implementação padrão vazia/nula.

## 2. Estrutura Futura e Template Copiável

> **Aviso**: `TrSampleWidget` abaixo é um componente fictício apenas para
> demonstrar a forma da arquitetura. **Não** crie uma página real para ele.

```text
example/lib/presentation/pages/<categoria>/<name_component>/
  <name_component>_page.dart
  tabs/
    <name_component>_overview.dart
    <name_component>_variants.dart
    <name_component>_code.dart
    <name_component>_accessibility.dart
    <name_component>_storybook.dart
```

### `<name_component>_page.dart`

```dart
import 'package:trama_ui/trama_ui.dart';

import '../../../core/pages/component_documentation.dart';
import 'tabs/sample_widget_accessibility.dart';
import 'tabs/sample_widget_code.dart';
import 'tabs/sample_widget_overview.dart';
import 'tabs/sample_widget_storybook.dart';
import 'tabs/sample_widget_variants.dart';

const sampleWidgetInfo = ComponentDocumentationInfo(
  title: 'TrSampleWidget',
  description: 'Descrição clara do papel do componente e herança de TrTheme.',
  componentPath: 'lib/src/components/<categoria>/sample_widget/tr_sample_widget.dart',
  routePath: 'components/<categoria>/sample-widget',
);

final class SampleWidgetPage
    extends ComponentDocumentationPage<TrSampleWidget> {
  const SampleWidgetPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => sampleWidgetInfo;

  @override
  ComponentOverviewTab<TrSampleWidget> get overview =>
      const SampleWidgetOverview(info: sampleWidgetInfo);

  @override
  ComponentVariantsTab<TrSampleWidget> get variants =>
      const SampleWidgetVariants(info: sampleWidgetInfo);

  @override
  ComponentCodeTab<TrSampleWidget> get code =>
      const SampleWidgetCode(info: sampleWidgetInfo);

  @override
  ComponentAccessibilityTab<TrSampleWidget> get accessibility =>
      const SampleWidgetAccessibility(info: sampleWidgetInfo);

  @override
  ComponentStorybookTab<TrSampleWidget> get storybook =>
      const SampleWidgetStorybook(info: sampleWidgetInfo);
}
```

### `tabs/<name_component>_overview.dart`

```dart
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';

final class SampleWidgetOverview extends ComponentOverviewTab<TrSampleWidget> {
  const SampleWidgetOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _SamplePlayground();

  @override
  List<DocumentationDoAndDont<TrSampleWidget>> get usageDoAndDont => [
    // 3 a 5 itens Do e 3 a 5 itens Don't de uso/produto (cada um com example e/ou code).
  ];

  @override
  List<DocumentationExample<TrSampleWidget>> get realExamples => [
    // 3 a 4 exemplos em situações reais de uso.
  ];
}

class _SamplePlayground extends StatefulWidget {
  const _SamplePlayground();

  @override
  State<_SamplePlayground> createState() => _SamplePlaygroundState();
}

class _SamplePlaygroundState extends State<_SamplePlayground> {
  @override
  Widget build(BuildContext context) => const TrSampleWidget();
}
```

### `tabs/<name_component>_variants.dart`

```dart
import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';

final class SampleWidgetVariants extends ComponentVariantsTab<TrSampleWidget> {
  const SampleWidgetVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrSampleWidget>> get variants => [
    // Ao menos 1 variante tipada com DocumentationExample<TrSampleWidget>.
  ];

  // Opcional: sobrescreva `states` quando o componente tiver estados interativos.
}
```

### `tabs/<name_component>_code.dart`

```dart
import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';

final class SampleWidgetCode extends ComponentCodeTab<TrSampleWidget> {
  const SampleWidgetCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    // Mínimo: 1 basicUsage, 1 realScenario, e 1 namedConstructor por construtor nomeado.
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    // Construtor padrão (isDefault: true) e eventuais construtores nomeados.
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    // Todos os parâmetros públicos na ordem de declaração no fonte.
  ];

  // Opcionais: `styleParameters`, `styleName`, `enums`.
}
```

### `tabs/<name_component>_accessibility.dart`

```dart
import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';

final class SampleWidgetAccessibility
    extends ComponentAccessibilityTab<TrSampleWidget> {
  const SampleWidgetAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    // Critérios WCAG 2.1 AA realmente atendidos no código-fonte.
  ];

  @override
  List<DocumentationDoAndDont<TrSampleWidget>> get accessibilityDoAndDont => [
    // 2 a 4 itens Do e 2 a 4 itens Don't exclusivos de acessibilidade.
  ];

  // Opcional: sobrescreva `buildDemo(context)` para demonstração prática.
}
```

### `tabs/<name_component>_storybook.dart`

```dart
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';

final class SampleWidgetStorybook
    extends ComponentStorybookTab<TrSampleWidget> {
  const SampleWidgetStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrSampleWidget>> get contexts => [
    // Exatamente 3 contextos reais (o modo Isolado é acrescentado pela base).
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    // 4 a 6 cenários prontos.
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrSampleWidget> spec,
  ) {
    return _SampleStorybookView(spec: spec);
  }
}

class _SampleStorybookView extends StatefulWidget {
  const _SampleStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrSampleWidget> spec;

  @override
  State<_SampleStorybookView> createState() => _SampleStorybookViewState();
}

class _SampleStorybookViewState extends State<_SampleStorybookView> {
  @override
  Widget build(BuildContext context) {
    // Implementação com `storybook_ds` seguindo `create-new-storybook-ds`.
    return const SizedBox.shrink();
  }
}
```

## 3. Correspondência entre Regras da Skill e Mecanismo de Garantia

| Regra da skill `create-new-componente-doc` | Onde é garantida |
| --- | --- |
| 5 abas obrigatórias em ordem fixa, com IDs, rótulos e ícones canônicos | **Compilador** (`ComponentDocumentationPage<T>` com `@nonVirtual build`) + **Teste** |
| Todas as 5 abas tipadas para o mesmo componente `T` | **Compilador** (parâmetro genérico `T extends Widget`) |
| Exemplos, variantes e contextos instanciam o componente real `T` | **Compilador** (`T Function(BuildContext)` e `Widget Function(BuildContext, T)`) |
| `info` consistente entre página e as 5 abas | **Assert em debug** (`ComponentDocumentationPage.build`) + **Teste** |
| `DocumentationParameter` sempre declara obrigatoriedade e nulidade separadas | **Compilador** (`required bool isRequired`, `required bool acceptsNull`) |
| Cada `DocumentationDoAndDont` possui `example` e/ou `code` | **Assert em debug** (construtor de `DocumentationDoAndDont`) + **Teste** |
| Visão Geral: 3–5 Do, 3–5 Don't e 3–4 exemplos reais | **Assert em debug** (`ComponentOverviewTab.build`) + **Teste** |
| Variantes: ao menos 1 variante, sem tabela de parâmetros | **Assert em debug** + **Template fechado** (`ComponentVariantsTab.build`) |
| Código: snippets com `DocumentationCodeBlock`/`TrJsonView`, `basicUsage` + `realScenario`, 1 snippet por construtor nomeado, sem parâmetro duplicado, tabela de construtores só quando há nomeado | **Assert em debug** + **Template fechado** (`ComponentCodeTab.build`) + **Teste** |
| Tabela de API responsiva sem rolagem horizontal | **Template fechado** (`DocumentationApiTable`) + **Teste** (largura estreita) |
| Acessibilidade: ao menos 1 regra WCAG, 2–4 Do e 2–4 Don't | **Assert em debug** (`ComponentAccessibilityTab.build`) + **Teste** |
| Storybook: exatamente 3 contextos reais (+ `Isolado` pela base) e 4–6 cenários | **Assert em debug** (`ComponentStorybookTab.build`) + **Teste** |
| Inventário fiel da API contra o código-fonte do componente | **Conferência manual** (Etapa 1 e Etapa 3 da skill) |
| Realismo dos cenários (sem placeholder / Lorem ipsum) | **Conferência manual** |
| Validade dos snippets Dart contra a API real | **Conferência manual** |
| Não duplicação semântica de Do & Don't entre Visão Geral e Acessibilidade | **Conferência manual** |

## 4. O que a Arquitetura Não Garante Sozinha

Mesmo com o núcleo fechando estrutura, tipagem e mínimos quantitativos, continua
sendo responsabilidade de quem documenta:

1. **Inventário fiel da API**: conferir no código-fonte real (`lib/src/components/...`)
   todos os construtores, parâmetros, tipos, padrões e tokens de fallback.
2. **Qualidade e realismo dos cenários**: garantir telas/fluxos nomeados e dados
   plausíveis, sem placeholders genéricos.
3. **Validade dos snippets Dart**: como snippets são `String`, conferir nomes de
   parâmetros, tipos e construtores contra a API real.
4. **Não duplicação de Do & Don't**: manter diretrizes de uso/produto na Visão
   Geral e diretrizes de acessibilidade na aba Acessibilidade, sem repetição.

## 5. Regra de Evolução do Núcleo

- **Extensão compatível**: qualquer novo hook adicionado às bases de página ou
  aba deve entrar como **opcional com implementação padrão** (ex.: lista vazia
  ou `null`), para não quebrar subclasses já migradas.
- **Mudança incompatível**: alterações em assinaturas obrigatórias, ordem de
  seções ou contratos de modelos exigem **migração planejada** de todas as
  páginas que já estendem o núcleo.

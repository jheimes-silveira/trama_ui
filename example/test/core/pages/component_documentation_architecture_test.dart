import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/core/pages/component_documentation.dart';
import 'package:trama_ui_example/presentation/widgets/component_doc_tabs_scaffold.dart';

/// Componente falso definido exclusivamente nos testes da arquitetura.
class _FakeComponent extends StatelessWidget {
  const _FakeComponent({this.label = 'Componente Falso'});

  final String label;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Text(
      label,
      style: ds.typography.bodyMedium.copyWith(color: ds.colors.onSurface),
    );
  }
}

const _fakeInfo = ComponentDocumentationInfo(
  title: 'TrFakeComponent',
  description: 'Componente falso para validar a arquitetura core/pages.',
  componentPath: 'lib/src/components/fake/tr_fake_component.dart',
  routePath: 'components/fake',
);

const _divergentInfo = ComponentDocumentationInfo(
  title: 'TrOutroComponent',
  description: 'Info divergente.',
  componentPath: 'lib/src/components/outro/tr_outro.dart',
  routePath: 'components/outro',
);

List<DocumentationDoAndDont<_FakeComponent>> _buildDoAndDont({
  required int doCount,
  required int dontCount,
  String prefix = 'Uso',
}) {
  return <DocumentationDoAndDont<_FakeComponent>>[
    for (var i = 1; i <= doCount; i++)
      DocumentationDoAndDont<_FakeComponent>(
        type: DoAndDontType.do_,
        title: '$prefix Do $i',
        description: 'Descrição recomendada $i.',
        example: DocumentationExample<_FakeComponent>(
          title: 'Exemplo Do $i',
          description: 'Cenário recomendado $i.',
          componentBuilder: (_) => _FakeComponent(label: 'Do $i'),
        ),
      ),
    for (var i = 1; i <= dontCount; i++)
      DocumentationDoAndDont<_FakeComponent>(
        type: DoAndDontType.dont_,
        title: '$prefix Don\'t $i',
        description: 'Descrição a evitar $i.',
        code: 'const _FakeComponent(label: "Evite $i");',
      ),
  ];
}

List<DocumentationExample<_FakeComponent>> _buildRealExamples(int count) {
  return <DocumentationExample<_FakeComponent>>[
    for (var i = 1; i <= count; i++)
      DocumentationExample<_FakeComponent>(
        title: 'Cenário Real $i',
        description: 'Fluxo realista de produto $i.',
        componentBuilder: (_) => _FakeComponent(label: 'Real $i'),
        contextBuilder: (context, component) => Row(
          children: [
            const Text('Contexto: '),
            Expanded(child: component),
          ],
        ),
      ),
  ];
}

List<DocumentationStorybookContext<_FakeComponent>> _buildStorybookContexts(
  int count,
) {
  return <DocumentationStorybookContext<_FakeComponent>>[
    for (var i = 1; i <= count; i++)
      DocumentationStorybookContext<_FakeComponent>(
        id: 'ctx_$i',
        label: 'Contexto $i',
        caption: 'Papel no contexto $i.',
        contextBuilder: (context, component) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [Text('Header $i'), component],
        ),
      ),
  ];
}

List<DocumentationStorybookScenario> _buildStorybookScenarios(int count) {
  return <DocumentationStorybookScenario>[
    for (var i = 1; i <= count; i++)
      DocumentationStorybookScenario(
        name: 'Cenário $i',
        description: 'Descrição do cenário pronto $i.',
      ),
  ];
}

final class _FakeOverviewTab extends ComponentOverviewTab<_FakeComponent> {
  const _FakeOverviewTab({
    required super.info,
    this.doCount = 3,
    this.exampleCount = 3,
  });

  final int doCount;
  final int exampleCount;

  @override
  Widget buildPlayground(BuildContext context) {
    return const _FakeComponent(label: 'Playground Fake');
  }

  @override
  List<DocumentationDoAndDont<_FakeComponent>> get usageDoAndDont =>
      _buildDoAndDont(doCount: doCount, dontCount: 3);

  @override
  List<DocumentationExample<_FakeComponent>> get realExamples =>
      _buildRealExamples(exampleCount);
}

final class _FakeVariantsTab extends ComponentVariantsTab<_FakeComponent> {
  const _FakeVariantsTab({
    required super.info,
    this.stateItems = const <StateItem>[],
  });

  final List<StateItem> stateItems;

  @override
  List<DocumentationVariant<_FakeComponent>> get variants => [
    for (var i = 1; i <= 2; i++)
      DocumentationVariant<_FakeComponent>(
        name: 'Variante $i',
        description: 'Descrição da variante $i.',
        example: DocumentationExample<_FakeComponent>(
          title: 'Preview Variante $i',
          description: 'Mini contexto da variante $i.',
          componentBuilder: (_) => _FakeComponent(label: 'Variante $i'),
          contextBuilder: (_, component) =>
              Container(key: ValueKey('variant-wrapper-$i'), child: component),
        ),
      ),
  ];

  @override
  List<StateItem> get states => stateItems;
}

final class _FakeCodeTab extends ComponentCodeTab<_FakeComponent> {
  const _FakeCodeTab({
    required super.info,
    required this.snippetItems,
    required this.constructorItems,
    required this.parameterItems,
  });

  final List<DocumentationCodeSnippet> snippetItems;
  final List<DocumentationConstructor> constructorItems;
  final List<DocumentationParameter> parameterItems;

  @override
  List<DocumentationCodeSnippet> get snippets => snippetItems;

  @override
  List<DocumentationConstructor> get constructors => constructorItems;

  @override
  List<DocumentationParameter> get parameters => parameterItems;
}

final class _FakeAccessibilityTab
    extends ComponentAccessibilityTab<_FakeComponent> {
  const _FakeAccessibilityTab({
    required super.info,
    this.dontCount = 2,
    this.includeDemo = false,
  });

  final int dontCount;
  final bool includeDemo;

  @override
  List<DocumentationWcagRule> get wcagRules => const <DocumentationWcagRule>[
    DocumentationWcagRule(
      criterion: '1.4.3',
      title: 'Contraste Mínimo',
      description: 'Usa tokens de TrTheme com contraste adequado.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<_FakeComponent>> get accessibilityDoAndDont =>
      _buildDoAndDont(doCount: 2, dontCount: dontCount, prefix: 'A11y');

  @override
  Widget? buildDemo(BuildContext context) {
    if (!includeDemo) {
      return null;
    }
    return const _FakeComponent(label: 'Demo A11y');
  }
}

final class _FakeStorybookTab extends ComponentStorybookTab<_FakeComponent> {
  const _FakeStorybookTab({
    required super.info,
    this.contextCount = 3,
    this.scenarioCount = 4,
    this.onSpecBuilt,
  });

  final int contextCount;
  final int scenarioCount;
  final void Function(DocumentationStorybookSpec<_FakeComponent> spec)?
  onSpecBuilt;

  @override
  List<DocumentationStorybookContext<_FakeComponent>> get contexts =>
      _buildStorybookContexts(contextCount);

  @override
  List<DocumentationStorybookScenario> get scenarios =>
      _buildStorybookScenarios(scenarioCount);

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<_FakeComponent> spec,
  ) {
    onSpecBuilt?.call(spec);
    return Column(
      children: [
        for (final ctx in spec.contexts)
          ctx.contextBuilder(
            context,
            _FakeComponent(label: 'Story ${ctx.label}'),
          ),
      ],
    );
  }
}

final class _FakeDocumentationPage
    extends ComponentDocumentationPage<_FakeComponent> {
  const _FakeDocumentationPage({
    super.initialTabId,
    this.overviewTab = const _FakeOverviewTab(info: _fakeInfo),
    this.variantsTab = const _FakeVariantsTab(info: _fakeInfo),
    this.codeTab = const _FakeCodeTab(
      info: _fakeInfo,
      snippetItems: _validSnippetsWithNamed,
      constructorItems: _validConstructorsWithNamed,
      parameterItems: _validParameters,
    ),
    this.accessibilityTab = const _FakeAccessibilityTab(info: _fakeInfo),
    this.storybookTab = const _FakeStorybookTab(info: _fakeInfo),
  });

  final ComponentOverviewTab<_FakeComponent> overviewTab;
  final ComponentVariantsTab<_FakeComponent> variantsTab;
  final ComponentCodeTab<_FakeComponent> codeTab;
  final ComponentAccessibilityTab<_FakeComponent> accessibilityTab;
  final ComponentStorybookTab<_FakeComponent> storybookTab;

  @override
  ComponentDocumentationInfo get info => _fakeInfo;

  @override
  ComponentOverviewTab<_FakeComponent> get overview => overviewTab;

  @override
  ComponentVariantsTab<_FakeComponent> get variants => variantsTab;

  @override
  ComponentCodeTab<_FakeComponent> get code => codeTab;

  @override
  ComponentAccessibilityTab<_FakeComponent> get accessibility =>
      accessibilityTab;

  @override
  ComponentStorybookTab<_FakeComponent> get storybook => storybookTab;
}

const _validSnippetsWithNamed = <DocumentationCodeSnippet>[
  DocumentationCodeSnippet(
    title: 'Uso básico',
    code: 'const TrFakeComponent();',
    kind: DocumentationSnippetKind.basicUsage,
  ),
  DocumentationCodeSnippet(
    title: 'Construtor compact',
    code: 'const TrFakeComponent.compact();',
    kind: DocumentationSnippetKind.namedConstructor,
    constructorName: 'compact',
  ),
  DocumentationCodeSnippet(
    title: 'Cenário real de checkout',
    code: 'const TrFakeComponent(label: "Total");',
    kind: DocumentationSnippetKind.realScenario,
  ),
];

const _validConstructorsWithNamed = <DocumentationConstructor>[
  DocumentationConstructor(
    signature: 'TrFakeComponent(...)',
    whenToUse: 'Uso padrão em telas de detalhe.',
    differencesFromDefault: 'Construtor padrão.',
    isDefault: true,
  ),
  DocumentationConstructor(
    name: 'compact',
    signature: 'TrFakeComponent.compact(...)',
    whenToUse: 'Listas densas.',
    requiredParameters: <String>['label'],
    differencesFromDefault: 'Reduz padding interno.',
  ),
];

const _validParameters = <DocumentationParameter>[
  DocumentationParameter(
    name: 'label',
    type: 'String',
    isRequired: true,
    acceptsNull: false,
    defaultValue: '—',
    availableIn: <String>['Todos'],
    description: 'Texto principal exibido pelo componente.',
  ),
  DocumentationParameter(
    name: 'semanticsLabel',
    type: 'String?',
    isRequired: false,
    acceptsNull: true,
    defaultValue: 'null (implícito)',
    availableIn: <String>['TrFakeComponent()'],
    description: 'Rótulo semântico opcional para leitores de tela.',
  ),
];

Widget _wrapApp(Widget child, {ThemeMode themeMode = ThemeMode.light}) {
  return MaterialApp(
    theme: TrTheme.light(),
    darkTheme: TrTheme.dark(),
    themeMode: themeMode,
    home: child,
  );
}

void main() {
  group('ComponentDocumentationPage', () {
    testWidgets(
      'renderiza as 5 abas na ordem, ids e labels fixos e respeita initialTabId',
      (tester) async {
        const page = _FakeDocumentationPage(initialTabId: 'code');
        expect(page.componentType, equals(_FakeComponent));

        await tester.pumpWidget(_wrapApp(page));
        await tester.pumpAndSettle();

        final scaffold = tester.widget<ComponentDocTabsScaffold>(
          find.byType(ComponentDocTabsScaffold),
        );
        expect(
          scaffold.tabs.map((t) => t.id).toList(),
          equals(<String>[
            'overview',
            'variants',
            'code',
            'accessibility',
            'storybook',
          ]),
        );
        expect(
          scaffold.tabs.map((t) => t.label).toList(),
          equals(<String>[
            'Visão Geral',
            'Variantes',
            'Código',
            'Acessibilidade',
            'Storybook',
          ]),
        );

        // Respeita initialTabId: 'code' abre diretamente na aba Código.
        expect(find.text('TrFakeComponent — Código'), findsOneWidget);
      },
    );

    testWidgets('dispara assert quando info de uma aba diverge da página', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrapApp(
          const _FakeDocumentationPage(
            overviewTab: _FakeOverviewTab(info: _divergentInfo),
          ),
        ),
      );

      final error = tester.takeException();
      expect(error, isA<AssertionError>());
      expect(error.toString(), contains('overview.info diverge'));
    });
  });

  group('Ordem de seções, títulos derivados e builders tipados', () {
    testWidgets(
      'Visão Geral renderiza seções na ordem fixa e exemplos tipados',
      (tester) async {
        await tester.pumpWidget(
          _wrapApp(const _FakeDocumentationPage(initialTabId: 'overview')),
        );
        await tester.pumpAndSettle();

        expect(find.text('TrFakeComponent'), findsOneWidget);
        expect(find.text('Playground Interativo'), findsOneWidget);
        expect(find.text('Onde usar e onde não usar'), findsOneWidget);
        expect(find.text('Exemplos em Situações Reais'), findsOneWidget);

        final playgroundY = tester
            .getTopLeft(find.text('Playground Interativo'))
            .dy;
        final doDontY = tester
            .getTopLeft(find.text('Onde usar e onde não usar'))
            .dy;
        final examplesY = tester
            .getTopLeft(find.text('Exemplos em Situações Reais'))
            .dy;
        expect(playgroundY, lessThan(doDontY));
        expect(doDontY, lessThan(examplesY));

        // Builders tipados renderizam instâncias de _FakeComponent.
        expect(find.byType(_FakeComponent), findsWidgets);
        expect(find.text('Real 1'), findsOneWidget);
        expect(find.text('Real 2'), findsOneWidget);
        expect(find.text('Real 3'), findsOneWidget);
      },
    );

    testWidgets(
      'Variantes renderiza cards tipados, catálogo e estados opcionais',
      (tester) async {
        await tester.pumpWidget(
          _wrapApp(
            const _FakeDocumentationPage(
              initialTabId: 'variants',
              variantsTab: _FakeVariantsTab(
                info: _fakeInfo,
                stateItems: <StateItem>[
                  StateItem(
                    name: 'disabled',
                    description: 'Estado desabilitado.',
                  ),
                ],
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('TrFakeComponent — Variantes'), findsOneWidget);
        expect(find.byKey(const ValueKey('variant-wrapper-1')), findsOneWidget);
        expect(find.byKey(const ValueKey('variant-wrapper-2')), findsOneWidget);
        expect(find.text('Catálogo de Variantes'), findsOneWidget);
        expect(find.text('Estados'), findsOneWidget);
      },
    );

    testWidgets('Acessibilidade renderiza WCAG, Do & Don\'t e demo opcional', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrapApp(
          const _FakeDocumentationPage(
            initialTabId: 'accessibility',
            accessibilityTab: _FakeAccessibilityTab(
              info: _fakeInfo,
              includeDemo: true,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('TrFakeComponent — Acessibilidade'), findsOneWidget);
      expect(find.text('Critérios WCAG 2.1 AA Atendidos'), findsOneWidget);
      expect(find.text('Boas Práticas (Do & Don\'t)'), findsOneWidget);
      expect(find.text('Demonstração de Acessibilidade'), findsOneWidget);
      expect(find.text('Demo A11y'), findsOneWidget);
    });

    testWidgets('Storybook acrescenta contexto Isolado e entrega 4 contextos', (
      tester,
    ) async {
      DocumentationStorybookSpec<_FakeComponent>? capturedSpec;

      await tester.pumpWidget(
        _wrapApp(
          _FakeDocumentationPage(
            initialTabId: 'storybook',
            storybookTab: _FakeStorybookTab(
              info: _fakeInfo,
              onSpecBuilt: (spec) => capturedSpec = spec,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(capturedSpec, isNotNull);
      expect(capturedSpec!.contexts, hasLength(4));
      expect(capturedSpec!.contexts.last.id, equals('standalone'));
      expect(capturedSpec!.contexts.last.label, equals('Isolado'));
      expect(capturedSpec!.scenarios, hasLength(4));
      expect(find.text('Story Isolado'), findsOneWidget);
    });
  });

  group('Aba Código — snippets, construtores e tabela de parâmetros', () {
    testWidgets(
      'renderiza DocumentationCodeBlock, tabela de construtores com nomeado e parâmetros completos',
      (tester) async {
        await tester.pumpWidget(
          _wrapApp(const _FakeDocumentationPage(initialTabId: 'code')),
        );
        await tester.pumpAndSettle();

        expect(find.byType(DocumentationCodeBlock), findsNWidgets(3));
        expect(find.text('Construtores de TrFakeComponent'), findsOneWidget);
        expect(find.text('Parâmetros de TrFakeComponent'), findsOneWidget);
        expect(find.byType(TrTable<DocumentationConstructor>), findsOneWidget);
        expect(find.byType(TrTable<DocumentationParameter>), findsOneWidget);
        expect(find.text('Obrigatório'), findsWidgets);
        expect(find.text('Aceita null'), findsWidgets);
        expect(find.text('Disponível em'), findsWidgets);
        expect(find.text('Sim'), findsWidgets);
        expect(find.text('Não'), findsWidgets);
        expect(find.text('Todos'), findsWidgets);
      },
    );

    testWidgets(
      'omite tabela de construtores quando há apenas construtor padrão',
      (tester) async {
        await tester.pumpWidget(
          _wrapApp(
            const _FakeDocumentationPage(
              initialTabId: 'code',
              codeTab: _FakeCodeTab(
                info: _fakeInfo,
                snippetItems: <DocumentationCodeSnippet>[
                  DocumentationCodeSnippet(
                    title: 'Uso básico',
                    code: 'const TrFakeComponent();',
                    kind: DocumentationSnippetKind.basicUsage,
                  ),
                  DocumentationCodeSnippet(
                    title: 'Cenário real',
                    code: 'const TrFakeComponent(label: "Pedido");',
                    kind: DocumentationSnippetKind.realScenario,
                  ),
                ],
                constructorItems: <DocumentationConstructor>[
                  DocumentationConstructor(
                    signature: 'TrFakeComponent(...)',
                    whenToUse: 'Uso padrão.',
                    differencesFromDefault: 'Construtor padrão.',
                    isDefault: true,
                  ),
                ],
                parameterItems: _validParameters,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Construtores de TrFakeComponent'), findsNothing);
        expect(find.text('Parâmetros de TrFakeComponent'), findsOneWidget);
      },
    );
  });

  group('Asserts em debug das regras da skill', () {
    testWidgets('Visão Geral falha com exemplos reais fora de 3 a 4', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrapApp(
          const _FakeDocumentationPage(
            initialTabId: 'overview',
            overviewTab: _FakeOverviewTab(info: _fakeInfo, exampleCount: 2),
          ),
        ),
      );
      expect(tester.takeException(), isA<AssertionError>());
    });

    testWidgets('Visão Geral falha com Do & Don\'t de uso fora de 3 a 5', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrapApp(
          const _FakeDocumentationPage(
            initialTabId: 'overview',
            overviewTab: _FakeOverviewTab(info: _fakeInfo, doCount: 2),
          ),
        ),
      );
      expect(tester.takeException(), isA<AssertionError>());
    });

    testWidgets('Acessibilidade falha com Do & Don\'t fora de 2 a 4', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrapApp(
          const _FakeDocumentationPage(
            initialTabId: 'accessibility',
            accessibilityTab: _FakeAccessibilityTab(
              info: _fakeInfo,
              dontCount: 1,
            ),
          ),
        ),
      );
      expect(tester.takeException(), isA<AssertionError>());
    });

    testWidgets('Storybook falha com contextos diferentes de 3', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrapApp(
          const _FakeDocumentationPage(
            initialTabId: 'storybook',
            storybookTab: _FakeStorybookTab(info: _fakeInfo, contextCount: 2),
          ),
        ),
      );
      expect(tester.takeException(), isA<AssertionError>());
    });

    testWidgets('Storybook falha com cenários fora de 4 a 6', (tester) async {
      await tester.pumpWidget(
        _wrapApp(
          const _FakeDocumentationPage(
            initialTabId: 'storybook',
            storybookTab: _FakeStorybookTab(info: _fakeInfo, scenarioCount: 3),
          ),
        ),
      );
      expect(tester.takeException(), isA<AssertionError>());
    });

    testWidgets('Código falha sem snippet de uso básico', (tester) async {
      await tester.pumpWidget(
        _wrapApp(
          const _FakeDocumentationPage(
            initialTabId: 'code',
            codeTab: _FakeCodeTab(
              info: _fakeInfo,
              snippetItems: <DocumentationCodeSnippet>[
                DocumentationCodeSnippet(
                  title: 'Cenário real',
                  code: 'const TrFakeComponent();',
                  kind: DocumentationSnippetKind.realScenario,
                ),
              ],
              constructorItems: <DocumentationConstructor>[
                DocumentationConstructor(
                  signature: 'TrFakeComponent()',
                  whenToUse: 'Padrão',
                  differencesFromDefault: 'Padrão',
                  isDefault: true,
                ),
              ],
              parameterItems: _validParameters,
            ),
          ),
        ),
      );
      expect(tester.takeException(), isA<AssertionError>());
    });

    testWidgets('Código falha sem snippet de situação real', (tester) async {
      await tester.pumpWidget(
        _wrapApp(
          const _FakeDocumentationPage(
            initialTabId: 'code',
            codeTab: _FakeCodeTab(
              info: _fakeInfo,
              snippetItems: <DocumentationCodeSnippet>[
                DocumentationCodeSnippet(
                  title: 'Uso básico',
                  code: 'const TrFakeComponent();',
                  kind: DocumentationSnippetKind.basicUsage,
                ),
              ],
              constructorItems: <DocumentationConstructor>[
                DocumentationConstructor(
                  signature: 'TrFakeComponent()',
                  whenToUse: 'Padrão',
                  differencesFromDefault: 'Padrão',
                  isDefault: true,
                ),
              ],
              parameterItems: _validParameters,
            ),
          ),
        ),
      );
      expect(tester.takeException(), isA<AssertionError>());
    });

    testWidgets('Código falha quando construtor nomeado não tem snippet', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrapApp(
          const _FakeDocumentationPage(
            initialTabId: 'code',
            codeTab: _FakeCodeTab(
              info: _fakeInfo,
              snippetItems: <DocumentationCodeSnippet>[
                DocumentationCodeSnippet(
                  title: 'Uso básico',
                  code: 'const TrFakeComponent();',
                  kind: DocumentationSnippetKind.basicUsage,
                ),
                DocumentationCodeSnippet(
                  title: 'Cenário real',
                  code: 'const TrFakeComponent();',
                  kind: DocumentationSnippetKind.realScenario,
                ),
              ],
              constructorItems: _validConstructorsWithNamed,
              parameterItems: _validParameters,
            ),
          ),
        ),
      );
      expect(tester.takeException(), isA<AssertionError>());
    });

    testWidgets('Código falha quando há parâmetro duplicado', (tester) async {
      await tester.pumpWidget(
        _wrapApp(
          _FakeDocumentationPage(
            initialTabId: 'code',
            codeTab: _FakeCodeTab(
              info: _fakeInfo,
              snippetItems: _validSnippetsWithNamed,
              constructorItems: _validConstructorsWithNamed,
              parameterItems: <DocumentationParameter>[
                _validParameters.first,
                _validParameters.first,
              ],
            ),
          ),
        ),
      );
      expect(tester.takeException(), isA<AssertionError>());
    });
  });

  group('Responsividade em largura estreita e temas claro/escuro', () {
    for (final mode in <ThemeMode>[ThemeMode.light, ThemeMode.dark]) {
      testWidgets(
        'renderiza todas as abas em largura estreita (360px) sem overflow no tema ${mode.name}',
        (tester) async {
          tester.view.physicalSize = const Size(360, 800);
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() {
            tester.view.resetPhysicalSize();
            tester.view.resetDevicePixelRatio();
          });

          for (final tabId in <String>[
            'overview',
            'variants',
            'code',
            'accessibility',
            'storybook',
          ]) {
            await tester.pumpWidget(
              _wrapApp(
                _FakeDocumentationPage(initialTabId: tabId),
                themeMode: mode,
              ),
            );
            await tester.pumpAndSettle();

            expect(
              tester.takeException(),
              isNull,
              reason: 'Exceção/overflow na aba $tabId (${mode.name})',
            );
          }
        },
      );
    }
  });
}

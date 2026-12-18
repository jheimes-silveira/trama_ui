import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrScaffold`.
final class ScaffoldCode extends ComponentCodeTab<TrScaffold> {
  /// Cria uma [ScaffoldCode].
  const ScaffoldCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrScaffold(
  header: const Text('Minha Tela'),
  childPad: true,
  child: const Center(child: Text('Conteúdo principal')),
)''',
    ),
    DocumentationCodeSnippet(
      title:
          'Situação real — Painel administrativo com sidebar, header e footer',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrScaffold(
  sidebar: const SizedBox(width: 240, child: NavigationMenu()),
  header: const PageHeader(title: 'Pedidos'),
  footer: const PageFooter(summary: '128 pedidos ativos'),
  childPad: true,
  child: const OrdersTable(),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Customização de estilo via TrScaffoldStyle',
      kind: DocumentationSnippetKind.styling,
      code: '''
final ds = TrTheme.of(context);

TrScaffold(
  style: TrScaffoldStyle.inherit(ds).copyWith(
    backgroundColor: ds.colors.surface,
    childPadding: EdgeInsets.symmetric(horizontal: ds.spacing.lg),
  ),
  childPad: true,
  child: const MyContent(),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Acessibilidade — Navegação com drawer e callbacks',
      kind: DocumentationSnippetKind.accessibility,
      code: '''
TrScaffold(
  drawer: const Drawer(child: AppNavigationList()),
  onDrawerChanged: (isOpened) {
    // Atualiza estado ou anuncia mudança quando necessário
  },
  child: const MainContent(),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrScaffold({body, child, ...})',
      whenToUse:
          'Estrutura principal de página com slots de layout e integração de '
          'barras/drawers do Trama UI. Exige body ou child.',
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'body',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (exige body ou child)',
      description: 'Conteúdo principal da tela (alias de child).',
    ),
    DocumentationParameter(
      name: 'child',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (exige body ou child)',
      description: 'Conteúdo principal da tela (usado quando body é null).',
    ),
    DocumentationParameter(
      name: 'header',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description: 'Cabeçalho estrutural exibido acima do conteúdo principal.',
    ),
    DocumentationParameter(
      name: 'sidebar',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description:
          'Barra lateral persistente exibida ao lado da coluna principal.',
    ),
    DocumentationParameter(
      name: 'footer',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description: 'Rodapé estrutural exibido abaixo do conteúdo principal.',
    ),
    DocumentationParameter(
      name: 'childPad',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Envolve body/child com TrScaffoldStyle.childPadding.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrScaffoldStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrScaffoldStyle.inherit(theme)',
      description: 'Tokens visuais de superfícies, bordas e padding.',
    ),
    DocumentationParameter(
      name: 'appBars',
      type: 'List<TrAppBar>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description: 'Lista de TrAppBar sincronizadas com rolagem (ignorada se appBar for informada).',
    ),
    DocumentationParameter(
      name: 'appBar',
      type: 'PreferredSizeWidget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description: 'AppBar padrão do Flutter que sobrescreve appBars.',
    ),
    DocumentationParameter(
      name: 'bottomNavigationBar',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description: 'Barra de navegação inferior abaixo de fixedBottomBar.',
    ),
    DocumentationParameter(
      name: 'fixedBottomBar',
      type: 'TrFixedBottomBar?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description: 'Barra fixa de ações exibida acima de bottomNavigationBar.',
    ),
    DocumentationParameter(
      name: 'isScrollable',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Sincroniza appBars com a rolagem do conteúdo.',
    ),
    DocumentationParameter(
      name: 'bottomSheet',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description: 'Folha inferior persistente opcional.',
    ),
    DocumentationParameter(
      name: 'floatingActionButton',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description: 'Botão de ação flutuante (FAB) opcional.',
    ),
    DocumentationParameter(
      name: 'backgroundColor',
      type: 'Color?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → style.backgroundColor',
      description: 'Sobrescreve a cor de fundo do scaffold.',
    ),
    DocumentationParameter(
      name: 'resizeToAvoidBottomInset',
      type: 'bool?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description: 'Controla se o corpo redimensiona quando o teclado abre.',
    ),
    DocumentationParameter(
      name: 'controller',
      type: 'TrScrollController?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description:
          'Controlador de rolagem sincronizado com appBars e bottomBar; '
          'o chamador é responsável pelo dispose.',
    ),
    DocumentationParameter(
      name: 'isBottomBarScrollable',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Recolhe fixedBottomBar/bottomNavigationBar ao rolar.',
    ),
    DocumentationParameter(
      name: 'drawer',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description: 'Menu lateral deslizante à esquerda/início.',
    ),
    DocumentationParameter(
      name: 'endDrawer',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description: 'Menu lateral deslizante à direita/fim.',
    ),
    DocumentationParameter(
      name: 'onDrawerChanged',
      type: 'DrawerCallback?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description: 'Callback disparado quando drawer abre ou fecha.',
    ),
    DocumentationParameter(
      name: 'onEndDrawerChanged',
      type: 'DrawerCallback?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description: 'Callback disparado quando endDrawer abre ou fecha.',
    ),
  ];

  @override
  String get styleName => 'TrScaffoldStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'backgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.background',
      description: 'Cor de fundo da superfície principal do scaffold.',
    ),
    DocumentationParameter(
      name: 'sidebarBackgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surface',
      description: 'Cor de fundo do slot sidebar.',
    ),
    DocumentationParameter(
      name: 'sidebarBorderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.outlineVariant',
      description: 'Cor da borda divisória entre sidebar e conteúdo principal.',
    ),
    DocumentationParameter(
      name: 'childPadding',
      type: 'EdgeInsetsGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'EdgeInsets.symmetric(horizontal: spacing.md)',
      description: 'Preenchimento aplicado quando childPad é true.',
    ),
    DocumentationParameter(
      name: 'headerDecoration',
      type: 'BoxDecoration?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description: 'Decoração opcional aplicada ao redor de header.',
    ),
    DocumentationParameter(
      name: 'footerDecoration',
      type: 'BoxDecoration?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description: 'Decoração opcional aplicada ao redor de footer.',
    ),
  ];
}

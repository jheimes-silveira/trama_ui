import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrBottomNavigationBar`.
final class BottomNavigationBarCode
    extends ComponentCodeTab<TrBottomNavigationBar> {
  /// Cria uma [BottomNavigationBarCode].
  const BottomNavigationBarCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrBottomNavigationBar(
  index: _currentIndex,
  onChange: (i) => setState(() => _currentIndex = i),
  children: const [
    TrBottomNavigationBarItem(icon: TrIcons.home, label: 'Início'),
    TrBottomNavigationBarItem(icon: TrIcons.search, label: 'Buscar'),
    TrBottomNavigationBarItem(icon: TrIcons.user, label: 'Perfil'),
  ],
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Integrado ao Scaffold com destino desabilitado',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
Scaffold(
  body: _pages[_currentIndex],
  bottomNavigationBar: TrBottomNavigationBar(
    index: _currentIndex,
    onChange: (i) => setState(() => _currentIndex = i),
    children: const [
      TrBottomNavigationBarItem(icon: TrIcons.home, label: 'Início'),
      TrBottomNavigationBarItem(icon: TrIcons.fileText, label: 'Pedidos'),
      TrBottomNavigationBarItem(icon: TrIcons.bell, label: 'Alertas'),
      TrBottomNavigationBarItem(
        icon: TrIcons.settings,
        label: 'Admin',
        enabled: false,
      ),
    ],
  ),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature:
          'TrBottomNavigationBar({required children, required index, ...})',
      whenToUse: 'Barra de navegação inferior com 2 ou mais destinos.',
      requiredParameters: ['children', 'index'],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'children',
      type: 'List<TrBottomNavigationBarItem>',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Destinos renderizados na barra (mínimo 2 itens).',
    ),
    DocumentationParameter(
      name: 'index',
      type: 'int',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Índice do destino atualmente selecionado (0..length-1).',
    ),
    DocumentationParameter(
      name: 'onChange',
      type: 'ValueChanged<int>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Callback invocado quando o usuário seleciona um destino.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrBottomNavigationBarStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrBottomNavigationBarStyle.inherit(theme)',
      description: 'Sobrescrita opcional de tokens visuais.',
    ),
    DocumentationParameter(
      name: 'safeAreaBottom',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Aplica preenchimento inferior de SafeArea.',
    ),
  ];

  @override
  String get styleName => 'TrBottomNavigationBarStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'backgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surface',
      description: 'Cor de fundo da barra.',
    ),
    DocumentationParameter(
      name: 'borderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.outlineVariant',
      description: 'Cor da borda superior.',
    ),
    DocumentationParameter(
      name: 'selectedIconColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.primary',
      description: 'Cor do ícone do item selecionado.',
    ),
    DocumentationParameter(
      name: 'unselectedIconColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.onSurfaceVariant',
      description: 'Cor do ícone dos itens não selecionados.',
    ),
    DocumentationParameter(
      name: 'selectedLabelStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.labelSmall (primary, w600)',
      description: 'Estilo do rótulo selecionado.',
    ),
    DocumentationParameter(
      name: 'unselectedLabelStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.labelSmall (onSurfaceVariant)',
      description: 'Estilo do rótulo não selecionado.',
    ),
    DocumentationParameter(
      name: 'selectedIndicatorColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.primary (alpha 0.12)',
      description: 'Cor de fundo do indicador do item ativo.',
    ),
    DocumentationParameter(
      name: 'padding',
      type: 'EdgeInsetsGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'horizontal: sm, vertical: xs',
      description: 'Espaçamento interno da barra.',
    ),
    DocumentationParameter(
      name: 'itemPadding',
      type: 'EdgeInsetsGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'horizontal: sm, vertical: xxs',
      description: 'Espaçamento interno de cada item.',
    ),
    DocumentationParameter(
      name: 'iconSize',
      type: 'double',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '22',
      description: 'Tamanho dos ícones.',
    ),
    DocumentationParameter(
      name: 'itemSpacing',
      type: 'double',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'spacing.xxs',
      description: 'Espaço vertical entre ícone e rótulo.',
    ),
    DocumentationParameter(
      name: 'minHeight',
      type: 'double',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '60',
      description: 'Altura mínima da barra.',
    ),
    DocumentationParameter(
      name: 'borderRadius',
      type: 'BorderRadiusGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'borderRadius.md',
      description: 'Raio dos cantos do indicador selecionado.',
    ),
  ];
}

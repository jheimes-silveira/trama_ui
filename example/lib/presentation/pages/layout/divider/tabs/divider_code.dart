import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba **Código** do [TrDivider].
final class DividerCode extends ComponentCodeTab<TrDivider> {
  /// Cria uma [DividerCode].
  const DividerCode({super.key, required super.info});

  static const String _basicImportSnippet = '''
import 'package:trama_ui/trama_ui.dart';

const Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text('Notificações por e-mail'),
    TrDivider(),
    Text('Verificação em duas etapas'),
  ],
)''';

  static const String _horizontalSnippet = '''
const Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text('Notificações por e-mail'),
    TrDivider.horizontal(),
    Text('Verificação em duas etapas'),
  ],
)''';

  static const String _verticalSnippet = '''
IntrinsicHeight(
  child: Row(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const Expanded(child: Text('Pedidos: 128')),
      TrDivider.vertical(
        style: TrDividerStyle.inherit(
          TrTheme.of(context),
          axis: Axis.vertical,
        ).copyWith(width: 1.5),
      ),
      const Expanded(child: Text('Conversão: 4,2%')),
    ],
  ),
)''';

  static const String _realWorldOrderSummarySnippet = '''
TrCard(
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text('Resumo do Pedido'),
      const TrDivider(),
      const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text('Plano Pro (mensal)'), Text('R\\\$ 199,00')],
      ),
      const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text('Usuários adicionais (2x)'), Text('R\\\$ 60,00')],
      ),
      const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text('Desconto anual'), Text('- R\\\$ 19,00')],
      ),
      TrDivider.horizontal(
        semanticsLabel: 'Separador do total do pedido',
        style: TrDividerStyle.inherit(TrTheme.of(context)).copyWith(
          color: TrTheme.of(context).colors.outline,
          width: 1.5,
        ),
      ),
      const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text('Total a pagar'), Text('R\\\$ 240,00')],
      ),
    ],
  ),
)''';

  static const String _styleAndAccessibilitySnippet = '''
final theme = TrTheme.of(context);

// Decorativo (padrão): omite semanticsLabel e aplica ExcludeSemantics
const TrDivider.horizontal();

// Quebra estrutural relevante: informa semanticsLabel e reforça o traço
TrDivider.horizontal(
  semanticsLabel: 'Separador do total do pedido',
  style: TrDividerStyle.inherit(theme).copyWith(
    color: theme.colors.outline,
    width: 1.5,
    padding: EdgeInsets.symmetric(vertical: theme.spacing.sm),
  ),
)''';

  @override
  List<DocumentationCodeSnippet> get snippets =>
      const <DocumentationCodeSnippet>[
        DocumentationCodeSnippet(
          title: 'Importação e uso básico',
          code: _basicImportSnippet,
          kind: DocumentationSnippetKind.basicUsage,
        ),
        DocumentationCodeSnippet(
          title: 'TrDivider.horizontal()',
          code: _horizontalSnippet,
          kind: DocumentationSnippetKind.namedConstructor,
          constructorName: 'horizontal',
        ),
        DocumentationCodeSnippet(
          title: 'TrDivider.vertical() com IntrinsicHeight',
          code: _verticalSnippet,
          kind: DocumentationSnippetKind.namedConstructor,
          constructorName: 'vertical',
        ),
        DocumentationCodeSnippet(
          title: 'Resumo do Pedido (Checkout)',
          code: _realWorldOrderSummarySnippet,
          kind: DocumentationSnippetKind.realScenario,
        ),
        DocumentationCodeSnippet(
          title: 'TrDividerStyle e semanticsLabel',
          code: _styleAndAccessibilitySnippet,
          kind: DocumentationSnippetKind.styling,
        ),
      ];

  @override
  List<DocumentationConstructor> get constructors =>
      const <DocumentationConstructor>[
        DocumentationConstructor(
          signature: 'TrDivider({axis, style, semanticsLabel})',
          whenToUse:
              'Quando a orientação (horizontal ou vertical) é dinâmica ou '
              'parametrizada em tempo de execução.',
          differencesFromDefault:
              'Construtor padrão; aceita axis com padrão Axis.horizontal.',
          isDefault: true,
        ),
        DocumentationConstructor(
          name: 'horizontal',
          signature: 'TrDivider.horizontal({style, semanticsLabel})',
          whenToUse:
              'Para separar blocos empilhados em Column, ListView ou cards.',
          differencesFromDefault:
              'Fixa axis = Axis.horizontal e omite o parâmetro axis.',
        ),
        DocumentationConstructor(
          name: 'vertical',
          signature: 'TrDivider.vertical({style, semanticsLabel})',
          whenToUse:
              'Para separar métricas, ações ou metadados lado a lado em Row '
              'com altura definida.',
          differencesFromDefault:
              'Fixa axis = Axis.vertical e omite o parâmetro axis.',
        ),
      ];

  @override
  List<DocumentationParameter> get parameters => const <DocumentationParameter>[
    DocumentationParameter(
      name: 'axis',
      type: 'Axis',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'Axis.horizontal',
      availableIn: <String>['TrDivider()'],
      description:
          'Orientação da linha divisória: Axis.horizontal (preenche largura, '
          'fallback LimitedBox maxWidth 200) ou Axis.vertical (preenche '
          'altura, fallback LimitedBox maxHeight 24).',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrDividerStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrDividerStyle.inherit(theme, axis: axis)',
      availableIn: <String>['Todos'],
      description:
          'Sobrescrita opcional de cor, espessura (width) e espaçamento '
          'externo (padding).',
    ),
    DocumentationParameter(
      name: 'semanticsLabel',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      availableIn: <String>['Todos'],
      description:
          'Descrição acessível para leitores de tela. Quando null, envolve o '
          'divisor em ExcludeSemantics tratando-o como decorativo.',
    ),
  ];

  @override
  List<DocumentationParameter> get styleParameters =>
      const <DocumentationParameter>[
        DocumentationParameter(
          name: 'color',
          type: 'Color',
          isRequired: true,
          acceptsNull: false,
          defaultValue: '— (inherit: colors.outlineVariant)',
          description:
              'Cor do traço da linha divisória adaptada ao tema claro/escuro.',
        ),
        DocumentationParameter(
          name: 'padding',
          type: 'EdgeInsetsGeometry',
          isRequired: true,
          acceptsNull: false,
          defaultValue: '— (inherit: spacing.xxs no eixo)',
          description:
              'Espaçamento externo ao redor da linha (vertical quando '
              'horizontal; horizontal quando vertical).',
        ),
        DocumentationParameter(
          name: 'width',
          type: 'double',
          isRequired: false,
          acceptsNull: false,
          defaultValue: '1.0',
          description:
              'Espessura do traço em pixels lógicos. Não aceita valores '
              'negativos (assert width >= 0.0).',
        ),
      ];
}

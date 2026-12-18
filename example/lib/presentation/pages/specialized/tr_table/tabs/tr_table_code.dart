import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba **Código** do [TrTable].
final class TrTableCode extends ComponentCodeTab<TrTable<Object>> {
  /// Cria uma [TrTableCode].
  const TrTableCode({super.key, required super.info});

  static const String _basicUsageSnippet = r'''
import 'package:trama_ui/trama_ui.dart';

TrTable<String>(
  columns: [
    TrTableColumn(
      label: 'Pedido',
      cellBuilder: (context, pedido) => Text(pedido),
    ),
    TrTableColumn(
      label: 'Status',
      width: 120,
      cellBuilder: (context, pedido) => TrBadge(child: Text(pedido)),
    ),
  ],
  rows: const ['PED-2026-1041', 'PED-2026-1042'],
)''';

  static const String _columnsSnippet = r'''
TrTableColumn<Pedido>(
  label: 'Pedido',
  flex: 2,          // peso no espaço restante (width == null)
  minWidth: 150,    // largura mínima da coluna flexível
  primary: true,    // vira o título do card no modo cards
  semanticLabel: 'Número do pedido', // rótulo acessível
  cellBuilder: (context, pedido) => Text(pedido.id),
)

TrTableColumn<Pedido>(
  label: 'Valor',
  width: 120,       // largura fixa; ignora flex e minWidth
  alignment: TrTableColumnAlignment.end,
  cellBuilder: (context, pedido) => Text(pedido.valorFormatado),
)''';

  static const String _ordersRealScenarioSnippet = r'''
TrCard(
  child: Padding(
    padding: EdgeInsets.all(TrTheme.of(context).spacing.md),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Fila de expedição'),
        const SizedBox(height: 8),
        TrTable<Pedido>(
          caption: 'Pedidos recentes',
          responsive: TrTableResponsive.scroll,
          compactBreakpoint: 720,
          columns: [
            TrTableColumn(
              label: 'Pedido',
              flex: 2,
              minWidth: 150,
              primary: true,
              cellBuilder: (context, pedido) => Text(pedido.id),
            ),
            TrTableColumn(
              label: 'Cliente',
              flex: 2,
              minWidth: 130,
              cellBuilder: (context, pedido) => Text(pedido.cliente),
            ),
            TrTableColumn(
              label: 'Status',
              width: 170,
              cellBuilder: (context, pedido) =>
                  TrBadge(child: Text(pedido.status)),
            ),
            TrTableColumn(
              label: 'Valor',
              width: 120,
              alignment: TrTableColumnAlignment.end,
              cellBuilder: (context, pedido) => Text(pedido.valor),
            ),
          ],
          rows: pedidos,
          footer: const [
            Text('Total'),
            SizedBox.shrink(),
            SizedBox.shrink(),
            Text('R\$ 4.800,00'),
          ],
          onRowTap: (pedido) => abrirDetalhe(pedido),
        ),
      ],
    ),
  ),
)''';

  static const String _financeRealScenarioSnippet = r'''
TrTable<LinhaFinanceira>(
  caption: 'Faturamento por canal — março/2026',
  responsive: TrTableResponsive.scroll,
  compactBreakpoint: 560,
  columns: [
    TrTableColumn(
      label: 'Canal',
      flex: 2,
      minWidth: 170,
      primary: true,
      cellBuilder: (context, linha) => Text(linha.canal),
    ),
    TrTableColumn(
      label: 'Pedidos',
      width: 100,
      alignment: TrTableColumnAlignment.end,
      cellBuilder: (context, linha) => Text('${linha.pedidos}'),
    ),
    TrTableColumn(
      label: 'Receita',
      width: 130,
      alignment: TrTableColumnAlignment.end,
      cellBuilder: (context, linha) => Text(linha.receita),
    ),
    TrTableColumn(
      label: 'Ticket médio',
      width: 130,
      alignment: TrTableColumnAlignment.end,
      cellBuilder: (context, linha) => Text(linha.ticketMedio),
    ),
  ],
  rows: linhas,
  footer: const [
    Text('TOTAL'),
    Text('1.250'),
    Text('R\$ 128.450,00'),
    Text('R\$ 102,76'),
  ],
)''';

  static const String _styleSnippet = r'''
final theme = TrTheme.of(context);

TrTable<Pedido>(
  caption: 'Ranking de vendas — semana 11',
  style: TrTableStyle.inherit(theme).copyWith(
    headerBackgroundColor: theme.colors.primaryContainer,
    headerTextStyle: theme.typography.labelMedium.copyWith(
      fontWeight: FontWeight.bold,
      color: theme.colors.onPrimaryContainer,
    ),
    zebraColor: theme.colors.surfaceVariant.withValues(alpha: 0.25),
    cellPadding: EdgeInsets.symmetric(
      horizontal: theme.spacing.sm,
      vertical: theme.spacing.xs,
    ),
  ),
  columns: columns,
  rows: pedidos,
)''';

  static const String _accessibilitySnippet = r'''
// caption já descreve o conjunto: semanticLabel pode ser omitido.
TrTable<Pedido>(
  caption: 'Pedidos recentes',
  columns: columns,
  rows: pedidos,
)

// Caption visível curto + complemento para leitores de tela.
TrTable<Pedido>(
  caption: 'Pedidos',
  semanticLabel: 'Pedidos recentes da filial São Paulo',
  columns: columns,
  rows: pedidos,
  onRowTap: (pedido) => abrirDetalhe(pedido),
)''';

  @override
  List<DocumentationCodeSnippet> get snippets =>
      const <DocumentationCodeSnippet>[
        DocumentationCodeSnippet(
          title: 'Importação e uso básico',
          code: _basicUsageSnippet,
          kind: DocumentationSnippetKind.basicUsage,
        ),
        DocumentationCodeSnippet(
          title: 'TrTableColumn: largura fixa, flex, primary e alinhamento',
          code: _columnsSnippet,
          kind: DocumentationSnippetKind.styling,
        ),
        DocumentationCodeSnippet(
          title: 'Fila de expedição — pedidos com footer e onRowTap',
          code: _ordersRealScenarioSnippet,
          kind: DocumentationSnippetKind.realScenario,
        ),
        DocumentationCodeSnippet(
          title: 'Fechamento financeiro — relatório com totais',
          code: _financeRealScenarioSnippet,
          kind: DocumentationSnippetKind.realScenario,
        ),
        DocumentationCodeSnippet(
          title: 'TrTableStyle.inherit + copyWith',
          code: _styleSnippet,
          kind: DocumentationSnippetKind.styling,
        ),
        DocumentationCodeSnippet(
          title: 'caption e semanticLabel',
          code: _accessibilitySnippet,
          kind: DocumentationSnippetKind.accessibility,
        ),
      ];

  @override
  List<DocumentationConstructor> get constructors =>
      const <DocumentationConstructor>[
        DocumentationConstructor(
          signature: 'TrTable({columns, rows, caption, ...})',
          whenToUse:
              'Único construtor público do componente. Use para exibir um '
              'conjunto de dados em cards (padrão) ou em tabela com scroll.',
          requiredParameters: <String>['columns', 'rows'],
          differencesFromDefault:
              'Construtor padrão; não há construtores nomeados.',
          isDefault: true,
        ),
      ];

  @override
  List<DocumentationParameter> get parameters => const <DocumentationParameter>[
    DocumentationParameter(
      name: 'columns',
      type: 'List<TrTableColumn<T>>',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description:
          'Definição das colunas na ordem de exibição. Assert exige lista não '
          'vazia e no máximo uma coluna com primary true; sem primary, a '
          'primeira coluna assume o papel no modo cards.',
    ),
    DocumentationParameter(
      name: 'rows',
      type: 'List<T>',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description:
          'Registros exibidos pela tabela. Lista vazia aciona emptyBuilder ou '
          'o estado vazio padrão (ícone table_chart_outlined e texto '
          '"Nenhum dado encontrado").',
    ),
    DocumentationParameter(
      name: 'caption',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description:
          'Título visível (renderizado nos modos scroll e cards) e rótulo '
          'semântico padrão. Também base do Semantics da tabela quando '
          'semanticLabel é nulo.',
    ),
    DocumentationParameter(
      name: 'responsive',
      type: 'TrTableResponsive',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'TrTableResponsive.cards',
      description:
          'Modo preferido: cards transforma cada linha em card; scroll mantém '
          'cabeçalho, linhas e footer alinhados na mesma largura com rolagem '
          'horizontal. Em largura insuficiente o modo cards é aplicado mesmo '
          'em scroll (ver compactBreakpoint).',
    ),
    DocumentationParameter(
      name: 'compactBreakpoint',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '600',
      description:
          'Largura do container, em pixels lógicos, abaixo da qual o modo '
          'cards é forçado. A tabela também muda para cards quando a largura '
          'é menor que a soma das larguras mínimas das colunas.',
    ),
    DocumentationParameter(
      name: 'footer',
      type: 'List<Widget>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description:
          'Uma célula por coluna, na mesma ordem de columns. Assert exige '
          'footer.length == columns.length. No modo scroll alinha sob as '
          'colunas; no modo cards vira um card "Resumo" e ignora células '
          'SizedBox sem child.',
    ),
    DocumentationParameter(
      name: 'emptyBuilder',
      type: 'TrTableEmptyBuilder?',
      isRequired: false,
      acceptsNull: true,
      defaultValue:
          'null → estado vazio padrão (ícone table_chart_outlined 64px + '
          '"Nenhum dado encontrado")',
      description:
          'Builder chamado quando rows está vazio. Recebe o BuildContext e o '
          'TrTheme ativo, permitindo mensagem e ação específicas do filtro.',
    ),
    DocumentationParameter(
      name: 'onRowTap',
      type: 'ValueChanged<T>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description:
          'Callback ao tocar/clicar em uma linha (no modo cards, no card '
          'inteiro) ou acionar com Enter/Espaço via teclado. Quando informado, '
          'envolve a linha em FocusableActionDetector + InkWell.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrTableStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrTableStyle.inherit(theme)',
      description:
          'Sobrescrita de cores, bordas, paddings e estilos de texto. Quando '
          'omitido, todos os valores derivam de TrTheme via '
          'TrTableStyle.inherit.',
    ),
    DocumentationParameter(
      name: 'semanticLabel',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description:
          'Rótulo acessível que sobrescreve caption em Semantics(container: '
          'true). Use quando o caption visível não descreve o suficiente; se '
          'ambos forem nulos, a tabela não recebe Semantics nomeado.',
    ),
  ];

  @override
  List<DocumentationParameter>
  get styleParameters => const <DocumentationParameter>[
    DocumentationParameter(
      name: 'tableBackgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '— (inherit: theme.colors.surface)',
      description:
          'Fundo da tabela no modo scroll (linhas pares) e superfície '
          'base do DecoratedBox; em cards o fundo vem do Card.',
    ),
    DocumentationParameter(
      name: 'headerBackgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '— (inherit: theme.colors.surfaceContainerHighest)',
      description: 'Fundo da linha de cabeçalho no modo scroll.',
    ),
    DocumentationParameter(
      name: 'headerTextColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '— (inherit: theme.colors.onSurfaceVariant)',
      description:
          'Cor declarada para o texto do cabeçalho. O TrTable não lê esta '
          'propriedade diretamente: o cabeçalho usa headerTextStyle, cuja '
          'cor padrão deriva deste token em inherit.',
    ),
    DocumentationParameter(
      name: 'zebraColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '— (inherit: theme.colors.surfaceVariant com alpha 0.4)',
      description:
          'Fundo das linhas ímpares no modo scroll. Não tem efeito no '
          'modo cards.',
    ),
    DocumentationParameter(
      name: 'hoverColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '— (inherit: theme.colors.primary com alpha 0.06)',
      description:
          'Declarada na API de estilo, porém ainda não consumida pelo '
          'TrTable: o hover de linha não aplica esta cor atualmente.',
    ),
    DocumentationParameter(
      name: 'borderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '— (inherit: theme.colors.outline)',
      description: 'Cor da borda inferior de cada linha no modo scroll.',
    ),
    DocumentationParameter(
      name: 'borderRadius',
      type: 'BorderRadiusGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '— (inherit: theme.borderRadius.sm)',
      description:
          'Raio do fundo da tabela no modo scroll. No modo cards o raio '
          'do InkWell usa theme.borderRadius.sm diretamente.',
    ),
    DocumentationParameter(
      name: 'cellPadding',
      type: 'EdgeInsetsGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '— (inherit: horizontal spacing.md + vertical spacing.sm)',
      description:
          'Preenchimento interno das células de dados e do footer. O '
          'cabeçalho usa padding próprio (horizontal spacing.md + vertical '
          'spacing.sm).',
    ),
    DocumentationParameter(
      name: 'cardsSpacing',
      type: 'double',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '— (inherit: theme.spacing.sm)',
      description:
          'Espaço vertical entre cards de linhas e antes do card de '
          'rodapé no modo cards.',
    ),
    DocumentationParameter(
      name: 'headerTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue:
          '— (inherit: theme.typography.labelMedium, bold, color '
          'onSurfaceVariant)',
      description:
          'Estilo aplicado às células de cabeçalho via '
          'TrTableHeaderCell no modo scroll.',
    ),
    DocumentationParameter(
      name: 'cellTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '— (inherit: theme.typography.bodyMedium, color onSurface)',
      description:
          'DefaultTextStyle das células de dados no modo scroll. No modo '
          'cards, o título do card usa titleMedium w600 e os campos usam '
          'bodyMedium.',
    ),
    DocumentationParameter(
      name: 'footerTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue:
          '— (inherit: theme.typography.bodyMedium, w600, color '
          'onSurfaceVariant)',
      description:
          'DefaultTextStyle das células de footer nos modos scroll e '
          'cards.',
    ),
    DocumentationParameter(
      name: 'captionTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue:
          '— (inherit: theme.typography.titleMedium, bold, color '
          'onSurface)',
      description:
          'Estilo do caption visível, renderizado tanto no modo scroll '
          'quanto no modo cards.',
    ),
    DocumentationParameter(
      name: 'emptyStateTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue:
          '— (inherit: theme.typography.bodyMedium, color '
          'onSurfaceVariant)',
      description:
          'Estilo base do texto "Nenhum dado encontrado" no estado vazio '
          'padrão; a cor é reforçada com theme.colors.onSurfaceVariant.',
    ),
    DocumentationParameter(
      name: 'rowMinHeight',
      type: 'double',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '— (inherit: 52.0)',
      description:
          'Declarada na API de estilo, porém ainda não aplicada pelo '
          'TrTable: a altura das linhas é determinada pelo conteúdo e '
          'por cellPadding.',
    ),
  ];

  @override
  List<DocumentationEnumReference> get enums => <DocumentationEnumReference>[
    DocumentationEnumReference(
      name: 'TrTableResponsive',
      values: <DocumentationEnumValue>[
        DocumentationEnumValue(
          name: 'TrTableResponsive.scroll',
          description:
              'Cabeçalho, linhas e rodapé alinhados na mesma largura total '
              'mínima dentro de scroll horizontal (e vertical quando a '
              'altura é limitada). Ainda cai para cards se o container for '
              'menor que compactBreakpoint ou que a soma das larguras '
              'mínimas.',
        ),
        DocumentationEnumValue(
          name: 'TrTableResponsive.cards',
          description:
              'Cada linha vira um card; a coluna primary (ou a primeira) '
              'é o título e as demais viram pares rótulo/valor com o '
              'rótulo vindo de semanticLabel ?? label.',
        ),
      ],
    ),
    DocumentationEnumReference(
      name: 'TrTableColumnAlignment',
      values: <DocumentationEnumValue>[
        DocumentationEnumValue(
          name: 'TrTableColumnAlignment.start',
          description: 'Alinha o conteúdo à esquerda (padrão).',
        ),
        DocumentationEnumValue(
          name: 'TrTableColumnAlignment.center',
          description: 'Centraliza o conteúdo horizontalmente.',
        ),
        DocumentationEnumValue(
          name: 'TrTableColumnAlignment.end',
          description:
              'Alinha o conteúdo à direita, usual para números e valores '
              'monetários.',
        ),
      ],
    ),
  ];
}

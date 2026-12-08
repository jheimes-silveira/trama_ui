import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrLayoutGrid].
class LayoutGridCodePage extends StatelessWidget {
  /// Creates a [LayoutGridCodePage].
  const LayoutGridCodePage({super.key});

  static const String _basicSnippet = '''
TrLayoutGrid(
  children: const [
    TrCard(child: Text('Métrica 1')),
    TrCard(child: Text('Métrica 2')),
    TrCard(child: Text('Métrica 3')),
    TrCard(child: Text('Métrica 4')),
  ],
)''';

  static const String _dashboardSnippet = '''
final ds = TrTheme.of(context);

TrLayoutGrid(
  minColumnWidth: 220,
  maxColumns: 3,
  columnGap: ds.spacing.md,
  rowGap: ds.spacing.lg,
  children: [
    for (final plan in plans)
      TrCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(plan.name, style: ds.typography.titleMedium),
            TrButton(label: 'Assinar', onPressed: () => selectPlan(plan)),
          ],
        ),
      ),
  ],
)''';

  static const String _emptyGuardSnippet = '''
if (items.isEmpty) {
  return const TrEmptyState(
    title: 'Nenhum item encontrado',
    description: 'Ajuste os filtros para visualizar resultados.',
  );
}

return TrLayoutGrid(
  minColumnWidth: 180,
  maxColumns: 4,
  children: items.map((item) => ItemCard(item: item)).toList(),
);''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrLayoutGrid — Código',
      description: 'Exemplos copiáveis e referência completa de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description:
                'Grade responsiva com minColumnWidth padrão (200px) e espaçamento herdado do TrTheme.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Grade de Planos com Limite de Colunas',
            description:
                'Combina minColumnWidth, maxColumns e tokens de espaçamento do tema ativo.',
            child: _CopyableSnippet(code: _dashboardSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Proteção contra Lista Vazia',
            description:
                'Sempre trate coleções vazias antes de instanciar TrLayoutGrid.',
            child: _CopyableSnippet(code: _emptyGuardSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros de TrLayoutGrid',
            description: 'Contrato público de TrLayoutGrid.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'children',
                  type: 'List<Widget>',
                  defaultValue: 'required',
                  description:
                      'Lista não vazia de widgets exibidos na grade (cada item é expandido para preencher sua célula).',
                ),
                ParamRow(
                  param: 'minColumnWidth',
                  type: 'double',
                  defaultValue: '200',
                  description:
                      'Largura mínima desejada para cada coluna em pixels lógicos.',
                ),
                ParamRow(
                  param: 'maxColumns',
                  type: 'int?',
                  defaultValue: 'null',
                  description:
                      'Limite máximo opcional de colunas por linha, independente da largura disponível.',
                ),
                ParamRow(
                  param: 'columnGap',
                  type: 'double?',
                  defaultValue: 'TrTheme.spacing.md',
                  description: 'Espaçamento horizontal entre colunas.',
                ),
                ParamRow(
                  param: 'rowGap',
                  type: 'double?',
                  defaultValue: 'TrTheme.spacing.md',
                  description: 'Espaçamento vertical entre linhas.',
                ),
                ParamRow(
                  param: 'rowHeight',
                  type: 'IntrinsicContentTrackSize',
                  defaultValue: 'auto',
                  description:
                      'Estratégia de dimensionamento da altura das linhas no LayoutGrid.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CopyableSnippet extends StatelessWidget {
  const _CopyableSnippet({required this.code, required this.ds});

  final String code;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Align(
            alignment: Alignment.centerRight,
            child: TrIconButton(
              icon: TrIcons.copy,
              tooltip: 'Copiar snippet',
              size: 18,
              onPressed: () {
                Clipboard.setData(ClipboardData(text: code));
                ScaffoldMessenger.maybeOf(context)?.showSnackBar(
                  const SnackBar(content: Text('Código copiado!')),
                );
              },
            ),
          ),
          SelectableText(
            code,
            style: ds.typography.bodySmall.copyWith(
              fontFamily: 'monospace',
              color: ds.colors.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

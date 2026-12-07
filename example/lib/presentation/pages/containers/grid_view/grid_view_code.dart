import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code documentation page for the TrGridView component.
class GridViewCodePage extends StatelessWidget {
  const GridViewCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return SingleChildScrollView(
      padding: EdgeInsets.all(ds.spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(ds),
          SizedBox(height: ds.spacing.xl),
          _buildBasicUsage(ds),
          SizedBox(height: ds.spacing.xl),
          _buildCustomColumns(ds),
          SizedBox(height: ds.spacing.xl),
          _buildWithSpacing(ds),
          SizedBox(height: ds.spacing.xl),
          _buildProductGrid(ds),
          SizedBox(height: ds.spacing.xl),
          _buildParameters(ds),
        ],
      ),
    );
  }

  Widget _buildHeader(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Código',
          style: ds.typography.headlineMedium.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: ds.spacing.sm),
        Text(
          'Exemplos de implementação e padrões de uso do componente TrGridView.',
          style: ds.typography.bodyLarge.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildBasicUsage(TrTheme ds) {
    return ComponentSection(
      title: 'Uso Básico',
      description: 'Grade simples com 2 colunas e configurações padrão.',
      child: _CodeBlock(
        code: '''TrGridView(
  itemCount: 6,
  itemBuilder: (context, index) => Container(
    child: Text('Item \${index + 1}'),
  ),
)''',
      ),
    );
  }

  Widget _buildCustomColumns(TrTheme ds) {
    return ComponentSection(
      title: 'Número Personalizado de Colunas',
      description: 'Ajuste o número de colunas usando crossAxisCount.',
      child: _CodeBlock(
        code: '''TrGridView(
  itemCount: 9,
  crossAxisCount: 3,
  crossAxisSpacing: ds.spacing.md,
  mainAxisSpacing: ds.spacing.md,
  itemBuilder: (context, index) => _GridItem(index: index),
)''',
      ),
    );
  }

  Widget _buildWithSpacing(TrTheme ds) {
    return ComponentSection(
      title: 'Com Espaçamento Personalizado',
      description:
          'Adicione espaçamento entre os itens e preenchimento interno ao redor da grade.',
      child: _CodeBlock(
        code: '''TrGridView(
  itemCount: 6,
  crossAxisCount: 2,
  crossAxisSpacing: ds.spacing.md,
  mainAxisSpacing: ds.spacing.md,
  padding: EdgeInsets.all(ds.spacing.md),
  itemBuilder: (context, index) => _CardItem(index: index),
)''',
      ),
    );
  }

  Widget _buildProductGrid(TrTheme ds) {
    return ComponentSection(
      title: 'Exemplo de Grade de Produtos',
      description: 'Exemplo prático demonstrando um layout de catálogo de produtos.',
      child: _CodeBlock(
        code: '''TrGridView(
  crossAxisCount: 2,
  crossAxisSpacing: ds.spacing.md,
  mainAxisSpacing: ds.spacing.md,
  padding: EdgeInsets.all(ds.spacing.md),
  itemCount: products.length,
  itemBuilder: (context, index) => ProductCard(
    product: products[index],
    onTap: () => navigateToDetail(products[index].id),
    onAddToCart: () => addToCart(products[index]),
  ),
)''',
      ),
    );
  }

  Widget _buildParameters(TrTheme ds) {
    return ComponentSection(
      title: 'Parâmetros',
      description: 'Lista completa de parâmetros disponíveis para o TrGridView.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ParamRow(
            param: 'itemCount',
            type: 'int',
            isRequired: true,
            description: 'Número de itens na grade.',
          ),
          ParamRow(
            param: 'itemBuilder',
            type: 'IndexedWidgetBuilder',
            isRequired: true,
            description: 'Função que constrói cada item da grade.',
          ),
          ParamRow(
            param: 'crossAxisCount',
            type: 'int',
            defaultValue: '2',
            description: 'Número de colunas na grade.',
          ),
          ParamRow(
            param: 'crossAxisSpacing',
            type: 'double',
            defaultValue: '0',
            description: 'Espaçamento horizontal entre as colunas.',
          ),
          ParamRow(
            param: 'mainAxisSpacing',
            type: 'double',
            defaultValue: '0',
            description: 'Espaçamento vertical entre as linhas.',
          ),
          ParamRow(
            param: 'padding',
            type: 'EdgeInsetsGeometry?',
            description: 'Espaçamento interno ao redor de toda a grade.',
          ),
          ParamRow(
            param: 'controller',
            type: 'ScrollController?',
            description: 'Controlador da posição de rolagem.',
          ),
          ParamRow(
            param: 'physics',
            type: 'ScrollPhysics?',
            defaultValue: 'NeverScrollableScrollPhysics',
            description: 'Comportamento de rolagem da grade.',
          ),
          ParamRow(
            param: 'shrinkWrap',
            type: 'bool',
            defaultValue: 'false',
            description: 'Define se a grade deve se ajustar ao tamanho do conteúdo.',
          ),
          ParamRow(
            param: 'primary',
            type: 'bool?',
            defaultValue: 'null',
            description: 'Define se esta é a visualização de rolagem primária.',
          ),
          ParamRow(
            param: 'reverse',
            type: 'bool',
            defaultValue: 'false',
            description: 'Define se a direção de rolagem deve ser invertida.',
          ),
          ParamRow(
            param: 'clipBehavior',
            type: 'Clip',
            defaultValue: 'Clip.hardEdge',
            description: 'Comportamento de recorte para conteúdo excedente.',
          ),
        ],
      ),
    );
  }
}

class _CodeBlock extends StatelessWidget {
  const _CodeBlock({required this.code});

  final String code;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.md,
      ),
      child: SelectableText(
        code,
        style: ds.typography.bodySmall.copyWith(
          fontFamily: 'monospace',
          color: ds.colors.onSurface,
        ),
      ),
    );
  }
}

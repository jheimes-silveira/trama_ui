import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrCategoryItemChip].
class CategoryChipCodePage extends StatelessWidget {
  /// Creates a [CategoryChipCodePage].
  const CategoryChipCodePage({super.key});

  static const String _basicSnippet = '''
TrCategoryItemChip(
  label: 'Eletrônicos',
  icon: TrIcons.deviceMobile,
  isSelected: true,
  onTap: () {
    setState(() => selectedId = 'eletronicos');
  },
)''';

  static const String _listSnippet = '''
Wrap(
  spacing: 24,
  children: categories.map((category) {
    return TrCategoryItemChip(
      label: category.name,
      icon: category.icon,
      isSelected: selectedId == category.id,
      onTap: () => setState(() => selectedId = category.id),
    );
  }).toList(),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrCategoryItemChip — Código',
      description: 'Exemplos copiáveis e referência de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description: 'Chip único de categoria.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Lista de Categorias',
            description: 'Seleção única controlada pelo pai.',
            child: _CopyableSnippet(code: _listSnippet, ds: ds),
          ),
          const ComponentSection(
            title: 'Parâmetros',
            description: 'Contrato público de TrCategoryItemChip.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'label',
                  type: 'String',
                  isRequired: true,
                  description: 'Rótulo exibido abaixo do ícone.',
                ),
                ParamRow(
                  param: 'icon',
                  type: 'TrIconData',
                  isRequired: true,
                  description: 'Ícone exibido no círculo.',
                ),
                ParamRow(
                  param: 'isSelected',
                  type: 'bool',
                  defaultValue: 'false',
                  description: 'Aplica o estado ativo destacado.',
                ),
                ParamRow(
                  param: 'onTap',
                  type: 'VoidCallback?',
                  description: 'Callback de seleção; nulo = somente leitura.',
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
            style: ds.typography.bodySmall.copyWith(fontFamily: 'monospace'),
          ),
        ],
      ),
    );
  }
}

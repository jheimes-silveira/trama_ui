import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code snippets for [TrContextMenu].
class ContextMenuCodePage extends StatelessWidget {
  /// Creates a [ContextMenuCodePage].
  const ContextMenuCodePage({super.key});

  static const String _snippet = '''TrContextMenu(
  menu: [
    TrItemGroup(
      children: [
        TrItem(
          title: const Text('Copiar texto'),
          onPress: () {},
        ),
      ],
    ),
  ],
  child: const Text('Área Contexto'),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return DocumentationPage(
      title: 'Código — TrContextMenu',
      description: 'Exemplo de uso de TrContextMenu sobre um alvo qualquer.',
      componentPath: 'lib/src/components/context_menu/tr_context_menu.dart',
      child: ComponentSection(
        title: 'Uso Básico',
        description:
            'Envolva qualquer widget com TrContextMenu e forneça os grupos de itens.',
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(ds.spacing.md),
          decoration: BoxDecoration(
            color: ds.colors.surfaceContainerHighest,
            borderRadius: ds.borderRadius.sm,
          ),
          child: SelectableText(
            _snippet,
            style: ds.typography.bodySmall.copyWith(fontFamily: 'monospace'),
          ),
        ),
      ),
    );
  }
}

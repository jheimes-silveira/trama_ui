import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code snippets for [TrPopoverMenu].
class PopoverMenuCodePage extends StatelessWidget {
  /// Creates a [PopoverMenuCodePage].
  const PopoverMenuCodePage({super.key});

  static const String _snippet = '''TrPopoverMenu(
  menu: [
    TrItemGroup(
      children: [
        TrItem(
          title: const Text('Editar registro'),
          onPress: () {},
        ),
      ],
    ),
  ],
  builder: (context, controller, _) {
    return TrButton(
      label: 'Ações',
      onPressed: controller.toggle,
    );
  },
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return DocumentationPage(
      title: 'Código — TrPopoverMenu',
      description:
          'Exemplo de composição de TrPopoverMenu com TrItemGroup e TrItem.',
      componentPath: 'lib/src/components/popover_menu/tr_popover_menu.dart',
      child: ComponentSection(
        title: 'Uso Básico',
        description:
            'Itens são fechados automaticamente ao serem selecionados.',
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

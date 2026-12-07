import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'text_form_field/text_form_field_code.dart';
import 'text_form_field/text_form_field_overview.dart';

/// Documentation page for [TrTextFormField].
class TextFormFieldPage extends StatelessWidget {
  /// Creates a [TextFormFieldPage].
  const TextFormFieldPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'components/form/text-form-field',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const TextFormFieldOverviewPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const TextFormFieldCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const SingleChildScrollView(
            padding: EdgeInsets.all(24),
            child: TrCard(
              title: Text('Acessibilidade — TrTextFormField'),
              subtitle: Text('Conformidade WCAG 2.1 AA'),
              child: Text(
                '• Integração nativa com FormField e anúncio de erros de validação.\n'
                '• Foco por teclado, contraste mínimo 4.5:1 e rótulo persistente.',
              ),
            ),
          ),
        ),
      ],
    );
  }
}

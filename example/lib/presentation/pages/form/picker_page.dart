import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'picker/picker_code.dart';
import 'picker/picker_overview.dart';

/// Documentation page for [TrPicker].
class PickerPage extends StatelessWidget {
  /// Creates a [PickerPage].
  const PickerPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'components/form/picker',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const PickerOverviewPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const PickerCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const SingleChildScrollView(
            padding: EdgeInsets.all(24),
            child: TrCard(
              title: Text('Acessibilidade — TrPicker'),
              subtitle: Text('Conformidade WCAG 2.1 AA'),
              child: Text(
                '• Rodas de seleção expõem rótulos semânticos por coluna.\n'
                '• Suporte a incremento/decremento assistivo e contraste AA.',
              ),
            ),
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'time_picker/time_picker_code.dart';
import 'time_picker/time_picker_overview.dart';

/// Documentation page for [TrTimePicker].
class TimePickerPage extends StatelessWidget {
  /// Creates a [TimePickerPage].
  const TimePickerPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'components/form/time-picker',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const TimePickerOverviewPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const TimePickerCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const SingleChildScrollView(
            padding: EdgeInsets.all(24),
            child: TrCard(
              title: Text('Acessibilidade — TrTimePicker'),
              subtitle: Text('Conformidade WCAG 2.1 AA'),
              child: Text(
                '• Colunas de horas e minutos com rótulos semânticos localizados.\n'
                '• Contraste mínimo AA em temas claro e escuro.',
              ),
            ),
          ),
        ),
      ],
    );
  }
}

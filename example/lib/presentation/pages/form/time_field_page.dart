import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'time_field/time_field_code.dart';
import 'time_field/time_field_overview.dart';

/// Documentation page for [TrTimeField].
class TimeFieldPage extends StatelessWidget {
  /// Creates a [TimeFieldPage].
  const TimeFieldPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'components/form/time-field',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const TimeFieldOverviewPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const TimeFieldCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const SingleChildScrollView(
            padding: EdgeInsets.all(24),
            child: TrCard(
              title: Text('Acessibilidade — TrTimeField'),
              subtitle: Text('Conformidade WCAG 2.1 AA'),
              child: Text(
                '• Rótulos, dicas e mensagens de erro expostos via Semantics.\n'
                '• Suporte a formato 24h/12h localizado e navegação por teclado.',
              ),
            ),
          ),
        ),
      ],
    );
  }
}

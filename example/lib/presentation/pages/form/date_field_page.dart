import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'date_field/date_field_code.dart';
import 'date_field/date_field_overview.dart';

/// Documentation page for [TrDateField].
class DateFieldPage extends StatelessWidget {
  /// Creates a [DateFieldPage].
  const DateFieldPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'components/form/date-field',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const DateFieldOverviewPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const DateFieldCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const SingleChildScrollView(
            padding: EdgeInsets.all(24),
            child: TrCard(
              title: Text('Acessibilidade — TrDateField'),
              subtitle: Text('Conformidade WCAG 2.1 AA'),
              child: Text(
                '• Rótulos e mensagens de erro expostos via Semantics.\n'
                '• Navegação por teclado e foco visível com TrFocusedOutline.\n'
                '• Suporte a entrada direta de data e seletor de calendário localizado.',
              ),
            ),
          ),
        ),
      ],
    );
  }
}

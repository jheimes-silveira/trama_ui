import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/empty_state_accessibility.dart';
import 'tabs/empty_state_code.dart';
import 'tabs/empty_state_overview.dart';
import 'tabs/empty_state_storybook.dart';
import 'tabs/empty_state_variants.dart';

/// Metadados canônicos de documentação do componente `TrEmptyState`.
const emptyStateInfo = ComponentDocumentationInfo(
  title: 'TrEmptyState',
  description:
      'Componente centralizado para comunicar estados vazios em listas, '
      'tabelas, resultados de busca e telas sem dados, com ícone circular, '
      'título e descrição estilizados pelo TrTheme.',
  componentPath: 'lib/src/components/tr_empty_state.dart',
  routePath: 'estado-vazio',
);

/// Página de documentação do componente `TrEmptyState`.
final class EmptyStatePage extends ComponentDocumentationPage<TrEmptyState> {
  /// Cria uma [EmptyStatePage].
  const EmptyStatePage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => emptyStateInfo;

  @override
  ComponentOverviewTab<TrEmptyState> get overview =>
      const EmptyStateOverview(info: emptyStateInfo);

  @override
  ComponentVariantsTab<TrEmptyState> get variants =>
      const EmptyStateVariants(info: emptyStateInfo);

  @override
  ComponentCodeTab<TrEmptyState> get code =>
      const EmptyStateCode(info: emptyStateInfo);

  @override
  ComponentAccessibilityTab<TrEmptyState> get accessibility =>
      const EmptyStateAccessibility(info: emptyStateInfo);

  @override
  ComponentStorybookTab<TrEmptyState> get storybook =>
      const EmptyStateStorybook(info: emptyStateInfo);
}

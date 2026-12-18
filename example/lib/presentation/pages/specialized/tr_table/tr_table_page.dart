import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/tr_table_accessibility.dart';
import 'tabs/tr_table_code.dart';
import 'tabs/tr_table_overview.dart';
import 'tabs/tr_table_storybook.dart';
import 'tabs/tr_table_variants.dart';

/// Metadados canônicos de documentação do [TrTable].
const trTableDocumentationInfo = ComponentDocumentationInfo(
  title: 'TrTable',
  description:
      'Tabela de exibição simples, leve e responsiva para dados tabulares '
      'somente leitura. No modo padrão cada linha vira um card; no modo scroll, '
      'cabeçalho, linhas e rodapé ficam alinhados na mesma largura com rolagem '
      'horizontal. Em containers estreitos (abaixo de compactBreakpoint ou da '
      'soma das larguras mínimas), o modo cards é aplicado automaticamente. '
      'Cores, tipografia, bordas e espaçamentos derivam de TrTheme via '
      'TrTableStyle.inherit, acompanhando os temas claro e escuro.',
  componentPath: 'lib/src/components/table/tr_table.dart',
  routePath: 'especializados/tr-table',
);

/// Página de documentação do [TrTable] usando a arquitetura `core/pages/`.
final class TrTablePage extends ComponentDocumentationPage<TrTable<Object>> {
  /// Cria uma [TrTablePage].
  const TrTablePage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => trTableDocumentationInfo;

  @override
  ComponentOverviewTab<TrTable<Object>> get overview =>
      const TrTableOverview(info: trTableDocumentationInfo);

  @override
  ComponentVariantsTab<TrTable<Object>> get variants =>
      const TrTableVariants(info: trTableDocumentationInfo);

  @override
  ComponentCodeTab<TrTable<Object>> get code =>
      const TrTableCode(info: trTableDocumentationInfo);

  @override
  ComponentAccessibilityTab<TrTable<Object>> get accessibility =>
      const TrTableAccessibility(info: trTableDocumentationInfo);

  @override
  ComponentStorybookTab<TrTable<Object>> get storybook =>
      const TrTableStorybook(info: trTableDocumentationInfo);
}

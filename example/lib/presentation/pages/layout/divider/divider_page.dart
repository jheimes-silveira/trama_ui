import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/divider_accessibility.dart';
import 'tabs/divider_code.dart';
import 'tabs/divider_overview.dart';
import 'tabs/divider_storybook.dart';
import 'tabs/divider_variants.dart';

/// Metadados canônicos de documentação do [TrDivider].
const dividerDocumentationInfo = ComponentDocumentationInfo(
  title: 'TrDivider',
  description:
      'Separador visual horizontal ou vertical que cria hierarquia e organiza '
      'blocos de conteúdo relacionados sem adicionar ruído visual. Herda '
      'automaticamente cor (TrTheme.colors.outlineVariant) e espaçamento '
      '(TrTheme.spacing) do tema ativo, adaptando-se aos modos claro e escuro.',
  componentPath: 'lib/src/components/divider/tr_divider.dart',
  routePath: 'components/layout/divider',
);

/// Página de documentação do [TrDivider] usando a arquitetura `core/pages/`.
final class DividerPage extends ComponentDocumentationPage<TrDivider> {
  /// Cria uma [DividerPage].
  const DividerPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => dividerDocumentationInfo;

  @override
  ComponentOverviewTab<TrDivider> get overview =>
      const DividerOverview(info: dividerDocumentationInfo);

  @override
  ComponentVariantsTab<TrDivider> get variants =>
      const DividerVariants(info: dividerDocumentationInfo);

  @override
  ComponentCodeTab<TrDivider> get code =>
      const DividerCode(info: dividerDocumentationInfo);

  @override
  ComponentAccessibilityTab<TrDivider> get accessibility =>
      const DividerAccessibility(info: dividerDocumentationInfo);

  @override
  ComponentStorybookTab<TrDivider> get storybook =>
      const DividerStorybook(info: dividerDocumentationInfo);
}

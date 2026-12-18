import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/label_accessibility.dart';
import 'tabs/label_code.dart';
import 'tabs/label_overview.dart';
import 'tabs/label_storybook.dart';
import 'tabs/label_variants.dart';

/// Metadados canônicos de documentação do componente `TrLabel`.
const labelInfo = ComponentDocumentationInfo(
  title: 'TrLabel',
  description:
      'Primitiva de rótulo de formulário que combina rótulo principal, '
      'descrição auxiliar, mensagem de erro com liveRegion e controle filho '
      'nos eixos vertical ou horizontal.',
  componentPath: 'lib/src/components/label/tr_label.dart',
  routePath: 'components/form/label',
);

/// Página de documentação do componente `TrLabel`.
final class LabelPage extends ComponentDocumentationPage<TrLabel> {
  /// Cria uma [LabelPage].
  const LabelPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => labelInfo;

  @override
  ComponentOverviewTab<TrLabel> get overview =>
      const LabelOverview(info: labelInfo);

  @override
  ComponentVariantsTab<TrLabel> get variants =>
      const LabelVariants(info: labelInfo);

  @override
  ComponentCodeTab<TrLabel> get code => const LabelCode(info: labelInfo);

  @override
  ComponentAccessibilityTab<TrLabel> get accessibility =>
      const LabelAccessibility(info: labelInfo);

  @override
  ComponentStorybookTab<TrLabel> get storybook =>
      const LabelStorybook(info: labelInfo);
}

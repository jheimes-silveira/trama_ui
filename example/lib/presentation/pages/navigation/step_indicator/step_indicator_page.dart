import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/step_indicator_accessibility.dart';
import 'tabs/step_indicator_code.dart';
import 'tabs/step_indicator_overview.dart';
import 'tabs/step_indicator_storybook.dart';
import 'tabs/step_indicator_variants.dart';

/// Metadados canônicos de documentação do componente `TrStepIndicator`.
const stepIndicatorInfo = ComponentDocumentationInfo(
  title: 'TrStepIndicator',
  description:
      'Indicador de passos horizontal com animações suaves para fluxos de '
      'múltiplas etapas (wizards, cadastros e checkouts). Exibe estados '
      'concluído, ativo e pendente com rótulos opcionais.',
  componentPath: 'lib/src/components/tr_step_indicator.dart',
  routePath: 'components/navigation/step-indicator',
);

/// Página de documentação do componente `TrStepIndicator`.
final class StepIndicatorPage
    extends ComponentDocumentationPage<TrStepIndicator> {
  /// Cria uma [StepIndicatorPage].
  const StepIndicatorPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => stepIndicatorInfo;

  @override
  ComponentOverviewTab<TrStepIndicator> get overview =>
      const StepIndicatorOverview(info: stepIndicatorInfo);

  @override
  ComponentVariantsTab<TrStepIndicator> get variants =>
      const StepIndicatorVariants(info: stepIndicatorInfo);

  @override
  ComponentCodeTab<TrStepIndicator> get code =>
      const StepIndicatorCode(info: stepIndicatorInfo);

  @override
  ComponentAccessibilityTab<TrStepIndicator> get accessibility =>
      const StepIndicatorAccessibility(info: stepIndicatorInfo);

  @override
  ComponentStorybookTab<TrStepIndicator> get storybook =>
      const StepIndicatorStorybook(info: stepIndicatorInfo);
}

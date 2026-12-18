import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/time_field_accessibility.dart';
import 'tabs/time_field_code.dart';
import 'tabs/time_field_overview.dart';
import 'tabs/time_field_storybook.dart';
import 'tabs/time_field_variants.dart';

/// Metadados canônicos de documentação do componente `TrTimeField`.
const timeFieldInfo = ComponentDocumentationInfo(
  title: 'TrTimeField',
  description:
      'Campo de entrada de horário que combina digitação textual (HH:mm ou '
      'hh:mm AM/PM), popover ancorado com TrTimePicker e validação integrada '
      'ao FormField com mensagens localizadas.',
  componentPath: 'lib/src/components/time_field/tr_time_field.dart',
  routePath: 'components/form/time-field',
);

/// Página de documentação do componente `TrTimeField`.
final class TimeFieldPage extends ComponentDocumentationPage<TrTimeField> {
  /// Cria uma [TimeFieldPage].
  const TimeFieldPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => timeFieldInfo;

  @override
  ComponentOverviewTab<TrTimeField> get overview =>
      const TimeFieldOverview(info: timeFieldInfo);

  @override
  ComponentVariantsTab<TrTimeField> get variants =>
      const TimeFieldVariants(info: timeFieldInfo);

  @override
  ComponentCodeTab<TrTimeField> get code =>
      const TimeFieldCode(info: timeFieldInfo);

  @override
  ComponentAccessibilityTab<TrTimeField> get accessibility =>
      const TimeFieldAccessibility(info: timeFieldInfo);

  @override
  ComponentStorybookTab<TrTimeField> get storybook =>
      const TimeFieldStorybook(info: timeFieldInfo);
}

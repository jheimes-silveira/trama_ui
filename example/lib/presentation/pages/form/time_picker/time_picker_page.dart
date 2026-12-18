import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/time_picker_accessibility.dart';
import 'tabs/time_picker_code.dart';
import 'tabs/time_picker_overview.dart';
import 'tabs/time_picker_storybook.dart';
import 'tabs/time_picker_variants.dart';

/// Metadados canônicos de documentação do componente `TrTimePicker`.
const timePickerInfo = ComponentDocumentationInfo(
  title: 'TrTimePicker',
  description:
      'Seletor de horário baseado em roletas construído sobre TrPicker e '
      'TrLocalTime, suportando formatos de 24 horas e 12 horas (AM/PM), '
      'intervalos configuráveis de hora/minuto e herança do TrTheme.',
  componentPath: 'lib/src/components/time_picker/tr_time_picker.dart',
  routePath: 'components/form/time-picker',
);

/// Página de documentação do componente `TrTimePicker`.
final class TimePickerPage extends ComponentDocumentationPage<TrTimePicker> {
  /// Cria uma [TimePickerPage].
  const TimePickerPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => timePickerInfo;

  @override
  ComponentOverviewTab<TrTimePicker> get overview =>
      const TimePickerOverview(info: timePickerInfo);

  @override
  ComponentVariantsTab<TrTimePicker> get variants =>
      const TimePickerVariants(info: timePickerInfo);

  @override
  ComponentCodeTab<TrTimePicker> get code =>
      const TimePickerCode(info: timePickerInfo);

  @override
  ComponentAccessibilityTab<TrTimePicker> get accessibility =>
      const TimePickerAccessibility(info: timePickerInfo);

  @override
  ComponentStorybookTab<TrTimePicker> get storybook =>
      const TimePickerStorybook(info: timePickerInfo);
}

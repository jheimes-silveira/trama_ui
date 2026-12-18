import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/picker_accessibility.dart';
import 'tabs/picker_code.dart';
import 'tabs/picker_overview.dart';
import 'tabs/picker_storybook.dart';
import 'tabs/picker_variants.dart';

/// Metadados canônicos de documentação do componente `TrPicker`.
const pickerInfo = ComponentDocumentationInfo(
  title: 'TrPicker',
  description:
      'Seletor baseado em rodas com suporte a uma ou múltiplas colunas '
      '(TrPickerWheel), fábrica simplificada de texto (TrPicker.items), '
      'rolagem por toque/mouse e navegação por setas do teclado.',
  componentPath: 'lib/src/components/picker/tr_picker.dart',
  routePath: 'components/form/picker',
);

/// Página de documentação do componente `TrPicker`.
final class PickerPage extends ComponentDocumentationPage<TrPicker> {
  /// Cria uma [PickerPage].
  const PickerPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => pickerInfo;

  @override
  ComponentOverviewTab<TrPicker> get overview =>
      const PickerOverview(info: pickerInfo);

  @override
  ComponentVariantsTab<TrPicker> get variants =>
      const PickerVariants(info: pickerInfo);

  @override
  ComponentCodeTab<TrPicker> get code => const PickerCode(info: pickerInfo);

  @override
  ComponentAccessibilityTab<TrPicker> get accessibility =>
      const PickerAccessibility(info: pickerInfo);

  @override
  ComponentStorybookTab<TrPicker> get storybook =>
      const PickerStorybook(info: pickerInfo);
}

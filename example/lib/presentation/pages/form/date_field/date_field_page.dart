import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/date_field_accessibility.dart';
import 'tabs/date_field_code.dart';
import 'tabs/date_field_overview.dart';
import 'tabs/date_field_storybook.dart';
import 'tabs/date_field_variants.dart';

/// Metadados canônicos de documentação do componente `TrDateField`.
const dateFieldInfo = ComponentDocumentationInfo(
  title: 'TrDateField',
  description:
      'Campo de data que combina entrada textual localizada (dd/MM/yyyy em '
      'pt_BR, MM/dd/yyyy em en), TrPopover com TrCalendar integrado e '
      'validação de FormField com mensagens localizadas.',
  componentPath: 'lib/src/components/date_field/tr_date_field.dart',
  routePath: 'components/form/date-field',
);

/// Página de documentação do componente `TrDateField`.
final class DateFieldPage extends ComponentDocumentationPage<TrDateField> {
  /// Cria uma [DateFieldPage].
  const DateFieldPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => dateFieldInfo;

  @override
  ComponentOverviewTab<TrDateField> get overview =>
      const DateFieldOverview(info: dateFieldInfo);

  @override
  ComponentVariantsTab<TrDateField> get variants =>
      const DateFieldVariants(info: dateFieldInfo);

  @override
  ComponentCodeTab<TrDateField> get code =>
      const DateFieldCode(info: dateFieldInfo);

  @override
  ComponentAccessibilityTab<TrDateField> get accessibility =>
      const DateFieldAccessibility(info: dateFieldInfo);

  @override
  ComponentStorybookTab<TrDateField> get storybook =>
      const DateFieldStorybook(info: dateFieldInfo);
}

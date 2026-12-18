import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/autocomplete_accessibility.dart';
import 'tabs/autocomplete_code.dart';
import 'tabs/autocomplete_overview.dart';
import 'tabs/autocomplete_storybook.dart';
import 'tabs/autocomplete_variants.dart';

/// Metadados canônicos de documentação do componente `TrAutocomplete`.
const autocompleteInfo = ComponentDocumentationInfo(
  title: 'TrAutocomplete',
  description:
      'Campo de texto com sugestões filtradas em tempo real em um TrPopover '
      'ancorado, com suporte a navegação por teclado, filtro customizável e '
      'herança completa de tokens do TrTheme.',
  componentPath: 'lib/src/components/autocomplete/tr_autocomplete.dart',
  routePath: 'components/form/autocomplete',
);

/// Página de documentação do componente `TrAutocomplete`.
final class AutocompletePage
    extends ComponentDocumentationPage<TrAutocomplete> {
  /// Cria uma [AutocompletePage].
  const AutocompletePage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => autocompleteInfo;

  @override
  ComponentOverviewTab<TrAutocomplete> get overview =>
      const AutocompleteOverview(info: autocompleteInfo);

  @override
  ComponentVariantsTab<TrAutocomplete> get variants =>
      const AutocompleteVariants(info: autocompleteInfo);

  @override
  ComponentCodeTab<TrAutocomplete> get code =>
      const AutocompleteCode(info: autocompleteInfo);

  @override
  ComponentAccessibilityTab<TrAutocomplete> get accessibility =>
      const AutocompleteAccessibility(info: autocompleteInfo);

  @override
  ComponentStorybookTab<TrAutocomplete> get storybook =>
      const AutocompleteStorybook(info: autocompleteInfo);
}

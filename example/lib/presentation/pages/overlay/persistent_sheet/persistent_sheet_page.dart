import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/persistent_sheet_accessibility.dart';
import 'tabs/persistent_sheet_code.dart';
import 'tabs/persistent_sheet_overview.dart';
import 'tabs/persistent_sheet_storybook.dart';
import 'tabs/persistent_sheet_variants.dart';

/// Metadados canônicos de documentação do componente `TrPersistentSheet`.
const persistentSheetInfo = ComponentDocumentationInfo(
  title: 'TrPersistentSheet',
  description:
      'Folha persistente não modal compatível com TrScaffold.bottomSheet e '
      'showTrPersistentSheet, permitindo interação simultânea com o conteúdo '
      'principal, arrasto configurável e controle via TrPersistentSheetController.',
  componentPath: 'lib/src/components/persistent_sheet/tr_persistent_sheet.dart',
  routePath: 'components/overlay/persistent-sheet',
);

/// Página de documentação do componente `TrPersistentSheet`.
final class PersistentSheetPage
    extends ComponentDocumentationPage<TrPersistentSheet> {
  /// Cria uma [PersistentSheetPage].
  const PersistentSheetPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => persistentSheetInfo;

  @override
  ComponentOverviewTab<TrPersistentSheet> get overview =>
      const PersistentSheetOverview(info: persistentSheetInfo);

  @override
  ComponentVariantsTab<TrPersistentSheet> get variants =>
      const PersistentSheetVariants(info: persistentSheetInfo);

  @override
  ComponentCodeTab<TrPersistentSheet> get code =>
      const PersistentSheetCode(info: persistentSheetInfo);

  @override
  ComponentAccessibilityTab<TrPersistentSheet> get accessibility =>
      const PersistentSheetAccessibility(info: persistentSheetInfo);

  @override
  ComponentStorybookTab<TrPersistentSheet> get storybook =>
      const PersistentSheetStorybook(info: persistentSheetInfo);
}

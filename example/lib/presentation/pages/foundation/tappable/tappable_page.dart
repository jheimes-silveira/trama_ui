import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/tappable_accessibility.dart';
import 'tabs/tappable_code.dart';
import 'tabs/tappable_overview.dart';
import 'tabs/tappable_storybook.dart';
import 'tabs/tappable_variants.dart';

/// Metadados canônicos de documentação do componente `TrTappable`.
const tappableInfo = ComponentDocumentationInfo(
  title: 'TrTappable',
  description:
      'Superfície interativa primitiva que unifica estados hovered, pressed, '
      'focused, selected e disabled com TrFocusedOutline integrado, Semantics, '
      'ativação por teclado (Enter/Space) e animação tátil opcional via '
      'TrTappable.animated.',
  componentPath: 'lib/src/components/tappable/tr_tappable.dart',
  routePath: 'components/foundation/tappable',
);

/// Página de documentação do componente `TrTappable`.
final class TappablePage extends ComponentDocumentationPage<TrTappable> {
  /// Cria uma [TappablePage].
  const TappablePage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => tappableInfo;

  @override
  ComponentOverviewTab<TrTappable> get overview =>
      const TappableOverview(info: tappableInfo);

  @override
  ComponentVariantsTab<TrTappable> get variants =>
      const TappableVariants(info: tappableInfo);

  @override
  ComponentCodeTab<TrTappable> get code =>
      const TappableCode(info: tappableInfo);

  @override
  ComponentAccessibilityTab<TrTappable> get accessibility =>
      const TappableAccessibility(info: tappableInfo);

  @override
  ComponentStorybookTab<TrTappable> get storybook =>
      const TappableStorybook(info: tappableInfo);
}

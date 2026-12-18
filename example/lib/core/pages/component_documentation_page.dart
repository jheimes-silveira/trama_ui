import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../presentation/widgets/component_doc_tabs_scaffold.dart';
import 'models/component_documentation_info.dart';
import 'tabs/component_accessibility_tab.dart';
import 'tabs/component_code_tab.dart';
import 'tabs/component_overview_tab.dart';
import 'tabs/component_storybook_tab.dart';
import 'tabs/component_variants_tab.dart';

/// Base fechada para páginas de documentação de componentes da `trama_ui`.
///
/// Aplica o padrão **Template Method** respeitando **Open/Closed**:
/// - **Fechado para modificação**: ordem das 5 abas, ids (`overview`,
///   `variants`, `code`, `accessibility`, `storybook`), rótulos, ícones e
///   sincronização com `?tab=` via [ComponentDocTabsScaffold].
/// - **Aberto para extensão**: cada componente cria uma `final class` que
///   estende `ComponentDocumentationPage<TrMeuComponente>` e fornece [info] e
///   as 5 abas tipadas com o mesmo `T`.
abstract base class ComponentDocumentationPage<T extends Widget>
    extends StatelessWidget {
  /// Cria uma [ComponentDocumentationPage].
  const ComponentDocumentationPage({super.key, this.initialTabId});

  /// ID opcional da aba inicial (útil em testes standalone sem `GoRouter`).
  final String? initialTabId;

  /// Tipo real do componente documentado, útil para testes e diagnósticos.
  Type get componentType => T;

  /// Metadados canônicos compartilhados com todas as 5 abas.
  ComponentDocumentationInfo get info;

  /// Aba **Visão Geral** (`overview`).
  ComponentOverviewTab<T> get overview;

  /// Aba **Variantes** (`variants`).
  ComponentVariantsTab<T> get variants;

  /// Aba **Código** (`code`).
  ComponentCodeTab<T> get code;

  /// Aba **Acessibilidade** (`accessibility`).
  ComponentAccessibilityTab<T> get accessibility;

  /// Aba **Storybook** (`storybook`).
  ComponentStorybookTab<T> get storybook;

  @nonVirtual
  @override
  Widget build(BuildContext context) {
    final pageInfo = info;
    final overviewTab = overview;
    final variantsTab = variants;
    final codeTab = code;
    final accessibilityTab = accessibility;
    final storybookTab = storybook;

    assert(
      overviewTab.info == pageInfo,
      '${pageInfo.title}: overview.info diverge do info da página.',
    );
    assert(
      variantsTab.info == pageInfo,
      '${pageInfo.title}: variants.info diverge do info da página.',
    );
    assert(
      codeTab.info == pageInfo,
      '${pageInfo.title}: code.info diverge do info da página.',
    );
    assert(
      accessibilityTab.info == pageInfo,
      '${pageInfo.title}: accessibility.info diverge do info da página.',
    );
    assert(
      storybookTab.info == pageInfo,
      '${pageInfo.title}: storybook.info diverge do info da página.',
    );

    return ComponentDocTabsScaffold(
      routePath: pageInfo.routePath,
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: overviewTab,
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: variantsTab,
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: codeTab,
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: accessibilityTab,
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: storybookTab,
        ),
      ],
    );
  }
}

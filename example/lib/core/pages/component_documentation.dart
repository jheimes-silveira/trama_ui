/// Núcleo fechado da arquitetura de páginas de documentação de componentes da
/// `trama_ui`.
///
/// Importe apenas este barrel file ao criar uma nova página de documentação em
/// `example/lib/presentation/pages/<categoria>/<componente>/`.
library;

export '../../presentation/widgets/do_and_dont_widgets.dart'
    show DoAndDontType, StateItem;
export '../../presentation/widgets/documentation_widgets.dart'
    show DocumentationCodeBlock;
export 'component_documentation_page.dart';
export 'models/component_documentation_info.dart';
export 'models/documentation_api_reference.dart';
export 'models/documentation_do_and_dont.dart';
export 'models/documentation_example.dart';
export 'models/documentation_storybook_spec.dart';
export 'tabs/component_accessibility_tab.dart';
export 'tabs/component_code_tab.dart';
export 'tabs/component_overview_tab.dart';
export 'tabs/component_storybook_tab.dart';
export 'tabs/component_variants_tab.dart';
export 'widgets/documentation_api_table.dart';

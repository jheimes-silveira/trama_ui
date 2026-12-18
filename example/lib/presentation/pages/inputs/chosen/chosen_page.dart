// ignore_for_file: deprecated_member_use

import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/chosen_accessibility.dart';
import 'tabs/chosen_code.dart';
import 'tabs/chosen_overview.dart';
import 'tabs/chosen_storybook.dart';
import 'tabs/chosen_variants.dart';

/// Metadados canônicos de documentação do componente `TrChosen`.
const chosenInfo = ComponentDocumentationInfo(
  title: 'TrChosen',
  description:
      'Componente de seleção suspensa avançado com suporte a seleção única, '
      'seleção múltipla, busca incremental, agrupamento de opções e navegação '
      'completa por teclado, herdando cores, espaçamentos e tipografia do TrTheme.',
  componentPath: 'lib/src/components/tr_chosen.dart',
  routePath: 'selecao-escolhida',
);

/// Página de documentação do componente `TrChosen`.
final class ChosenPage extends ComponentDocumentationPage<TrChosen<String>> {
  /// Cria uma [ChosenPage].
  const ChosenPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => chosenInfo;

  @override
  ComponentOverviewTab<TrChosen<String>> get overview =>
      const ChosenOverview(info: chosenInfo);

  @override
  ComponentVariantsTab<TrChosen<String>> get variants =>
      const ChosenVariants(info: chosenInfo);

  @override
  ComponentCodeTab<TrChosen<String>> get code =>
      const ChosenCode(info: chosenInfo);

  @override
  ComponentAccessibilityTab<TrChosen<String>> get accessibility =>
      const ChosenAccessibility(info: chosenInfo);

  @override
  ComponentStorybookTab<TrChosen<String>> get storybook =>
      const ChosenStorybook(info: chosenInfo);
}

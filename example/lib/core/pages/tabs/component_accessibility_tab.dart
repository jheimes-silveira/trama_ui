import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../../presentation/widgets/do_and_dont_widgets.dart';
import '../../../presentation/widgets/documentation_widgets.dart';
import '../models/component_documentation_info.dart';
import '../models/documentation_api_reference.dart';
import '../models/documentation_do_and_dont.dart';

/// Base fechada da aba **Acessibilidade** (`accessibility`).
///
/// Responde à pergunta: **"Como uso sem excluir ninguém?"**.
///
/// Renderiza em ordem fixa:
/// 1. `Critérios WCAG 2.1 AA Atendidos` via [UsageRule];
/// 2. `Boas Práticas (Do & Don't)` exclusivo de acessibilidade via
///    [DoAndDontList];
/// 3. Demonstração opcional (escala de texto ou navegação por teclado) quando
///    [buildDemo] retornar um widget.
abstract base class ComponentAccessibilityTab<T extends Widget>
    extends StatelessWidget {
  /// Cria uma [ComponentAccessibilityTab].
  const ComponentAccessibilityTab({super.key, required this.info});

  /// Metadados canônicos do componente documentado.
  final ComponentDocumentationInfo info;

  /// Critérios WCAG 2.1 AA realmente atendidos pelo componente no fonte.
  List<DocumentationWcagRule> get wcagRules;

  /// Diretrizes Do & Don't **exclusivas de acessibilidade** (2 a 4 *Do* e
  /// 2 a 4 *Don't*).
  ///
  /// Não deve repetir itens da lista de uso da aba Visão Geral.
  List<DocumentationDoAndDont<T>> get accessibilityDoAndDont;

  /// Demonstração prática opcional (ex.: escala de texto ampliada ou teclado).
  Widget? buildDemo(BuildContext context) => null;

  @nonVirtual
  @override
  Widget build(BuildContext context) {
    final rules = wcagRules;
    final doAndDont = accessibilityDoAndDont;
    final demo = buildDemo(context);

    final doCount = doAndDont
        .where((item) => item.type == DoAndDontType.do_)
        .length;
    final dontCount = doAndDont
        .where((item) => item.type == DoAndDontType.dont_)
        .length;

    assert(
      rules.isNotEmpty,
      '${info.title} (Acessibilidade): wcagRules deve conter ao menos 1 '
      'critério WCAG atendido.',
    );
    assert(
      doCount >= 2 && doCount <= 4,
      '${info.title} (Acessibilidade): accessibilityDoAndDont exige entre 2 e '
      '4 itens Do (recebido: $doCount).',
    );
    assert(
      dontCount >= 2 && dontCount <= 4,
      '${info.title} (Acessibilidade): accessibilityDoAndDont exige entre 2 e '
      '4 itens Don\'t (recebido: $dontCount).',
    );

    return DocumentationPage(
      title: info.accessibilityTitle,
      description:
          'Critérios WCAG 2.1 AA e boas práticas de tecnologia assistiva para '
          '${info.title}.',
      componentPath: info.componentPath,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description:
                'Requisitos verificados no código-fonte de ${info.title}.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final rule in rules)
                  UsageRule(
                    rule: rule.formattedRule,
                    description: rule.description,
                  ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description:
                'Orientações exclusivas de acessibilidade para garantir '
                'semântica, contraste e navegação inclusiva.',
            child: DoAndDontList(
              items: [
                for (final item in doAndDont) item.toDoAndDontItem(context),
              ],
            ),
          ),
          if (demo != null)
            ComponentSection(
              title: 'Demonstração de Acessibilidade',
              description:
                  'Comportamento prático de ${info.title} em cenários de '
                  'acessibilidade.',
              child: demo,
            ),
        ],
      ),
    );
  }
}

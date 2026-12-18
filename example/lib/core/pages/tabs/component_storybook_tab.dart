import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../models/component_documentation_info.dart';
import '../models/documentation_storybook_spec.dart';

/// Base fechada da aba **Storybook** (`storybook`).
///
/// Responde à pergunta: **"Quero testar combinações."**.
///
/// Valida que a subclasse fornece exatamente 3 contextos reais e entre 4 e 6
/// cenários prontos, acrescentando automaticamente o contexto `Isolado` na
/// [DocumentationStorybookSpec] entregue a [buildStorybook].
///
/// A base não conhece `storybook_ds`; o widget folha `StatefulWidget` criado
/// pela subclasse segue integralmente a skill `create-new-storybook-ds`.
abstract base class ComponentStorybookTab<T extends Widget>
    extends StatelessWidget {
  /// Cria uma [ComponentStorybookTab].
  const ComponentStorybookTab({super.key, required this.info});

  /// Metadados canônicos do componente documentado.
  final ComponentDocumentationInfo info;

  /// Exatamente 3 contextos reais de uso (o modo `Isolado` é acrescentado pela
  /// base).
  List<DocumentationStorybookContext<T>> get contexts;

  /// De 4 a 6 cenários prontos em 1 clique.
  List<DocumentationStorybookScenario> get scenarios;

  /// Constrói a story interativa recebendo a [spec] já montada com os 3
  /// contextos reais + `Isolado` e os cenários prontos.
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<T> spec,
  );

  @nonVirtual
  @override
  Widget build(BuildContext context) {
    final realContexts = contexts;
    final scenarioList = scenarios;

    assert(
      realContexts.length == 3,
      '${info.title} (Storybook): contexts exige exatamente 3 contextos reais '
      '(recebido: ${realContexts.length}). O modo Isolado é acrescentado pela '
      'base.',
    );
    assert(
      scenarioList.length >= 4 && scenarioList.length <= 6,
      '${info.title} (Storybook): scenarios exige entre 4 e 6 cenários prontos '
      '(recebido: ${scenarioList.length}).',
    );

    final spec = DocumentationStorybookSpec<T>(
      contexts: <DocumentationStorybookContext<T>>[
        ...realContexts,
        DocumentationStorybookSpec.isolatedContext<T>(),
      ],
      scenarios: scenarioList,
    );

    return buildStorybook(context, spec);
  }
}

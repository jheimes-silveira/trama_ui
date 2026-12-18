import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../presentation/widgets/do_and_dont_widgets.dart';
import '../../../presentation/widgets/documentation_widgets.dart';
import '../models/component_documentation_info.dart';
import '../models/documentation_do_and_dont.dart';
import '../models/documentation_example.dart';

/// Base fechada da aba **Visão Geral** (`overview`).
///
/// Responde à pergunta: **"O que é e quando uso?"**.
///
/// A subclasse concreta deve ser `final class` estendendo esta base com o tipo
/// real do componente [T] e implementar apenas os hooks [buildPlayground],
/// [usageDoAndDont] e [realExamples]. Estado interativo do playground deve
/// ficar em um widget folha `StatefulWidget`, nunca nesta aba.
abstract base class ComponentOverviewTab<T extends Widget>
    extends StatelessWidget {
  /// Cria uma [ComponentOverviewTab].
  const ComponentOverviewTab({super.key, required this.info});

  /// Metadados canônicos do componente documentado.
  final ComponentDocumentationInfo info;

  /// Constrói o playground interativo com controles reais da API.
  Widget buildPlayground(BuildContext context);

  /// Diretrizes Do & Don't de **uso/produto** (3 a 5 *Do* e 3 a 5 *Don't*).
  ///
  /// Itens de acessibilidade não entram aqui; pertencem à aba Acessibilidade.
  List<DocumentationDoAndDont<T>> get usageDoAndDont;

  /// Exemplos visuais em situações reais de uso (3 a 4 cenários).
  List<DocumentationExample<T>> get realExamples;

  @nonVirtual
  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final doAndDont = usageDoAndDont;
    final examples = realExamples;

    final doCount = doAndDont
        .where((item) => item.type == DoAndDontType.do_)
        .length;
    final dontCount = doAndDont
        .where((item) => item.type == DoAndDontType.dont_)
        .length;

    assert(
      doCount >= 3 && doCount <= 5,
      '${info.title} (Visão Geral): usageDoAndDont exige entre 3 e 5 itens Do '
      '(recebido: $doCount).',
    );
    assert(
      dontCount >= 3 && dontCount <= 5,
      '${info.title} (Visão Geral): usageDoAndDont exige entre 3 e 5 itens '
      'Don\'t (recebido: $dontCount).',
    );
    assert(
      examples.length >= 3 && examples.length <= 4,
      '${info.title} (Visão Geral): realExamples exige entre 3 e 4 exemplos '
      'em situações reais (recebido: ${examples.length}).',
    );

    return DocumentationPage(
      title: info.overviewTitle,
      description: info.description,
      componentPath: info.componentPath,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Experimente as principais propriedades de ${info.title} em '
                'tempo real.',
            child: buildPlayground(context),
          ),
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description:
                'Diretrizes práticas de produto e composição para decidir '
                'quando adotar ${info.title}.',
            child: DoAndDontList(
              items: [
                for (final item in doAndDont) item.toDoAndDontItem(context),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description:
                'Composições realistas demonstrando ${info.title} em fluxos '
                'autênticos de aplicação.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < examples.length; i++) ...[
                  if (i > 0) SizedBox(height: ds.spacing.md),
                  _RealExampleCard<T>(example: examples[i]),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RealExampleCard<T extends Widget> extends StatelessWidget {
  const _RealExampleCard({required this.example});

  final DocumentationExample<T> example;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return TrCard(
      child: Padding(
        padding: EdgeInsets.all(ds.spacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              example.title,
              style: ds.typography.titleSmall.copyWith(
                fontWeight: FontWeight.w600,
                color: ds.colors.onSurface,
              ),
            ),
            SizedBox(height: ds.spacing.xxs),
            Text(
              example.description,
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
            SizedBox(height: ds.spacing.md),
            example.buildPreview(context),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../presentation/widgets/documentation_widgets.dart';
import '../models/component_documentation_info.dart';
import '../models/documentation_api_reference.dart';
import '../widgets/documentation_api_table.dart';

/// Base fechada da aba **Código** (`code`).
///
/// Responde à pergunta: **"Como uso na prática e qual é a API completa?"**.
///
/// Renderiza em ordem fixa:
/// 1. Snippets de código via [DocumentationCodeBlock] (`TrJsonView.code`);
/// 2. Tabela de construtores (somente quando houver construtor nomeado);
/// 3. Tabela única de parâmetros;
/// 4. Tabela de propriedades do `*Style` (quando houver);
/// 5. Mini-tabelas de enums públicos (quando houver).
abstract base class ComponentCodeTab<T extends Widget> extends StatelessWidget {
  /// Cria uma [ComponentCodeTab].
  const ComponentCodeTab({super.key, required this.info});

  /// Metadados canônicos do componente documentado.
  final ComponentDocumentationInfo info;

  /// Snippets de código Dart renderizados com [DocumentationCodeBlock].
  List<DocumentationCodeSnippet> get snippets;

  /// Construtores públicos do componente (padrão e nomeados).
  List<DocumentationConstructor> get constructors;

  /// Todos os parâmetros públicos do componente, na ordem de declaração.
  List<DocumentationParameter> get parameters;

  /// Propriedades da classe `*Style`, quando o componente possuir uma.
  List<DocumentationParameter> get styleParameters =>
      const <DocumentationParameter>[];

  /// Nome da classe de estilo (padrão: `'${info.title}Style'`).
  String? get styleName => null;

  /// Enums públicos usados como parâmetros do componente.
  List<DocumentationEnumReference> get enums =>
      const <DocumentationEnumReference>[];

  @nonVirtual
  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final codeSnippets = snippets;
    final constructorList = constructors;
    final parameterList = parameters;
    final styleParameterList = styleParameters;
    final enumList = enums;

    final hasBasicUsage = codeSnippets.any(
      (s) => s.kind == DocumentationSnippetKind.basicUsage,
    );
    final hasRealScenario = codeSnippets.any(
      (s) => s.kind == DocumentationSnippetKind.realScenario,
    );

    assert(
      hasBasicUsage,
      '${info.title} (Código): snippets exige ao menos 1 snippet do tipo '
      'DocumentationSnippetKind.basicUsage.',
    );
    assert(
      hasRealScenario,
      '${info.title} (Código): snippets exige ao menos 1 snippet do tipo '
      'DocumentationSnippetKind.realScenario.',
    );

    final namedConstructors = constructorList
        .where((c) => !c.isDefault)
        .toList();
    for (final named in namedConstructors) {
      final hasNamedSnippet = codeSnippets.any(
        (s) =>
            s.kind == DocumentationSnippetKind.namedConstructor &&
            s.constructorName == named.name,
      );
      assert(
        hasNamedSnippet,
        '${info.title} (Código): construtor nomeado "${named.name}" exige ao '
        'menos 1 snippet DocumentationSnippetKind.namedConstructor com '
        'constructorName == "${named.name}".',
      );
    }

    final seenParameterNames = <String>{};
    for (final param in parameterList) {
      final isUnique = seenParameterNames.add(param.name);
      assert(
        isUnique,
        '${info.title} (Código): parâmetro duplicado "${param.name}" na tabela '
        'única de parâmetros.',
      );
    }

    final hasNamedConstructors = namedConstructors.isNotEmpty;
    final resolvedStyleName = styleName ?? '${info.title}Style';

    return DocumentationPage(
      title: info.codeTitle,
      description:
          'Exemplos prontos para copiar e referência completa da API pública '
          'de ${info.title}.',
      componentPath: info.componentPath,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Exemplos de Código',
            description:
                'Snippets Dart válidos contra a API real de ${info.title}.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < codeSnippets.length; i++) ...[
                  if (i > 0) SizedBox(height: ds.spacing.md),
                  DocumentationCodeBlock(
                    title: codeSnippets[i].title,
                    code: codeSnippets[i].code,
                  ),
                ],
              ],
            ),
          ),
          if (hasNamedConstructors)
            ComponentSection(
              title: 'Construtores de ${info.title}',
              description:
                  'Resumo dos construtores disponíveis e quando escolher cada '
                  'um.',
              child: DocumentationConstructorTable(
                constructors: constructorList,
              ),
            ),
          ComponentSection(
            title: 'Parâmetros de ${info.title}',
            description:
                'Todos os parâmetros públicos na ordem de declaração no '
                'código-fonte.',
            child: DocumentationParameterTable(
              parameters: parameterList,
              showAvailableIn: hasNamedConstructors,
            ),
          ),
          if (styleParameterList.isNotEmpty)
            ComponentSection(
              title: 'Propriedades de $resolvedStyleName',
              description:
                  'Customização visual de ${info.title} com fallback para os '
                  'tokens de TrTheme.',
              child: DocumentationParameterTable(
                parameters: styleParameterList,
              ),
            ),
          for (final enumRef in enumList)
            ComponentSection(
              title: 'Valores de ${enumRef.name}',
              description:
                  'Valores públicos do enum ${enumRef.name} e seus efeitos.',
              child: DocumentationEnumTable(enumReference: enumRef),
            ),
        ],
      ),
    );
  }
}

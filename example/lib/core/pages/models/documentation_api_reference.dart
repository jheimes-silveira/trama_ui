import 'package:flutter/foundation.dart';

/// Parâmetro público de um componente ou de sua classe `*Style`.
///
/// Mantém obrigatoriedade ([isRequired]) e nulidade ([acceptsNull]) como campos
/// separados e obrigatórios, impedindo omissões na tabela de API.
@immutable
final class DocumentationParameter {
  /// Cria um [DocumentationParameter].
  const DocumentationParameter({
    required this.name,
    required this.type,
    required this.isRequired,
    required this.acceptsNull,
    required this.defaultValue,
    required this.description,
    this.availableIn = const <String>[],
  });

  /// Nome exato do parâmetro conforme declarado no construtor/classe.
  final String name;

  /// Tipo exato em Dart, incluindo genéricos e assinaturas de callback.
  final String type;

  /// `true` se for `required` ou posicional sem valor padrão.
  final bool isRequired;

  /// `true` se o tipo aceitar `null`.
  final bool acceptsNull;

  /// Valor padrão literal ou regra/token de fallback (ex.: `'false'`, `'—'`).
  final String defaultValue;

  /// Construtores em que o parâmetro está disponível (vazio quando há apenas o
  /// construtor padrão).
  final List<String> availableIn;

  /// Descrição objetiva do efeito prático, restrições e responsabilidade de
  /// ciclo de vida.
  final String description;
}

/// Construtor público de um componente (padrão ou nomeado).
@immutable
final class DocumentationConstructor {
  /// Cria um [DocumentationConstructor].
  const DocumentationConstructor({
    required this.signature,
    required this.whenToUse,
    required this.differencesFromDefault,
    this.name = '',
    this.requiredParameters = const <String>[],
    this.isDefault = false,
  }) : assert(
         isDefault || name.length > 0,
         'Construtor nomeado deve informar um name não vazio para vínculo com '
         'o snippet correspondente.',
       );

  /// Identificador do construtor nomeado (ex.: `'horizontal'`, `'icon'`).
  ///
  /// Deve corresponder ao `constructorName` do [DocumentationCodeSnippet] de
  /// tipo [DocumentationSnippetKind.namedConstructor]. Vazio no construtor
  /// padrão.
  final String name;

  /// Assinatura curta exibida na tabela (ex.: `'TrDivider.horizontal(...)'`).
  final String signature;

  /// Caso de uso que justifica escolher este construtor.
  final String whenToUse;

  /// Lista de parâmetros obrigatórios deste construtor (vazia exibe `'nenhum'`).
  final List<String> requiredParameters;

  /// Diferenças em relação ao construtor padrão (parâmetros exclusivos,
  /// ausentes ou padrões alterados).
  final String differencesFromDefault;

  /// Indica se este é o construtor padrão do componente.
  final bool isDefault;
}

/// Valor individual de um enum público documentado na aba Código.
@immutable
final class DocumentationEnumValue {
  /// Cria um [DocumentationEnumValue].
  const DocumentationEnumValue({required this.name, required this.description});

  /// Nome do valor do enum (ex.: `'TrDividerAxis.horizontal'`).
  final String name;

  /// Efeito prático do valor no componente.
  final String description;
}

/// Referência de um enum público usado como parâmetro do componente.
@immutable
final class DocumentationEnumReference {
  /// Cria uma [DocumentationEnumReference].
  const DocumentationEnumReference({required this.name, required this.values})
    : assert(
        values.length > 0,
        'DocumentationEnumReference deve listar ao menos um valor.',
      );

  /// Nome do enum público (ex.: `'TrDividerAxis'`).
  final String name;

  /// Valores do enum e seus efeitos.
  final List<DocumentationEnumValue> values;
}

/// Categoria semântica de um snippet na aba Código.
enum DocumentationSnippetKind {
  /// Importação e uso mínimo que compila e renderiza.
  basicUsage,

  /// Exemplo dedicado a um construtor nomeado específico.
  namedConstructor,

  /// Código de um cenário real de produto.
  realScenario,

  /// Customização de estilo ou tema (`*Style`).
  styling,

  /// Uso de acessibilidade (`semanticsLabel` ou equivalente).
  accessibility,
}

/// Snippet de código Dart renderizado via `DocumentationCodeBlock` / `TrJsonView`.
@immutable
final class DocumentationCodeSnippet {
  /// Cria um [DocumentationCodeSnippet].
  const DocumentationCodeSnippet({
    required this.title,
    required this.code,
    required this.kind,
    this.constructorName,
  }) : assert(
         kind != DocumentationSnippetKind.namedConstructor ||
             (constructorName != null && constructorName.length > 0),
         'Snippet do tipo namedConstructor deve informar constructorName '
         'correspondente ao DocumentationConstructor.name.',
       );

  /// Título exibido no cabeçalho do bloco de código.
  final String title;

  /// Código Dart puro copiado exatamente para a área de transferência.
  final String code;

  /// Categoria do snippet para validação de cobertura mínima.
  final DocumentationSnippetKind kind;

  /// Nome do construtor nomeado quando [kind] é
  /// [DocumentationSnippetKind.namedConstructor].
  final String? constructorName;
}

/// Regra WCAG 2.1 AA atendida pelo componente, exibida na aba Acessibilidade.
@immutable
final class DocumentationWcagRule {
  /// Cria uma [DocumentationWcagRule].
  const DocumentationWcagRule({
    required this.criterion,
    required this.title,
    required this.description,
  });

  /// Código do critério (ex.: `'1.3.1'`, `'4.1.2'`, `'1.4.11'`).
  final String criterion;

  /// Nome do critério (ex.: `'Informações e Relações'`).
  final String title;

  /// Como o componente atende a este critério na prática.
  final String description;

  /// Rótulo formatado para `UsageRule`.
  String get formattedRule => '$criterion $title';
}

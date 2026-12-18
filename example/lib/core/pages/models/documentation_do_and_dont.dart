import 'package:material_ui/material_ui.dart';

import '../../../presentation/widgets/do_and_dont_widgets.dart';
import 'documentation_example.dart';

/// Item tipado de diretriz Do / Don't para uso (Visão Geral) ou acessibilidade.
///
/// Exige ao menos um exemplo prático visual ([example]) ou trecho de código
/// ([code]), conforme a skill `create-new-componente-doc`.
@immutable
final class DocumentationDoAndDont<T extends Widget> {
  /// Cria um [DocumentationDoAndDont].
  DocumentationDoAndDont({
    required this.type,
    required this.title,
    required this.description,
    this.example,
    this.code,
  }) : assert(
         example != null || (code != null && code.trim().isNotEmpty),
         'DocumentationDoAndDont("$title") deve fornecer ao menos um exemplo '
         'visual (example) ou snippet (code).',
       );

  /// Classificação do item (`DoAndDontType.do_` ou `DoAndDontType.dont_`).
  final DoAndDontType type;

  /// Título curto e acionável da diretriz.
  final String title;

  /// Explicação prática do porquê seguir ou evitar o padrão.
  final String description;

  /// Exemplo visual opcional usando o componente real [T].
  final DocumentationExample<T>? example;

  /// Trecho de código opcional para antipadrões de API ou escala.
  final String? code;

  /// Converte este modelo para o [DoAndDontItem] compartilhado.
  DoAndDontItem toDoAndDontItem(BuildContext context) {
    return DoAndDontItem(
      type: type,
      title: title,
      description: description,
      example: example?.buildPreview(context),
      code: code,
    );
  }
}

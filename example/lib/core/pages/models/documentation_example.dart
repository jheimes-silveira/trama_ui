import 'package:material_ui/material_ui.dart';

/// Exemplo visual tipado pelo componente documentado [T].
///
/// Garante em tempo de compilação que o exemplo instancia o componente real [T]
/// via [componentBuilder], podendo inseri-lo em uma composição realista de tela
/// por meio de [contextBuilder].
@immutable
final class DocumentationExample<T extends Widget> {
  /// Cria um [DocumentationExample].
  const DocumentationExample({
    required this.title,
    required this.description,
    required this.componentBuilder,
    this.contextBuilder,
  });

  /// Título curto do cenário real ou demonstração.
  final String title;

  /// Explicação do contexto e do problema que o componente resolve na tela.
  final String description;

  /// Construtor obrigatório da instância real do componente [T].
  final T Function(BuildContext context) componentBuilder;

  /// Composição opcional ao redor de [component] para demonstrá-lo em situação
  /// real de uso.
  final Widget Function(BuildContext context, T component)? contextBuilder;

  /// Renderiza o preview completo do exemplo, compondo [componentBuilder] com
  /// [contextBuilder] quando informado.
  Widget buildPreview(BuildContext context) {
    final component = componentBuilder(context);
    return contextBuilder?.call(context, component) ?? component;
  }
}

/// Variante visual tipada pelo componente documentado [T].
///
/// Une nome e descrição do catálogo com um [DocumentationExample] que demonstra
/// a variante em mini contexto real.
@immutable
final class DocumentationVariant<T extends Widget> {
  /// Cria uma [DocumentationVariant].
  const DocumentationVariant({
    required this.name,
    required this.description,
    required this.example,
  });

  /// Nome da variante (ex.: `'Horizontal'`, `'Vertical'`, `'Outlined'`).
  final String name;

  /// Descrição breve do papel e quando usar esta variante.
  final String description;

  /// Demonstração visual da variante usando o componente real [T].
  final DocumentationExample<T> example;
}

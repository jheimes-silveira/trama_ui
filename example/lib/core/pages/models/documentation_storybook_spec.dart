import 'package:material_ui/material_ui.dart';

/// Contexto real de apresentação do componente [T] dentro do Storybook.
@immutable
final class DocumentationStorybookContext<T extends Widget> {
  /// Cria um [DocumentationStorybookContext].
  const DocumentationStorybookContext({
    required this.id,
    required this.label,
    required this.caption,
    required this.contextBuilder,
  });

  /// Identificador estável do contexto (ex.: `'checkout'`, `'standalone'`).
  final String id;

  /// Rótulo curto exibido no seletor de contexto.
  final String label;

  /// Frase curta explicando o papel do componente neste contexto.
  final String caption;

  /// Constrói a composição real ao redor da instância única de [component].
  final Widget Function(BuildContext context, T component) contextBuilder;
}

/// Cenário pronto (preset de 1 clique) do Storybook.
@immutable
final class DocumentationStorybookScenario {
  /// Cria um [DocumentationStorybookScenario].
  const DocumentationStorybookScenario({
    required this.name,
    required this.description,
  });

  /// Nome curto do cenário exibido no chip de preset.
  final String name;

  /// Descrição do caso real representado pelo cenário.
  final String description;
}

/// Especificação montada pela base [ComponentStorybookTab] e entregue ao
/// builder concreto da story.
///
/// Contém os 3 contextos reais declarados pela subclasse seguidos pelo contexto
/// `Isolado` acrescentado automaticamente pela base, além dos 4 a 6 cenários
/// prontos.
@immutable
final class DocumentationStorybookSpec<T extends Widget> {
  /// Cria uma [DocumentationStorybookSpec].
  const DocumentationStorybookSpec({
    required this.contexts,
    required this.scenarios,
  });

  /// Lista completa de contextos (3 reais + modo `Isolado`).
  final List<DocumentationStorybookContext<T>> contexts;

  /// Lista de 4 a 6 cenários prontos.
  final List<DocumentationStorybookScenario> scenarios;

  /// Cria o contexto padrão `Isolado` acrescentado pela base.
  static DocumentationStorybookContext<T> isolatedContext<T extends Widget>() {
    return DocumentationStorybookContext<T>(
      id: 'standalone',
      label: 'Isolado',
      caption: 'Inspeção focada apenas no componente, sem composição ao redor.',
      contextBuilder: (context, component) => Center(child: component),
    );
  }
}

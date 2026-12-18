import 'package:flutter/foundation.dart';

/// Metadados canônicos de um componente documentado no app de exemplo.
///
/// Compartilhado entre a página ([ComponentDocumentationPage]) e as 5 abas
/// padrão para garantir consistência de título, descrição, caminho do fonte e
/// rota.
@immutable
final class ComponentDocumentationInfo {
  /// Cria um [ComponentDocumentationInfo].
  const ComponentDocumentationInfo({
    required this.title,
    required this.description,
    required this.componentPath,
    required this.routePath,
  });

  /// Nome público do componente (ex.: `'TrDivider'`, `'TrSearchField'`).
  final String title;

  /// Explicação clara do papel do componente na UI e herança de [TrTheme].
  final String description;

  /// Caminho relativo do componente no pacote (ex.: `'lib/src/components/layout/divider/tr_divider.dart'`).
  final String componentPath;

  /// Caminho de rota usado na sincronização de `?tab=` (ex.: `'components/layout/divider'`).
  final String routePath;

  /// Título derivado para a aba **Visão Geral**.
  String get overviewTitle => title;

  /// Título derivado para a aba **Variantes**.
  String get variantsTitle => '$title — Variantes';

  /// Título derivado para a aba **Código**.
  String get codeTitle => '$title — Código';

  /// Título derivado para a aba **Acessibilidade**.
  String get accessibilityTitle => '$title — Acessibilidade';

  /// Título derivado para a aba **Storybook**.
  String get storybookTitle => '$title — Storybook';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is ComponentDocumentationInfo &&
        other.title == title &&
        other.description == description &&
        other.componentPath == componentPath &&
        other.routePath == routePath;
  }

  @override
  int get hashCode => Object.hash(title, description, componentPath, routePath);

  @override
  String toString() {
    return 'ComponentDocumentationInfo('
        'title: $title, '
        'componentPath: $componentPath, '
        'routePath: $routePath'
        ')';
  }
}

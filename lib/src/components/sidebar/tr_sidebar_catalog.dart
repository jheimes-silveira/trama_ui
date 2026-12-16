import 'package:flutter/foundation.dart' show immutable;
import 'package:trama_ui/src/components/sidebar/tr_sidebar.dart';

/// Entrada do catálogo de busca da sidebar, derivada de [TrSidebarGroup]s
/// por [TrSidebarCatalog.derive].
@immutable
final class TrSidebarCatalogEntry {
  /// Cria uma [TrSidebarCatalogEntry].
  const TrSidebarCatalogEntry({
    required this.id,
    required this.label,
    this.description,
    required this.category,
  });

  /// Identificador do destino: o `id` da folha, ou o `destinationId` do
  /// grupo navegável.
  final String id;

  /// Rótulo exibido na busca (o `label` da folha).
  final String label;

  /// Descrição da folha, quando fornecida; casa no filtro de busca.
  final String? description;

  /// Categoria da entrada: o `label` do grupo pai.
  final String category;
}

/// Derivação e filtro do catálogo de busca a partir da árvore de grupos
/// declarada pelo consumidor (`TrSidebarCatalog.derive`/`filter`).
///
/// Funções puras — sem widget, sem I/O e sem estado: o catálogo é
/// computado sob demanda a partir dos [TrSidebarGroup]s atuais, na ordem
/// declarada. Entrada sem correspondente na árvore não existe na busca
/// (RN-09).
abstract final class TrSidebarCatalog {
  /// Deriva o catálogo percorrendo [groups] na ordem declarada.
  ///
  /// Um grupo [TrSidebarGroupMode.expandable] contribui uma entrada por
  /// folha (`id`/`label`/`description` da folha, categoria = `label` do
  /// grupo). Um grupo [TrSidebarGroupMode.navigable] contribui **uma**
  /// entrada: `id` = `destinationId`, `label`/`description` do primeiro
  /// filho e categoria = `label` do grupo — as demais folhas não aparecem
  /// na busca.
  ///
  /// Um grupo navegável sem `destinationId` não contribui entrada (um id
  /// vazio envenenaria a busca) e aciona um `assert` em debug orientando o
  /// consumidor a declarar o destino (tech spec §9). Um grupo navegável
  /// sem filhos também não contribui entrada.
  static List<TrSidebarCatalogEntry> derive(List<TrSidebarGroup> groups) {
    final entries = <TrSidebarCatalogEntry>[];
    for (final group in groups) {
      switch (group.mode) {
        case TrSidebarGroupMode.expandable:
          for (final child in group.children) {
            entries.add(
              TrSidebarCatalogEntry(
                id: child.id,
                label: child.label,
                description: child.description,
                category: group.label.isNotEmpty ? group.label : child.label,
              ),
            );
            for (final subGroup in child.subGroups) {
              for (final subItem in subGroup.children) {
                final subCategory = subGroup.label.isNotEmpty
                    ? '${child.label} / ${subGroup.label}'
                    : child.label;
                entries.add(
                  TrSidebarCatalogEntry(
                    id: subItem.id,
                    label: subItem.label,
                    description: subItem.description,
                    category: subCategory,
                  ),
                );
              }
            }
          }
        case TrSidebarGroupMode.navigable:
          assert(
            group.destinationId != null && group.destinationId!.isNotEmpty,
            'TrSidebarGroup navigable "${group.id}" sem destinationId: '
            'declare destinationId para o grupo aparecer na busca da '
            'sidebar (ver TrSidebarCatalog.derive).',
          );
          final destinationId = group.destinationId;
          if (destinationId == null ||
              destinationId.isEmpty ||
              group.children.isEmpty) {
            continue;
          }
          final firstChild = group.children.first;
          entries.add(
            TrSidebarCatalogEntry(
              id: destinationId,
              label: firstChild.label,
              description: firstChild.description,
              category: group.label,
            ),
          );
      }
    }
    return entries;
  }

  /// Filtra [entries] pelo termo [query], preservando a ordem de [entries].
  ///
  /// O termo é normalizado com `trim().toLowerCase()` e casa por
  /// `contains` em `label` **ou** `description`. **Não** há normalização
  /// de acentos nesta versão: `"atendimênto"` não casa com `"Atendimento"`
  /// (contrato fixado por CT-004). Consulta vazia (ou só com espaços)
  /// retorna todas as entradas.
  static List<TrSidebarCatalogEntry> filter(
    List<TrSidebarCatalogEntry> entries,
    String query,
  ) {
    final normalizedQuery = query.trim().toLowerCase();
    if (normalizedQuery.isEmpty) {
      return List<TrSidebarCatalogEntry>.of(entries);
    }
    return entries.where((entry) {
      return entry.label.toLowerCase().contains(normalizedQuery) ||
          (entry.description ?? '').toLowerCase().contains(normalizedQuery);
    }).toList();
  }
}

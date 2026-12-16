import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';

/// Builder único da feature: grupo expansível com descrições + grupo
/// navegável com `destinationId` (2 folhas — só a 1ª entra no catálogo).
List<TrSidebarGroup> buildGroups() => [
  TrSidebarGroup(
    id: 'atendimento',
    label: 'Atendimento',
    children: [
      TrSidebarItem(
        id: 'fila',
        label: 'Fila',
        description: 'Fila operacional de atendimento',
      ),
      TrSidebarItem(
        id: 'conversas',
        label: 'Conversas',
        description: 'Histórico de conversas com clientes',
      ),
    ],
  ),
  TrSidebarGroup(
    id: 'relatorios',
    label: 'Relatórios',
    mode: TrSidebarGroupMode.navigable,
    destinationId: 'relatorios-home',
    children: [
      TrSidebarItem(
        id: 'visao-geral',
        label: 'Visão geral',
        description: 'Painel de indicadores',
      ),
      TrSidebarItem(
        id: 'relatorios-detalhe',
        label: 'Detalhe',
        description: 'Detalhamento exportável',
      ),
    ],
  ),
];

List<String> idsOf(List<TrSidebarCatalogEntry> entries) =>
    entries.map((entry) => entry.id).toList();

void main() {
  group('CT-004 — derivacao_e_filtro_sem_acento', () {
    test('derive preserva a ordem e navegável contribui 1 entrada', () {
      final entries = TrSidebarCatalog.derive(buildGroups());

      // Ordem declarada; navegável = 1 entrada com destinationId —
      // 'visao-geral' (id da 1ª folha) e 'relatorios-detalhe' ficam fora.
      expect(idsOf(entries), equals(['fila', 'conversas', 'relatorios-home']));

      final fila = entries[0];
      expect(fila.label, equals('Fila'));
      expect(fila.description, equals('Fila operacional de atendimento'));
      expect(fila.category, equals('Atendimento'));

      final navegavel = entries[2];
      expect(navegavel.id, equals('relatorios-home'));
      expect(navegavel.label, equals('Visão geral'));
      expect(navegavel.description, equals('Painel de indicadores'));
      expect(navegavel.category, equals('Relatórios'));
    });

    test('filter casa label OU descrição sem normalizar acento', () {
      final entries = TrSidebarCatalog.derive(buildGroups());

      // Consulta vazia retorna todas, na ordem.
      expect(
        idsOf(TrSidebarCatalog.filter(entries, '')),
        equals(['fila', 'conversas', 'relatorios-home']),
      );

      // Match por label, case-insensitive (com trim).
      expect(idsOf(TrSidebarCatalog.filter(entries, 'FIL')), equals(['fila']));
      expect(
        idsOf(TrSidebarCatalog.filter(entries, '  FIL  ')),
        equals(['fila']),
      );

      // Match só pela description.
      expect(
        idsOf(TrSidebarCatalog.filter(entries, 'operacional')),
        equals(['fila']),
      );

      // Acento NÃO é normalizado: 'atendimênto' não casa 'Atendimento'
      // nem 'atendimento' (description da fila).
      expect(TrSidebarCatalog.filter(entries, 'atendimênto'), isEmpty);
    });
  });

  group('CT-005 — catalogo_vazio_sem_match_retorna_vazio', () {
    test('árvore vazia e termo sem match retornam [] sem exceção', () {
      const semMatch = 'zzz-sem-match-123';

      expect(
        () => TrSidebarCatalog.derive(const <TrSidebarGroup>[]),
        returnsNormally,
      );
      final derivacao = TrSidebarCatalog.derive(const <TrSidebarGroup>[]);
      expect(derivacao, isEmpty);

      expect(
        () => TrSidebarCatalog.filter(derivacao, semMatch),
        returnsNormally,
      );
      expect(TrSidebarCatalog.filter(derivacao, semMatch), isEmpty);

      // Termo sem match sobre catálogo populado também retorna [] —
      // nunca null, nunca exceção.
      final entries = TrSidebarCatalog.derive(buildGroups());
      expect(TrSidebarCatalog.filter(entries, semMatch), isEmpty);
    });
  });
}

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Canonical map of the 12 deprecated legacy components:
/// 6 collision-renamed (`_legacy/tr_legacy_*.dart`) + 6 non-collision in-place.
const List<({String relativePath, String className, String replacement})>
_canonicalLegacySymbols = [
  // 6 collision-renamed in _legacy/
  (
    relativePath: 'lib/src/components/_legacy/tr_legacy_button.dart',
    className: 'TrLegacyButton',
    replacement: 'TrButton',
  ),
  (
    relativePath: 'lib/src/components/_legacy/tr_legacy_card.dart',
    className: 'TrLegacyCard',
    replacement: 'TrCard',
  ),
  (
    relativePath: 'lib/src/components/_legacy/tr_legacy_scaffold.dart',
    className: 'TrLegacyScaffold',
    replacement: 'TrScaffold',
  ),
  (
    relativePath: 'lib/src/components/_legacy/tr_legacy_text_field.dart',
    className: 'TrLegacyTextField',
    replacement: 'TrTextField',
  ),
  (
    relativePath:
        'lib/src/components/_legacy/tr_legacy_bottom_navigation_bar.dart',
    className: 'TrLegacyBottomNavigationBar',
    replacement: 'TrBottomNavigationBar',
  ),
  (
    relativePath: 'lib/src/components/_legacy/tr_legacy_pagination.dart',
    className: 'TrLegacyPagination',
    replacement: 'TrPagination',
  ),
  // 6 non-collision in-place
  (
    relativePath: 'lib/src/components/tr_chosen.dart',
    className: 'TrChosen',
    replacement: 'TrSelect',
  ),
  (
    relativePath: 'lib/src/components/tr_selection_group.dart',
    className: 'TrSelectionGroup',
    replacement: 'TrSelectGroup',
  ),
  (
    relativePath: 'lib/src/components/top_snackbar/tr_top_snackbar.dart',
    className: 'TrTopSnackbar',
    replacement: 'TrToast',
  ),
  (
    relativePath: 'lib/src/components/side_menu/tr_side_menu.dart',
    className: 'TrSideMenu',
    replacement: 'TrSidebar',
  ),
  (
    relativePath: 'lib/src/components/side_menu/tr_expandable_side_menu.dart',
    className: 'TrExpandableSideMenu',
    replacement: 'TrSidebar',
  ),
  (
    relativePath: 'lib/src/components/tr_app_bar.dart',
    className: 'TrAppBar',
    replacement: 'TrHeader',
  ),
];

void main() {
  group(
    'CT-016 — Auditoria em filesystem de @Deprecated e substituto nos 12 legados',
    () {
      test('Todos os 12 símbolos legados possuem @Deprecated citando o substituto', () {
        expect(_canonicalLegacySymbols, hasLength(12));

        final failures = <String>[];
        final rootPath = Directory.current.path;

        for (final entry in _canonicalLegacySymbols) {
          final normalized = entry.relativePath.replaceAll(
            '/',
            Platform.pathSeparator,
          );
          final file = File('$rootPath${Platform.pathSeparator}$normalized');

          if (!file.existsSync()) {
            failures.add(
              'Arquivo ausente para ${entry.className}: ${entry.relativePath}',
            );
            continue;
          }

          final source = file.readAsStringSync();
          final pattern = RegExp(
            r'''@Deprecated\s*\(\s*([\s\S]*?)\s*\)\s*(?:(?:abstract|base|final|sealed|interface|mixin)\s+)*class\s+''' +
                RegExp.escape(entry.className) +
                r'\b',
          );
          final match = pattern.firstMatch(source);

          if (match == null) {
            failures.add(
              '${entry.relativePath}: classe ${entry.className} não é precedida por @Deprecated(...).',
            );
            continue;
          }

          final deprecationText = match.group(1) ?? '';
          if (!deprecationText.contains(entry.replacement)) {
            failures.add(
              '${entry.relativePath}: @Deprecated de ${entry.className} não menciona o substituto ${entry.replacement}.',
            );
          }
        }

        expect(
          failures,
          isEmpty,
          reason: failures.join('\n'),
        );
      });
    },
  );
}

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'compliance_auditor.dart';

const String _validLicenseContent = '''
MIT License

Copyright (c) 2026 Trama UI

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction.
''';

const String _validChangelogContent = '''
# Changelog

## 0.1.0

- Lançamento inicial do pacote `trama_ui`.
''';

const String _cleanPubspec = '''
name: trama_ui
description: "Trama UI — Biblioteca de Design System para Flutter."
version: 0.1.0
repository: https://github.com/jheimes-silveira/trama_ui
environment:
  sdk: ^3.11.4
dependencies:
  flutter:
    sdk: flutter
''';

void main() {
  const auditor = TrComplianceAuditor();

  Directory createTempWorkspace(String suffix) {
    final dir = Directory.systemTemp.createTempSync('trama_audit_$suffix');
    addTearDown(() {
      if (dir.existsSync()) {
        dir.deleteSync(recursive: true);
      }
    });
    return dir;
  }

  void writeRelativeFile(Directory root, String relativePath, String content) {
    final normalized = relativePath.replaceAll('/', Platform.pathSeparator);
    final file = File('${root.path}${Platform.pathSeparator}$normalized');
    file.parent.createSync(recursive: true);
    file.writeAsStringSync(content);
  }

  group(
    'CT-026 — Auditoria de licença, changelog e metadados de publicação',
    () {
      test('Fixture 1: reprova workspace sem LICENSE e sem CHANGELOG.md', () {
        final missingDir = createTempWorkspace('missing_files_');
        writeRelativeFile(missingDir, 'pubspec.yaml', _cleanPubspec);

        final violations = auditor.audit(missingDir);
        expect(violations, hasLength(2));
        expect(
          violations.map((v) => v.code).toList(),
          equals(<String>[
            TrComplianceViolation.missingLicense,
            TrComplianceViolation.missingChangelog,
          ]),
        );
      });

      test(
        'Fixture 2: reprova pubspec.yaml com publish_to: none e sem repository',
        () {
          final tempDir = createTempWorkspace('pubspec_invalid_');
          writeRelativeFile(tempDir, 'LICENSE', _validLicenseContent);
          writeRelativeFile(tempDir, 'CHANGELOG.md', _validChangelogContent);
          writeRelativeFile(
            tempDir,
            'pubspec.yaml',
            "name: sample_pkg\npublish_to: 'none'\n",
          );

          final violations = auditor.audit(tempDir);
          expect(violations, hasLength(2));
          expect(
            violations.map((v) => v.code).toList(),
            equals(<String>[
              TrComplianceViolation.publishDisabled,
              TrComplianceViolation.missingRepository,
            ]),
          );
        },
      );

      test('Controle positivo: aprova workspace temporário íntegro e o workspace real de trama_ui', () {
        final cleanDir = createTempWorkspace('clean_workspace_');
        writeRelativeFile(cleanDir, 'LICENSE', _validLicenseContent);
        writeRelativeFile(cleanDir, 'CHANGELOG.md', _validChangelogContent);
        writeRelativeFile(cleanDir, 'pubspec.yaml', _cleanPubspec);

        expect(auditor.audit(cleanDir), isEmpty);
        expect(auditor.audit(Directory.current), isEmpty);
      });
    },
  );

  group('CT-025 — Auditoria real em filesystem da estrutura do pacote e completude dos 52 componentes', () {
    const expectedByWave = <String, List<(String group, String slug)>>{
      'Onda 1': [
        ('foundation', 'collapsible'),
        ('foundation', 'focused_outline'),
        ('foundation', 'portal'),
        ('foundation', 'tappable'),
        ('layout', 'divider'),
        ('layout', 'resizable'),
        ('layout', 'scaffold'),
        ('feedback', 'alert'),
        ('feedback', 'progress'),
      ],
      'Onda 2': [
        ('overlay', 'context_menu'),
        ('overlay', 'dialog'),
        ('overlay', 'persistent_sheet'),
        ('overlay', 'popover'),
        ('overlay', 'popover_menu'),
        ('overlay', 'sheet'),
        ('overlay', 'toast'),
        ('overlay', 'tooltip'),
        ('tile', 'select_menu_tile'),
        ('tile', 'select_tile_group'),
        ('tile', 'tile'),
        ('tile', 'tile_group'),
        ('data_presentation', 'accordion'),
        ('data_presentation', 'avatar'),
        ('data_presentation', 'badge'),
        ('data_presentation', 'calendar'),
        ('containers', 'card'),
        ('data_presentation', 'item'),
        ('data_presentation', 'item_group'),
        ('data_presentation', 'line_calendar'),
      ],
      'Onda 3': [
        ('form', 'autocomplete'),
        ('form', 'button'),
        ('form', 'checkbox'),
        ('form', 'date_field'),
        ('form', 'label'),
        ('form', 'multi_select'),
        ('form', 'otp_field'),
        ('form', 'picker'),
        ('form', 'radio'),
        ('form', 'select'),
        ('form', 'select_group'),
        ('form', 'slider'),
        ('form', 'switch'),
        ('form', 'text_field'),
        ('form', 'text_form_field'),
        ('form', 'time_field'),
        ('form', 'time_picker'),
      ],
      'Onda 4': [
        ('navigation', 'bottom_navigation_bar'),
        ('navigation', 'breadcrumb'),
        ('navigation', 'header'),
        ('navigation', 'pagination'),
        ('navigation', 'sidebar'),
        ('navigation', 'tabs'),
      ],
    };

    test('Workspace real aprova conformidade de publicação e 52 diretórios/páginas (9+20+17+6)', () {
      final root = Directory.current;
      expect(auditor.audit(root), isEmpty);

      expect(expectedByWave['Onda 1'], hasLength(9));
      expect(expectedByWave['Onda 2'], hasLength(20));
      expect(expectedByWave['Onda 3'], hasLength(17));
      expect(expectedByWave['Onda 4'], hasLength(6));

      final missingPaths = <String>[];
      var totalComponents = 0;

      for (final entries in expectedByWave.values) {
        for (final (group, slug) in entries) {
          totalComponents++;
          final componentDir = Directory(
            '${root.path}${Platform.pathSeparator}lib${Platform.pathSeparator}src${Platform.pathSeparator}components${Platform.pathSeparator}$slug',
          );
          if (!componentDir.existsSync()) {
            missingPaths.add('lib/src/components/$slug/');
          }

          final pageFile = File(
            '${root.path}${Platform.pathSeparator}example${Platform.pathSeparator}lib${Platform.pathSeparator}presentation${Platform.pathSeparator}pages${Platform.pathSeparator}$group${Platform.pathSeparator}$slug${Platform.pathSeparator}${slug}_page.dart',
          );
          final legacyPageFile = File(
            '${root.path}${Platform.pathSeparator}example${Platform.pathSeparator}lib${Platform.pathSeparator}presentation${Platform.pathSeparator}pages${Platform.pathSeparator}$group${Platform.pathSeparator}${slug}_page.dart',
          );
          if (!pageFile.existsSync() && !legacyPageFile.existsSync()) {
            missingPaths.add(
              'example/lib/presentation/pages/$group/$slug/${slug}_page.dart',
            );
          }
        }
      }

      expect(totalComponents, equals(52));
      expect(
        missingPaths,
        isEmpty,
        reason: 'Caminhos ausentes:\n${missingPaths.join('\n')}',
      );
    });
  });
}

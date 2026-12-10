import 'dart:io';

/// Violação de conformidade individual detectada por [TrComplianceAuditor].
final class TrComplianceViolation {
  /// Cria uma instância de [TrComplianceViolation].
  const TrComplianceViolation({
    required this.code,
    required this.path,
    required this.message,
  });

  /// Código de violação quando o arquivo `LICENSE` está ausente ou não contém
  /// o texto integral da licença MIT.
  static const String missingLicense = 'MISSING_LICENSE';

  /// Código de violação quando o arquivo `CHANGELOG.md` está ausente ou vazio.
  static const String missingChangelog = 'MISSING_CHANGELOG';

  /// Código de violação quando o `pubspec.yaml` bloqueia publicação com
  /// `publish_to: 'none'`.
  static const String publishDisabled = 'PUBLISH_DISABLED';

  /// Código de violação quando o `pubspec.yaml` não declara `repository` ou
  /// `homepage`.
  static const String missingRepository = 'MISSING_REPOSITORY';

  /// Identificador legível por máquina da violação.
  final String code;

  /// Caminho relativo ao workspace normalizado em formato POSIX.
  final String path;

  /// Descrição legível por humanos da violação encontrada.
  final String message;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrComplianceViolation &&
            other.code == code &&
            other.path == path &&
            other.message == message);
  }

  @override
  int get hashCode => Object.hash(code, path, message);

  @override
  String toString() => '[$code] $path: $message';
}

/// Audita um diretório de workspace para conformidade de publicação do
/// pacote `trama_ui` no GitHub e pub.dev.
///
/// Valida:
/// 1. Presença do arquivo `LICENSE` na raiz contendo o texto da MIT License
///    ([TrComplianceViolation.missingLicense]).
/// 2. Presença do arquivo `CHANGELOG.md` na raiz
///    ([TrComplianceViolation.missingChangelog]).
/// 3. Ausência de `publish_to: 'none'` e presença de `repository`/`homepage`
///    no `pubspec.yaml` raiz ([TrComplianceViolation.publishDisabled],
///    [TrComplianceViolation.missingRepository]).
final class TrComplianceAuditor {
  /// Cria uma instância de [TrComplianceAuditor].
  const TrComplianceAuditor();

  static final RegExp _publishNonePattern = RegExp(
    r'''^\s*publish_to\s*:\s*['"]?none['"]?\s*$''',
  );
  static final RegExp _repoOrHomepagePattern = RegExp(
    r'^\s*(?:repository|homepage)\s*:\s*https?://',
  );

  /// Executa todas as verificações de conformidade em [rootDir] e retorna uma
  /// lista imutável de [TrComplianceViolation]s (vazia quando conforme).
  List<TrComplianceViolation> audit(Directory rootDir) {
    final violations = <TrComplianceViolation>[];

    _auditLicense(rootDir, violations);
    _auditChangelog(rootDir, violations);
    _auditPubspec(rootDir, 'pubspec.yaml', violations);

    return List<TrComplianceViolation>.unmodifiable(violations);
  }

  void _auditLicense(
    Directory rootDir,
    List<TrComplianceViolation> violations,
  ) {
    final licenseFile = File(_join(rootDir.path, 'LICENSE'));
    if (!licenseFile.existsSync()) {
      violations.add(
        const TrComplianceViolation(
          code: TrComplianceViolation.missingLicense,
          path: 'LICENSE',
          message: 'Arquivo LICENSE ausente na raiz do workspace.',
        ),
      );
      return;
    }

    final content = licenseFile.readAsStringSync();
    final hasMitLicense =
        content.contains('MIT License') &&
        content.contains('Permission is hereby granted, free of charge');

    if (!hasMitLicense) {
      violations.add(
        const TrComplianceViolation(
          code: TrComplianceViolation.missingLicense,
          path: 'LICENSE',
          message:
              'Arquivo LICENSE não contém o texto integral da MIT License.',
        ),
      );
    }
  }

  void _auditChangelog(
    Directory rootDir,
    List<TrComplianceViolation> violations,
  ) {
    final changelogFile = File(_join(rootDir.path, 'CHANGELOG.md'));
    if (!changelogFile.existsSync() ||
        changelogFile.readAsStringSync().trim().isEmpty) {
      violations.add(
        const TrComplianceViolation(
          code: TrComplianceViolation.missingChangelog,
          path: 'CHANGELOG.md',
          message:
              'Arquivo CHANGELOG.md ausente ou vazio na raiz do workspace.',
        ),
      );
    }
  }

  void _auditPubspec(
    Directory rootDir,
    String relativePath,
    List<TrComplianceViolation> violations,
  ) {
    final pubspecFile = File(_join(rootDir.path, relativePath));
    if (!pubspecFile.existsSync()) {
      return;
    }

    final lines = pubspecFile.readAsLinesSync();
    var hasRepository = false;

    for (var i = 0; i < lines.length; i++) {
      final line = lines[i];
      final trimmed = line.trimLeft();
      if (trimmed.startsWith('#')) continue;

      if (_publishNonePattern.hasMatch(line)) {
        violations.add(
          TrComplianceViolation(
            code: TrComplianceViolation.publishDisabled,
            path: relativePath,
            message:
                "Diretiva 'publish_to: none' encontrada em $relativePath (linha ${i + 1}).",
          ),
        );
      }

      if (_repoOrHomepagePattern.hasMatch(line)) {
        hasRepository = true;
      }
    }

    if (!hasRepository) {
      violations.add(
        TrComplianceViolation(
          code: TrComplianceViolation.missingRepository,
          path: relativePath,
          message: "Campo 'repository' ou 'homepage' ausente em $relativePath.",
        ),
      );
    }
  }

  static String _join(String base, String relative) {
    final separator = Platform.pathSeparator;
    final normalizedBase = base.endsWith(separator)
        ? base.substring(0, base.length - 1)
        : base;
    final normalizedRelative = relative.replaceAll('/', separator);
    return '$normalizedBase$separator$normalizedRelative';
  }
}

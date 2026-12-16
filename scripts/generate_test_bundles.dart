import 'dart:io';

/// Gera bundles de testes em `test/test_bundle/bundle_<n>_test.dart`
/// distribuindo os arquivos `*_test.dart` de `test/` em N shards equilibrados
/// por tamanho para reduzir o overhead de compilação e inicialização de
/// processos `flutter_tester`.
///
/// Uso:
///   dart scripts/generate_test_bundles.dart [numero_de_bundles]
void main(List<String> args) {
  final testDir = Directory('test');
  if (!testDir.existsSync()) {
    stderr.writeln('Diretório test/ não encontrado.');
    exit(1);
  }

  final requestedShards = args.isNotEmpty
      ? int.tryParse(args.first)
      : Platform.numberOfProcessors;

  if (requestedShards == null || requestedShards < 1) {
    stderr.writeln('Número de bundles inválido: ${args.first}');
    exit(1);
  }

  final bundleDir = Directory('test/test_bundle');
  if (bundleDir.existsSync()) {
    bundleDir.deleteSync(recursive: true);
  }
  bundleDir.createSync(recursive: true);

  final testFiles = testDir
      .listSync(recursive: true)
      .whereType<File>()
      .where((file) {
        final normalized = file.path.replaceAll('\\', '/');
        return normalized.endsWith('_test.dart') &&
            !normalized.startsWith('test/test_bundle/');
      })
      .toList();

  if (testFiles.isEmpty) {
    stderr.writeln('Nenhum arquivo *_test.dart encontrado em test/.');
    exit(1);
  }

  // Ordena do maior para o menor para equilibrar os shards (LPT greedy).
  testFiles.sort((a, b) => b.lengthSync().compareTo(a.lengthSync()));

  final shardCount = requestedShards.clamp(1, testFiles.length);
  final shards = List.generate(shardCount, (_) => <File>[]);
  final shardSizes = List.filled(shardCount, 0);

  for (final file in testFiles) {
    var lightestIndex = 0;
    for (var i = 1; i < shardCount; i++) {
      if (shardSizes[i] < shardSizes[lightestIndex]) {
        lightestIndex = i;
      }
    }
    shards[lightestIndex].add(file);
    shardSizes[lightestIndex] += file.lengthSync();
  }

  for (var i = 0; i < shards.length; i++) {
    final shardFiles = shards[i];
    final buffer = StringBuffer()
      ..writeln('// GENERATED CODE - DO NOT MODIFY BY HAND')
      ..writeln('// ignore_for_file: directives_ordering')
      ..writeln()
      ..writeln("import 'package:flutter_test/flutter_test.dart';");

    for (var j = 0; j < shardFiles.length; j++) {
      final relativeFromTest = shardFiles[j]
          .path
          .replaceAll('\\', '/')
          .replaceFirst(RegExp(r'^test/'), '');
      buffer.writeln("import '../$relativeFromTest' as test_$j;");
    }

    buffer
      ..writeln()
      ..writeln('void main() {');

    for (var j = 0; j < shardFiles.length; j++) {
      final relativePath = shardFiles[j].path.replaceAll('\\', '/');
      buffer.writeln("  group('$relativePath', test_$j.main);");
    }

    buffer.writeln('}');

    final bundleFile = File('test/test_bundle/bundle_${i + 1}_test.dart');
    bundleFile.writeAsStringSync(buffer.toString());
  }

  stdout.writeln(
    'Gerados $shardCount bundles para ${testFiles.length} arquivos de teste em test/test_bundle/.',
  );
}

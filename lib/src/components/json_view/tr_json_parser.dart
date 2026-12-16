import 'dart:convert';

import 'tr_json_diagnostic.dart';

/// Resultado de [trParseJson]: valor decodificado (quando válido) e todos
/// os diagnósticos encontrados (vazio quando o documento é válido).
final class TrJsonParseResult {
  const TrJsonParseResult({this.value, required this.diagnostics});

  /// Valor decodificado; `null` quando inválido/vazio (ou JSON `null`).
  final Object? value;

  /// Problemas encontrados, ordenados por [TrJsonDiagnostic.offset].
  final List<TrJsonDiagnostic> diagnostics;

  bool get isValid => diagnostics.isEmpty;

  bool get isEmpty => diagnostics.any(
    (d) =>
        d.kind == TrJsonDiagnosticKind.syntax &&
        d.message.startsWith('Documento vazio'),
  );
}

/// Converte um deslocamento (base-0) em linha/coluna (base-1).
({int line, int column}) trJsonLineColumnAt(String text, int offset) {
  final clamped = offset.clamp(0, text.length);
  var line = 1;
  var lineStart = 0;
  for (var i = 0; i < clamped; i++) {
    if (text.codeUnitAt(i) == 0x0A) {
      line++;
      lineStart = i + 1;
    }
  }
  return (line: line, column: clamped - lineStart + 1);
}

TrJsonDiagnostic _diagnostic(
  String text,
  int offset,
  TrJsonDiagnosticKind kind,
  String message,
) {
  final position = trJsonLineColumnAt(text, offset);
  return TrJsonDiagnostic(
    message: message,
    line: position.line,
    column: position.column,
    offset: offset,
    kind: kind,
  );
}

/// Escaneia apenas os delimitadores `{`/`}` e `[`/`]`, ignorando strings.
///
/// Retorna **todos** os problemas de balanceamento (não apenas o primeiro),
/// ordenados por deslocamento. É propositalmente independente do
/// `FormatException.offset` do decodificador padrão.
List<TrJsonDiagnostic> trJsonBracketDiagnostics(String text) {
  final diagnostics = <TrJsonDiagnostic>[];
  final stack = <({String opener, int offset})>[];
  var inString = false;
  var escaped = false;

  for (var i = 0; i < text.length; i++) {
    final ch = text[i];
    if (inString) {
      if (escaped) {
        escaped = false;
      } else if (ch == r'\') {
        escaped = true;
      } else if (ch == '"') {
        inString = false;
      }
      continue;
    }
    switch (ch) {
      case '"':
        inString = true;
      case '{':
      case '[':
        stack.add((opener: ch, offset: i));
      case '}':
      case ']':
        if (stack.isEmpty) {
          diagnostics.add(
            _diagnostic(
              text,
              i,
              TrJsonDiagnosticKind.unexpectedBracket,
              'Delimitador de fechamento "$ch" sem abertura',
            ),
          );
        } else {
          final top = stack.removeLast();
          final expected = top.opener == '{' ? '}' : ']';
          if (ch != expected) {
            diagnostics.add(
              _diagnostic(
                text,
                i,
                TrJsonDiagnosticKind.mismatchedBracket,
                'Esperado "$expected" para "${top.opener}" aberto '
                'na posição ${top.offset + 1}, encontrado "$ch"',
              ),
            );
          }
        }
    }
  }

  for (final open in stack) {
    diagnostics.add(
      _diagnostic(
        text,
        open.offset,
        TrJsonDiagnosticKind.unclosedBracket,
        'Delimitador "${open.opener}" nunca foi fechado',
      ),
    );
  }

  diagnostics.sort((a, b) => a.offset.compareTo(b.offset));
  return diagnostics;
}

/// Analisa [text] como JSON.
///
/// Se houver problemas de delimitadores, retorna todos eles (sem valor).
/// Caso contrário, decodifica com `jsonDecode` e, em caso de erro de
/// sintaxe, reporta o primeiro erro com linha/coluna derivadas.
TrJsonParseResult trParseJson(String text) {
  if (text.trim().isEmpty) {
    return TrJsonParseResult(
      diagnostics: <TrJsonDiagnostic>[
        _diagnostic(text, 0, TrJsonDiagnosticKind.syntax, 'Documento vazio'),
      ],
    );
  }

  final bracketDiagnostics = trJsonBracketDiagnostics(text);
  if (bracketDiagnostics.isNotEmpty) {
    return TrJsonParseResult(diagnostics: bracketDiagnostics);
  }

  try {
    final value = jsonDecode(text);
    return TrJsonParseResult(
      value: value,
      diagnostics: const <TrJsonDiagnostic>[],
    );
  } on FormatException catch (error) {
    final offset = error.offset ?? _approxSyntaxOffset(text, error);
    final message = _cleanSyntaxMessage(error.message);
    return TrJsonParseResult(
      diagnostics: <TrJsonDiagnostic>[
        _diagnostic(text, offset, TrJsonDiagnosticKind.syntax, message),
      ],
    );
  } catch (error) {
    return TrJsonParseResult(
      diagnostics: <TrJsonDiagnostic>[
        _diagnostic(text, 0, TrJsonDiagnosticKind.syntax, '$error'),
      ],
    );
  }
}

String _cleanSyntaxMessage(String raw) {
  var message = raw.trim();
  // Remove o sufixo "at character N" que o parser padrão anexa.
  final marker = message.indexOf(' at character');
  if (marker >= 0) message = message.substring(0, marker).trim();
  if (message.isEmpty) return 'Erro de sintaxe JSON';
  return message;
}

/// Fallback quando o parser padrão não informa deslocamento (ex.: web):
/// tenta localizar o primeiro ponto estruturalmente impossível.
int _approxSyntaxOffset(String text, FormatException error) {
  // Heurística simples: primeira ocorrência de ",}", ",]" ou ":}" etc.
  const patterns = <String>[',}', ',]', ':}', ':]', '{,', '[,'];
  var best = text.length;
  for (final pattern in patterns) {
    final index = text.indexOf(pattern);
    if (index >= 0 && index + 1 < best) best = index + 1;
  }
  if (best < text.length) return best;
  return error.offset ?? 0;
}

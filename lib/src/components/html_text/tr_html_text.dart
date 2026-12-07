import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';

bool _looksLikeHtml(String s) {
  final t = s.trim();
  if (t.isEmpty) {
    return false;
  }
  return RegExp('<[a-zA-Z][^>]*>', multiLine: true).hasMatch(t);
}

/// Decodifica entidades HTML comuns (ex.: campos Nuvemshop com `&lt;p&gt;`).
String trHtmlDecodeEntities(String s) {
  var out = s;
  for (var i = 0; i < 8; i++) {
    final prev = out;
    out = out
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&quot;', '"')
        .replaceAll('&#39;', "'")
        .replaceAll('&apos;', "'")
        .replaceAll('&nbsp;', '\u00A0')
        .replaceAll('&amp;', '&');
    if (out == prev) {
      break;
    }
  }
  return out;
}

/// Indica se [s] parece conter marcação HTML
/// (útil para evitar transformações em texto puro).
bool trHtmlLooksLikeHtml(String s) {
  final t = s.trim();
  if (t.isEmpty) {
    return false;
  }
  if (_looksLikeHtml(t)) {
    return true;
  }
  return _looksLikeHtml(trHtmlDecodeEntities(t));
}

/// Retorna o markup a renderizar: preserva HTML com tags reais; se não houver
/// tags, decodifica entidades (`&lt;p&gt;`) para obter markup válido.
String trHtmlResolveMarkupSource(String raw) {
  final trimmed = raw.trim();
  if (trimmed.isEmpty) {
    return trimmed;
  }
  if (_looksLikeHtml(trimmed)) {
    return trimmed;
  }
  return trHtmlDecodeEntities(trimmed);
}

/// Remove todas as tags HTML de uma string, retornando apenas o texto puro.
/// Útil para pré-processar descrições para exibição em grades.
String trHtmlStripTags(String raw) {
  final src = trHtmlResolveMarkupSource(raw);
  return src
      .replaceAll(RegExp('<[^>]*>'), ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
}

String _escapeHtmlText(String s) {
  return s
      .replaceAll('&', '&amp;')
      .replaceAll('<', '&lt;')
      .replaceAll('>', '&gt;')
      .replaceAll('"', '&quot;');
}

String _wrapAsHtmlFragment(String raw) {
  final trimmed = raw.trim();
  if (trimmed.isEmpty) {
    return '<span>&#8203;</span>';
  }
  final src = trHtmlResolveMarkupSource(raw);
  if (_looksLikeHtml(src)) {
    return src;
  }
  return '<span>${_escapeHtmlText(src)}</span>';
}

const Set<String> _kStyledTags = {
  'body',
  'div',
  'span',
  'p',
  'strong',
  'b',
  'em',
  'i',
  'u',
  's',
  'del',
  'strike',
  'mark',
  'small',
  'sub',
  'sup',
  'code',
  'pre',
  'h1',
  'h2',
  'h3',
  'h4',
  'h5',
  'h6',
  'li',
  'ul',
  'ol',
};

/// Exibe texto que pode conter HTML (ex.: campos Nuvemshop).
///
/// Usa a biblioteca flutter_html. Texto sem tags é escapado e renderizado
/// como conteúdo seguro.
class TrHtmlText extends StatelessWidget {
  const TrHtmlText({
    required this.data,
    required this.style,
    super.key,
    this.maxLines,
    this.textAlign,
    this.shrinkWrap = true,
  });

  final String data;
  final TextStyle style;
  final int? maxLines;
  final TextAlign? textAlign;
  final bool shrinkWrap;

  @override
  Widget build(BuildContext context) {
    final trimmed = data.trim();
    if (trimmed.isEmpty) {
      return const SizedBox.shrink();
    }

    // Caminho rápido para conteúdo que não é HTML
    if (!trHtmlLooksLikeHtml(trimmed)) {
      return Text(
        trimmed,
        style: style,
        maxLines: maxLines,
        textAlign: textAlign,
        overflow: maxLines != null ? TextOverflow.ellipsis : null,
      );
    }

    final ds = TrTheme.of(context);
    final fragment = '<div class="ds-ht">${_wrapAsHtmlFragment(data)}</div>';

    final base = Style.fromTextStyle(style).merge(
      Style(
        margin: Margins.zero,
        padding: HtmlPaddings.zero,
        maxLines: maxLines,
        textOverflow: maxLines != null ? TextOverflow.ellipsis : null,
        textAlign: textAlign,
      ),
    );

    final styleMap = <String, Style>{
      'html': Style(margin: Margins.zero, padding: HtmlPaddings.zero),
    };
    for (final tag in _kStyledTags) {
      styleMap[tag] = base;
    }
    styleMap['a'] = base.merge(
      Style(color: ds.colors.primary, textDecoration: TextDecoration.underline),
    );
    styleMap['br'] = Style(display: Display.block);

    return Html(data: fragment, shrinkWrap: shrinkWrap, style: styleMap);
  }
}

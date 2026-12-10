import 'dart:convert';

import 'package:html/dom.dart' as dom;
import 'package:html/parser.dart' as html_parser;
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:trama_ui/src/tokens/tr_colors.dart';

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

/// Exibe texto que pode conter HTML (ex.: campos Nuvemshop).
///
/// Utiliza um renderizador interno sobre `package:html` (parser), com
/// suporte a um subconjunto seguro de marcação: parágrafos, títulos,
/// ênfase (`strong`, `em`, `u`, `s`), listas, citações, código, links
/// (estilizados, sem abertura automática) e imagens. Tags como `script` e
/// `style` são ignoradas. Texto sem tags é escapado e renderizado como
/// conteúdo seguro.
///
/// Não é um motor de layout HTML completo: tabelas e grids complexos devem
/// ser compostos com widgets dedicados do Trama UI.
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
    final source = trHtmlResolveMarkupSource(data);
    final renderer = _TrHtmlRenderer(
      baseStyle: style,
      colors: ds.colors,
      maxLines: maxLines,
      textAlign: textAlign,
    );
    final blocks = renderer.render(html_parser.parseFragment(source));
    if (blocks.isEmpty) {
      return const SizedBox.shrink();
    }

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: blocks,
    );
    if (shrinkWrap) {
      return content;
    }
    return SingleChildScrollView(child: content);
  }
}

/// Renderiza a árvore DOM de um fragmento HTML como widgets do Trama UI.
class _TrHtmlRenderer {
  const _TrHtmlRenderer({
    required this.baseStyle,
    required this.colors,
    required this.maxLines,
    required this.textAlign,
  });

  final TextStyle baseStyle;
  final TrColors colors;
  final int? maxLines;
  final TextAlign? textAlign;

  static const Set<String> _skipTags = <String>{
    'audio',
    'button',
    'canvas',
    'embed',
    'form',
    'head',
    'iframe',
    'input',
    'link',
    'math',
    'meta',
    'noscript',
    'object',
    'script',
    'select',
    'source',
    'style',
    'svg',
    'template',
    'textarea',
    'title',
    'track',
    'video',
  };

  static const Set<String> _blockTags = <String>{
    'address',
    'article',
    'aside',
    'blockquote',
    'caption',
    'dd',
    'details',
    'div',
    'dl',
    'dt',
    'fieldset',
    'figcaption',
    'figure',
    'footer',
    'h1',
    'h2',
    'h3',
    'h4',
    'h5',
    'h6',
    'header',
    'li',
    'main',
    'nav',
    'p',
    'pre',
    'section',
    'summary',
    'table',
    'tbody',
    'td',
    'tfoot',
    'th',
    'thead',
    'tr',
  };

  static const Map<String, double> _headingScale = <String, double>{
    'h1': 1.7,
    'h2': 1.45,
    'h3': 1.28,
    'h4': 1.15,
    'h5': 1.05,
    'h6': 1.0,
  };

  List<Widget> render(dom.DocumentFragment fragment) =>
      _renderBlocks(fragment.nodes, baseStyle);

  List<Widget> _renderBlocks(
    Iterable<dom.Node> nodes,
    TextStyle style, {
    bool spaced = true,
  }) {
    final widgets = <Widget>[];
    var inline = <InlineSpan>[];

    void flush() {
      if (inline.isEmpty) {
        return;
      }
      final trimmed = _trimSpans(inline);
      inline = <InlineSpan>[];
      if (trimmed.isEmpty) {
        return;
      }
      widgets.add(_paragraph(trimmed, style));
    }

    for (final node in nodes) {
      if (node is dom.Text) {
        inline.add(
          TextSpan(text: _collapseWhitespace(node.data), style: style),
        );
        continue;
      }
      if (node is! dom.Element) {
        continue;
      }
      final tag = _tagOf(node);
      if (_skipTags.contains(tag)) {
        continue;
      }
      if (tag == 'br') {
        inline.add(TextSpan(text: '\n', style: style));
        continue;
      }
      if (tag == 'img') {
        flush();
        final image = _imageWidget(node);
        if (image != null) {
          widgets.add(image);
        }
        continue;
      }
      if (tag == 'hr') {
        flush();
        widgets.add(
          Divider(color: colors.outlineVariant, height: 1, thickness: 1),
        );
        continue;
      }
      if (tag == 'ul' || tag == 'ol') {
        flush();
        widgets.add(_renderList(node, style));
        continue;
      }
      if (_blockTags.contains(tag)) {
        flush();
        widgets.addAll(_renderBlockElement(node, style));
        continue;
      }
      inline.addAll(_inlineSpans(node, style));
    }
    flush();

    return spaced ? _withSpacing(widgets, style) : widgets;
  }

  List<Widget> _renderBlockElement(dom.Element element, TextStyle style) {
    final tag = _tagOf(element);
    final effective = _blockStyle(tag, style);

    if (tag == 'pre') {
      final widget = _preWidget(element, effective);
      return widget == null ? const <Widget>[] : <Widget>[widget];
    }
    if (tag == 'blockquote') {
      final children = _renderBlocks(element.nodes, effective);
      if (children.isEmpty) {
        return const <Widget>[];
      }
      return <Widget>[
        Container(
          padding: const EdgeInsets.only(left: 12),
          decoration: BoxDecoration(
            border: Border(
              left: BorderSide(
                color: colors.primary.withValues(alpha: 0.45),
                width: 3,
              ),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: children,
          ),
        ),
      ];
    }
    return _renderBlocks(element.nodes, effective, spaced: false);
  }

  Widget _renderList(dom.Element element, TextStyle style) {
    final ordered = _tagOf(element) == 'ol';
    final items = element.children
        .where((child) => _tagOf(child) == 'li')
        .toList(growable: false);
    if (items.isEmpty) {
      return const SizedBox.shrink();
    }
    final start = int.tryParse(element.attributes['start'] ?? '') ?? 1;
    final gap = (style.fontSize ?? 14) * 0.35;
    final rows = <Widget>[];

    for (var i = 0; i < items.length; i++) {
      if (i > 0) {
        rows.add(SizedBox(height: gap));
      }
      final marker = ordered ? '${start + i}.' : '•';
      final content = _renderBlocks(items[i].nodes, style);
      rows.add(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 24),
              child: Text(marker, style: style),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: content.isEmpty
                  ? const SizedBox.shrink()
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisSize: MainAxisSize.min,
                      children: content,
                    ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: rows,
    );
  }

  Widget? _preWidget(dom.Element element, TextStyle style) {
    var text = element.textContent(convertBRsToNewlines: true) ?? '';
    if (text.startsWith('\n')) {
      text = text.substring(1);
    }
    if (text.endsWith('\n')) {
      text = text.substring(0, text.length - 1);
    }
    if (text.isEmpty) {
      return null;
    }
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Text(text, style: style, textAlign: textAlign),
    );
  }

  Widget? _imageWidget(dom.Element element) {
    final src = element.attributes['src']?.trim() ?? '';
    if (src.isEmpty) {
      return null;
    }
    final alt = element.attributes['alt']?.trim() ?? '';

    Widget? image;
    if (src.startsWith('data:image/') && src.contains(';base64,')) {
      try {
        final bytes = base64Decode(src.split(',').last);
        image = Image.memory(bytes, fit: BoxFit.contain, gaplessPlayback: true);
      } catch (_) {
        return null;
      }
    } else {
      final uri = Uri.tryParse(src);
      if (uri == null || (uri.scheme != 'http' && uri.scheme != 'https')) {
        return null;
      }
      image = Image.network(
        src,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) => const SizedBox.shrink(),
        loadingBuilder: (context, child, loadingProgress) =>
            loadingProgress == null ? child : const SizedBox.shrink(),
      );
    }

    return Semantics(
      image: true,
      label: alt.isEmpty ? null : alt,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: image,
      ),
    );
  }

  Widget _paragraph(List<InlineSpan> spans, TextStyle style) {
    return Text.rich(
      TextSpan(style: style, children: spans),
      textAlign: textAlign ?? TextAlign.start,
      maxLines: maxLines,
      overflow: maxLines != null ? TextOverflow.ellipsis : null,
    );
  }

  List<InlineSpan> _inlineSpans(dom.Element element, TextStyle style) {
    final tag = _tagOf(element);
    if (_skipTags.contains(tag)) {
      return const <InlineSpan>[];
    }
    if (tag == 'br') {
      return <InlineSpan>[TextSpan(text: '\n', style: style)];
    }
    if (tag == 'img') {
      final alt = element.attributes['alt']?.trim() ?? '';
      if (alt.isEmpty) {
        return const <InlineSpan>[];
      }
      return <InlineSpan>[TextSpan(text: alt, style: style)];
    }

    final effective = _inlineStyle(tag, style);
    final spans = <InlineSpan>[];
    for (final child in element.nodes) {
      if (child is dom.Text) {
        spans.add(
          TextSpan(text: _collapseWhitespace(child.data), style: effective),
        );
      } else if (child is dom.Element) {
        spans.addAll(_inlineSpans(child, effective));
      }
    }
    return spans;
  }

  TextStyle _blockStyle(String tag, TextStyle style) {
    final scale = _headingScale[tag];
    if (scale != null) {
      final fontSize = (style.fontSize ?? 14) * scale;
      return style.copyWith(fontSize: fontSize, fontWeight: FontWeight.w700);
    }
    return switch (tag) {
      'blockquote' => style.copyWith(fontStyle: FontStyle.italic),
      'pre' => style.copyWith(fontFamily: 'monospace'),
      'th' => style.copyWith(fontWeight: FontWeight.w700),
      _ => style,
    };
  }

  TextDecoration _combineDecoration(TextStyle style, TextDecoration add) {
    final existing = style.decoration;
    if (existing == null || existing == TextDecoration.none) {
      return add;
    }
    return TextDecoration.combine(<TextDecoration>[existing, add]);
  }

  TextStyle _inlineStyle(String tag, TextStyle style) {
    return switch (tag) {
      'strong' || 'b' => style.copyWith(fontWeight: FontWeight.w700),
      'em' || 'i' => style.copyWith(fontStyle: FontStyle.italic),
      'u' => style.copyWith(
        decoration: _combineDecoration(style, TextDecoration.underline),
      ),
      's' || 'del' || 'strike' => style.copyWith(
        decoration: _combineDecoration(style, TextDecoration.lineThrough),
      ),
      'small' => style.copyWith(fontSize: (style.fontSize ?? 14) * 0.85),
      'mark' => style.copyWith(backgroundColor: colors.primaryContainer),
      'code' || 'kbd' || 'samp' => style.copyWith(
        fontFamily: 'monospace',
        backgroundColor: colors.surfaceVariant,
      ),
      'a' => style.copyWith(
        color: colors.primary,
        decoration: _combineDecoration(style, TextDecoration.underline),
      ),
      _ => style,
    };
  }

  List<Widget> _withSpacing(List<Widget> widgets, TextStyle style) {
    if (widgets.length < 2) {
      return widgets;
    }
    final gap = (style.fontSize ?? 14) * 0.6;
    final result = <Widget>[];
    for (var i = 0; i < widgets.length; i++) {
      if (i > 0) {
        result.add(SizedBox(height: gap));
      }
      result.add(widgets[i]);
    }
    return result;
  }

  List<InlineSpan> _trimSpans(List<InlineSpan> spans) {
    final result = List<InlineSpan>.of(spans);

    bool isBlankTextSpan(InlineSpan span) =>
        span is TextSpan &&
        span.children == null &&
        (span.text ?? '').trim().isEmpty;

    while (result.isNotEmpty && isBlankTextSpan(result.first)) {
      final first = result.first as TextSpan;
      final text = first.text ?? '';
      final trimmed = text.trimLeft();
      if (trimmed.isEmpty) {
        result.removeAt(0);
        continue;
      }
      result[0] = TextSpan(
        text: trimmed,
        style: first.style,
        semanticsLabel: first.semanticsLabel,
      );
      break;
    }

    while (result.isNotEmpty && isBlankTextSpan(result.last)) {
      final last = result.last as TextSpan;
      final text = last.text ?? '';
      final trimmed = text.trimRight();
      if (trimmed.isEmpty) {
        result.removeLast();
        continue;
      }
      result[result.length - 1] = TextSpan(
        text: trimmed,
        style: last.style,
        semanticsLabel: last.semanticsLabel,
      );
      break;
    }

    // Spans puramente em branco (ex.: espaços entre blocos) viram SizedBox.
    final hasContent = result.any(
      (span) => span is! TextSpan || (span.text ?? '').trim().isNotEmpty,
    );
    return hasContent ? result : const <InlineSpan>[];
  }

  String _tagOf(dom.Element element) => element.localName?.toLowerCase() ?? '';

  String _collapseWhitespace(String text) =>
      text.replaceAll(RegExp(r'\s+'), ' ');
}

import 'dart:async';

import 'package:trama_ui/trama_ui.dart';
import 'package:material_ui/material_ui.dart';

import 'tr_webview_backend.dart';

bool _looksLikeHtml(String s) {
  final t = s.trim();
  if (t.isEmpty) {
    return false;
  }
  return RegExp('<[a-zA-Z][^>]*>', multiLine: true).hasMatch(t);
}

String _escapeHtmlText(String s) {
  return s
      .replaceAll('&', '&amp;')
      .replaceAll('<', '&lt;')
      .replaceAll('>', '&gt;')
      .replaceAll('"', '&quot;');
}

String _cssRgb(Color c) {
  final r = (c.r * 255.0).round().clamp(0, 255);
  final g = (c.g * 255.0).round().clamp(0, 255);
  final b = (c.b * 255.0).round().clamp(0, 255);
  return 'rgb($r,$g,$b)';
}

String _htmlDocument({
  required TrColors colors,
  required String bodyInnerHtml,
  required double horizontalPaddingPx,
}) {
  final fg = _cssRgb(colors.onSurfaceVariant);
  final bg = _cssRgb(colors.surface);
  return '''
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0">
<style>
  html, body { margin: 0; padding: 0; background: $bg; color: $fg; }
  body {
    padding: ${horizontalPaddingPx}px;
    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
    font-size: 15px;
    line-height: 1.45;
    word-wrap: break-word;
  }
  img, video, iframe { max-width: 100%; height: auto; }
  a { color: ${_cssRgb(colors.primary)}; }
</style>
</head>
<body>
$bodyInnerHtml
</body>
</html>
''';
}

/// Exibe a descrição do produto (HTML da API ou texto simples) em um WebView.
///
/// Usa webview_flutter (https://pub.dev/packages/webview_flutter) no
/// Android, iOS e macOS, e a implementação `webview_flutter_web`
/// (iframe) no navegador. No Windows e no Linux, onde o plugin não tem
/// implementação, renderiza o HTML com o fallback `TrHtmlText`.
/// A altura do quadro é fixa para funcionar dentro de listas/scroll;
/// o conteúdo rola dentro da área.
class TrProductDescriptionWebView extends StatefulWidget {
  const TrProductDescriptionWebView({
    required this.description,
    super.key,
    this.viewportHeight = 360,
    this.baseUrl,
  });

  final String description;

  /// Altura do retângulo do WebView (o conteúdo HTML rola internamente).
  final double viewportHeight;

  /// Base para resolver URLs relativas em imagens/links do HTML.
  final Uri? baseUrl;

  @override
  State<TrProductDescriptionWebView> createState() =>
      _DSProductDescriptionWebViewState();
}

class _DSProductDescriptionWebViewState
    extends State<TrProductDescriptionWebView> {
  WebViewController? _controller;
  String? _lastLoadedPayload;

  @override
  void initState() {
    super.initState();
    registerTrWebViewPlatform();
    if (trWebViewSupported) {
      _controller = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setBackgroundColor(const Color(0x00000000));
    }
  }

  @override
  void didUpdateWidget(covariant TrProductDescriptionWebView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.description != widget.description) {
      _lastLoadedPayload = null;
    }
  }

  String _bodyFragment(String raw) {
    final t = raw.trim();
    if (t.isEmpty) {
      return '';
    }
    if (_looksLikeHtml(t)) {
      return t;
    }
    return '<p style="white-space: pre-wrap;">${_escapeHtmlText(t)}</p>';
  }

  void _syncLoadIfNeeded(TrTheme ds) {
    final trimmed = widget.description.trim();
    if (trimmed.isEmpty) {
      return;
    }
    final body = _bodyFragment(widget.description);
    // Usa cor de superfície como proxy para identidade do tema no payload
    final payload = '${ds.colors.surface}|$body';
    if (payload == _lastLoadedPayload) {
      return;
    }
    _lastLoadedPayload = payload;
    final doc = _htmlDocument(
      colors: ds.colors,
      bodyInnerHtml: body,
      horizontalPaddingPx: ds.spacing.md,
    );
    final controller = _controller;
    if (controller == null) {
      return;
    }
    unawaited(
      controller.loadHtmlString(
        doc,
        baseUrl: trWebViewBaseUrl(widget.baseUrl?.toString()),
      ),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final ds = TrTheme.of(context);
    _syncLoadIfNeeded(ds);
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final trimmed = widget.description.trim();

    if (trimmed.isEmpty) {
      return Text(
        'Sem descrição',
        style: ds.typography.bodyMedium.copyWith(
          color: ds.colors.onSurfaceVariant,
          height: 1.4,
        ),
      );
    }

    if (!trWebViewSupported) {
      // Windows/Linux (e demais ambientes sem implementação do plugin):
      // fallback para o renderer interno de HTML do Trama UI.
      return ClipRRect(
        borderRadius: ds.borderRadius.sm,
        child: SizedBox(
          height: widget.viewportHeight,
          width: double.infinity,
          child: TrHtmlText(
            data: widget.description,
            style: ds.typography.bodyMedium.copyWith(
              color: ds.colors.onSurfaceVariant,
              height: 1.4,
            ),
            shrinkWrap: false,
          ),
        ),
      );
    }

    return ClipRRect(
      borderRadius: ds.borderRadius.sm,
      child: SizedBox(
        height: widget.viewportHeight,
        width: double.infinity,
        child: WebViewWidget(controller: _controller!),
      ),
    );
  }
}

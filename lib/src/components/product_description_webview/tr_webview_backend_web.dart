import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_web/webview_flutter_web.dart';

/// Backend web do WebView.
///
/// O `webview_flutter` não traz implementação para o navegador; quem
/// fornece é o `webview_flutter_web` (iframe via `HtmlElementView`),
/// registrado manualmente em [registerTrWebViewPlatform] porque o
/// pacote é implementação não-endossada do plugin.

bool _registered = false;

/// Indica se existe implementação de WebView real nesta plataforma.
bool get trWebViewSupported => true;

/// Registra a implementação web (`WebWebViewPlatform`) uma única vez.
void registerTrWebViewPlatform() {
  if (_registered) {
    return;
  }
  _registered = true;
  WebViewPlatform.instance = WebWebViewPlatform();
}

/// URL base para `loadHtmlString` nesta plataforma.
///
/// A implementação web só suporta `loadHtmlString` sem URL base, por
/// isso ela é ignorada no navegador.
String? trWebViewBaseUrl(String? baseUrl) => null;

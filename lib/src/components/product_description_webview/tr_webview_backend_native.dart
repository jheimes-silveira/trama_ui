import 'package:flutter/foundation.dart';

/// Backend nativo do WebView.
///
/// O `webview_flutter` só possui implementações para Android, iOS e
/// macOS; no Windows e no Linux o `TrProductDescriptionWebView` usa o
/// fallback `TrHtmlText` em vez de montar um WebView sem implementação.

/// Indica se existe implementação de WebView real nesta plataforma.
bool get trWebViewSupported =>
    defaultTargetPlatform == TargetPlatform.android ||
    defaultTargetPlatform == TargetPlatform.iOS ||
    defaultTargetPlatform == TargetPlatform.macOS;

/// Registra a implementação de WebView da plataforma, quando aplicável.
/// O `webview_flutter` se registra sozinho no cliente nativo.
void registerTrWebViewPlatform() {}

/// URL base para `loadHtmlString` nesta plataforma.
String? trWebViewBaseUrl(String? baseUrl) => baseUrl;

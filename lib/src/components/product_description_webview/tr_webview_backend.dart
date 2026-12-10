// Backend de WebView do `TrProductDescriptionWebView`, resolvido por
// import condicional:
//
// - Web (`dart.library.ui_web`): registra a implementação
//   `webview_flutter_web` (iframe) em `registerTrWebViewPlatform`;
// - Nativo (`dart.library.io`): usa o `webview_flutter` nas plataformas
//   com implementação (Android, iOS e macOS);
// - Demais casos: stub sem suporte (fallback para `TrHtmlText`).
export 'tr_webview_backend_stub.dart'
    if (dart.library.ui_web) 'tr_webview_backend_web.dart'
    if (dart.library.io) 'tr_webview_backend_native.dart';

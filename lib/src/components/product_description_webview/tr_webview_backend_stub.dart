// Stub padrão do backend de WebView (plataformas sem alvo específico).
//
// Sem suporte a WebView real: o `TrProductDescriptionWebView` usa o
// fallback `TrHtmlText` nesses ambientes.

/// Indica se existe implementação de WebView real nesta plataforma.
bool get trWebViewSupported => false;

/// Registra a implementação de WebView da plataforma, quando aplicável.
/// No formato padrão, nada é registrado.
void registerTrWebViewPlatform() {}

/// URL base para `loadHtmlString` nesta plataforma.
///
/// Plataformas sem suporte retornam a URL informada (não são usadas).
String? trWebViewBaseUrl(String? baseUrl) => baseUrl;

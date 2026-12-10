import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

/// Fallback visual seguro para o [TrProductDescriptionWebView].
///
/// O componente real monta um WebView nativo (`webview_flutter`), que lança
/// `MissingPluginException` em ambientes de preview/teste headless. Este widget
/// reproduz o mesmo quadro visual (retângulo rolável com a descrição
/// renderizada) usando [TrHtmlText] — um renderizador puro em Dart — sem
/// montar o PlatformView nem acessar a rede.
class ProductDescriptionWebViewSafePreview extends StatelessWidget {
  /// Cria um [ProductDescriptionWebViewSafePreview].
  const ProductDescriptionWebViewSafePreview({
    super.key,
    required this.description,
    this.viewportHeight = 360,
  });

  /// Descrição do produto (HTML ou texto simples).
  final String description;

  /// Altura do retângulo que representa o viewport do WebView.
  final double viewportHeight;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final trimmed = description.trim();

    if (trimmed.isEmpty) {
      return Text(
        'Sem descrição',
        style: ds.typography.bodyMedium.copyWith(
          color: ds.colors.onSurfaceVariant,
          height: 1.4,
        ),
      );
    }

    return ClipRRect(
      borderRadius: ds.borderRadius.sm,
      child: Container(
        height: viewportHeight,
        width: double.infinity,
        color: ds.colors.surface,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(ds.spacing.md),
          child: TrHtmlText(
            data: trimmed,
            style: ds.typography.bodyMedium.copyWith(
              color: ds.colors.onSurfaceVariant,
              height: 1.45,
            ),
          ),
        ),
      ),
    );
  }
}

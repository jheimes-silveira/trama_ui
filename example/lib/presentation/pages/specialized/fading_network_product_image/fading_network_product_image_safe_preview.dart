import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

/// Estado simulado de carregamento da imagem de produto.
enum ProductImageFadeState { loading, loaded, error }

/// Fallback visual seguro para o [TrFadingNetworkProductImage].
///
/// O componente real usa [CachedNetworkImage] e acessa a rede, o que pode
/// falhar em ambientes de preview/teste headless. Este widget reproduz o
/// comportamento visual do fade (placeholder → imagem) sem acessar a rede,
/// reaproveitando o mesmo empty state do componente real
/// ([TrProductImageEmpty]) nos estados de carregamento/erro.
class FadingNetworkProductImageSafePreview extends StatelessWidget {
  /// Cria um [FadingNetworkProductImageSafePreview].
  const FadingNetworkProductImageSafePreview({
    super.key,
    this.width = double.infinity,
    this.height = double.infinity,
    this.fit = BoxFit.cover,
    this.state = ProductImageFadeState.loaded,
  });

  /// Largura da área da imagem.
  final double width;

  /// Altura da área da imagem.
  final double height;

  /// Ajuste de encaixe da imagem.
  final BoxFit fit;

  /// Estado simulado exibido.
  final ProductImageFadeState state;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    if (state != ProductImageFadeState.loaded) {
      return TrProductImageEmpty(width: width, height: height);
    }

    return SizedBox(
      width: width,
      height: height,
      child: ClipRRect(
        borderRadius: ds.borderRadius.sm,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: <Color>[
                ds.colors.primaryContainer,
                ds.colors.surfaceContainerHighest,
              ],
            ),
          ),
          child: Center(
            child: TrIcon(
              TrIcons.bag,
              size: 48,
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}

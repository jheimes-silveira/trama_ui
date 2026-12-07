import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/avatar/tr_avatar_style.dart';
import 'package:trama_ui/src/iconography/iconography.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Representação circular de usuário/entidade com suporte a um [ImageProvider],
/// widget de [fallback] personalizado (como iniciais) e um placeholder padrão seguro
/// quando nenhum é fornecido ou o carregamento da imagem falha.
class TrAvatar extends StatelessWidget {
  /// Cria um [TrAvatar].
  const TrAvatar({
    this.image,
    this.fallback,
    this.size,
    this.style,
    this.semanticsLabel,
    this.onImageError,
    super.key,
  }) : assert(
         size == null || size > 0.0,
         'TrAvatar size must be strictly positive',
       );

  /// Cria um [TrAvatar] exibindo [child] diretamente sem uma imagem.
  const TrAvatar.raw({
    required Widget child,
    this.size,
    this.style,
    this.semanticsLabel,
    super.key,
  }) : image = null,
       fallback = child,
       onImageError = null,
       assert(
         size == null || size > 0.0,
         'TrAvatar size must be strictly positive',
       );

  /// Provedor de imagem opcional renderizado dentro dos limites do avatar.
  final ImageProvider<Object>? image;

  /// Widget de fallback opcional (normalmente um `Text` com iniciais) exibido quando [image] é
  /// `null`, ainda está carregando ou falha ao decodificar.
  final Widget? fallback;

  /// Diâmetro/tamanho explícito opcional em pixels lógicos que sobrescreve
  /// [TrAvatarStyle.size].
  final double? size;

  /// Sobrescrita opcional de estilo. O padrão é [TrAvatarStyle.inherit].
  final TrAvatarStyle? style;

  /// Rótulo acessível opcional para leitores de tela.
  final String? semanticsLabel;

  /// Listener de erro opcional invocado uma vez por falha de carregamento quando [image]
  /// falha ao decodificar.
  final ImageErrorListener? onImageError;

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = style ?? TrAvatarStyle.inherit(theme);
    final resolvedSize = size ?? effectiveStyle.size;
    final textDirection =
        Directionality.maybeOf(context) ?? TextDirection.ltr;
    final resolvedRadius = effectiveStyle.borderRadius.resolve(textDirection);

    final Widget placeholderOrFallback = Center(
      child: DefaultTextStyle.merge(
        style: effectiveStyle.textStyle,
        child: IconTheme.merge(
          data: IconThemeData(
            color: effectiveStyle.foregroundColor,
            size: resolvedSize * 0.5,
          ),
          child:
              fallback ??
              TrIcon(
                TrIcons.user,
                size: resolvedSize * 0.5,
                color: effectiveStyle.foregroundColor,
              ),
        ),
      ),
    );

    final Widget content = image != null
        ? _AvatarImage(
            image: image!,
            size: resolvedSize,
            fallback: placeholderOrFallback,
            onImageError: onImageError,
          )
        : placeholderOrFallback;

    final avatarBox = SizedBox.square(
      dimension: resolvedSize,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: effectiveStyle.backgroundColor,
          borderRadius: resolvedRadius,
          border: effectiveStyle.borderWidth > 0
              ? Border.all(
                  color: effectiveStyle.borderColor,
                  width: effectiveStyle.borderWidth,
                )
              : null,
        ),
        child: ClipRRect(
          borderRadius: resolvedRadius,
          child: content,
        ),
      ),
    );

    if (semanticsLabel != null) {
      return Semantics(
        container: true,
        image: image != null,
        label: semanticsLabel,
        child: ExcludeSemantics(
          excluding: image != null,
          child: avatarBox,
        ),
      );
    }

    return avatarBox;
  }
}

class _AvatarImage extends StatefulWidget {
  const _AvatarImage({
    required this.image,
    required this.size,
    required this.fallback,
    this.onImageError,
  });

  final ImageProvider<Object> image;
  final double size;
  final Widget fallback;
  final ImageErrorListener? onImageError;

  @override
  State<_AvatarImage> createState() => _AvatarImageState();
}

class _AvatarImageState extends State<_AvatarImage> {
  Object? _lastReportedError;

  @override
  void didUpdateWidget(covariant _AvatarImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.image != oldWidget.image) {
      _lastReportedError = null;
    }
  }

  void _reportErrorOnce(Object error, StackTrace? stackTrace) {
    final listener = widget.onImageError;
    if (listener == null || identical(error, _lastReportedError)) {
      return;
    }
    _lastReportedError = error;
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        listener(error, stackTrace);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Image(
      image: widget.image,
      width: widget.size,
      height: widget.size,
      fit: BoxFit.cover,
      frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
        if (wasSynchronouslyLoaded || frame != null) {
          return child;
        }
        return widget.fallback;
      },
      errorBuilder: (context, error, stackTrace) {
        _reportErrorOnce(error, stackTrace);
        return widget.fallback;
      },
    );
  }
}

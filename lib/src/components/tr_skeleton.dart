import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Componente nativo e leve de efeito skeleton/shimmer para estados de carregamento.
///
/// Quando [enabled] é `true`, aplica uma animação suave de brilho sobre [child]
/// utilizando os tokens de cor do [TrTheme] e bloqueia interações de ponteiro.
/// Quando [enabled] é `false`, renderiza [child] diretamente sem sobrecarga.
class TrSkeleton extends StatefulWidget {
  const TrSkeleton({
    required this.child,
    super.key,
    this.enabled = true,
    this.duration = const Duration(milliseconds: 1400),
  }) : isSliver = false;

  const TrSkeleton.sliver({
    required this.child,
    super.key,
    this.enabled = true,
    this.duration = const Duration(milliseconds: 1400),
  }) : isSliver = true;

  /// Conteúdo exibido sob o efeito skeleton.
  final Widget child;

  /// Ativa ou desativa o efeito de carregamento.
  final bool enabled;

  /// Indica se [child] é um Sliver.
  final bool isSliver;

  /// Duração de um ciclo completo da animação shimmer.
  final Duration duration;

  @override
  State<TrSkeleton> createState() => _TrSkeletonState();
}

class _TrSkeletonState extends State<TrSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    if (widget.enabled) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(TrSkeleton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.duration != widget.duration) {
      _controller.duration = widget.duration;
    }
    if (widget.enabled && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!widget.enabled && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled) {
      return widget.child;
    }

    if (widget.isSliver) {
      return SliverIgnorePointer(
        sliver: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            final t = _controller.value;
            final pulse = 0.45 + 0.45 * (1.0 - (2.0 * t - 1.0).abs());
            return SliverOpacity(opacity: pulse, sliver: child);
          },
          child: widget.child,
        ),
      );
    }

    final ds = TrTheme.of(context);
    final baseColor = ds.colors.surfaceContainerHighest;
    final highlightColor = ds.colors.surface;

    return IgnorePointer(
      child: ExcludeSemantics(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            final slide = _controller.value * 2.0 - 0.5;
            return ShaderMask(
              blendMode: BlendMode.srcATop,
              shaderCallback: (bounds) {
                return LinearGradient(
                  begin: Alignment(-1.0 + slide, -0.3),
                  end: Alignment(1.0 + slide, 0.3),
                  colors: [baseColor, highlightColor, baseColor],
                  stops: const [0.1, 0.5, 0.9],
                ).createShader(bounds);
              },
              child: child,
            );
          },
          child: widget.child,
        ),
      ),
    );
  }
}

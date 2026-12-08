import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:flutter/material.dart';

enum TrStepState { completed, active, pending }

class TrStepIndicator extends StatefulWidget {
  const TrStepIndicator({
    required this.totalSteps,
    required this.currentStep,
    super.key,
    this.labels,
    this.onStepTapped,
  });
  final int totalSteps;
  final int currentStep;
  final List<String>? labels;
  final void Function(int index)? onStepTapped;

  @override
  State<TrStepIndicator> createState() => _DSStepIndicatorState();
}

class _DSStepIndicatorState extends State<TrStepIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
  }

  @override
  void didUpdateWidget(TrStepIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentStep != widget.currentStep) {
      _animateStepTransition(oldWidget.currentStep, widget.currentStep);
    }
  }

  void _animateStepTransition(int from, int to) {
    _controller.reset();

    // Animação de aumento de escala para a nova etapa
    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(
          begin: 1,
          end: 1.3,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween<double>(
          begin: 1.3,
          end: 1,
        ).chain(CurveTween(curve: Curves.easeIn)),
        weight: 50,
      ),
    ]).animate(_controller);

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  TrStepState _stateFor(int index) {
    if (index < widget.currentStep) return TrStepState.completed;
    if (index == widget.currentStep) return TrStepState.active;
    return TrStepState.pending;
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Row(
      children: List.generate(widget.totalSteps * 2 - 1, (i) {
        if (i.isOdd) {
          final stepIndex = i ~/ 2;
          final isCompleted = stepIndex < widget.currentStep;
          return Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: 2,
              color: isCompleted ? ds.colors.primary : ds.colors.outline,
            ),
          );
        }
        final stepIndex = i ~/ 2;
        final state = _stateFor(stepIndex);
        final canTap =
            widget.onStepTapped != null && state == TrStepState.completed;
        return GestureDetector(
          onTap: canTap ? () => widget.onStepTapped!(stepIndex) : null,
          child: _AnimatedStepCircle(
            index: stepIndex,
            state: state,
            label: widget.labels != null && stepIndex < widget.labels!.length
                ? widget.labels![stepIndex]
                : null,
            isCurrentStep: stepIndex == widget.currentStep,
            animation: _controller,
            scaleAnimation: _scaleAnimation,
          ),
        );
      }),
    );
  }
}

class _AnimatedStepCircle extends StatelessWidget {
  const _AnimatedStepCircle({
    required this.index,
    required this.state,
    required this.isCurrentStep,
    required this.animation,
    required this.scaleAnimation,
    this.label,
  });
  final int index;
  final TrStepState state;
  final String? label;
  final bool isCurrentStep;
  final AnimationController animation;
  final Animation<double> scaleAnimation;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    final Color bgColor;
    final Color fgColor;
    final Widget label;

    switch (state) {
      case TrStepState.completed:
        bgColor = ds.colors.primary;
        fgColor = ds.colors.onPrimary;
        label = Icon(Icons.check_rounded, size: 14, color: fgColor);
      case TrStepState.active:
        bgColor = ds.colors.primary;
        fgColor = ds.colors.onPrimary;
        label = Text(
          '${index + 1}',
          style: ds.typography.labelSmall.copyWith(
            color: fgColor,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        );
      case TrStepState.pending:
        bgColor = ds.colors.surfaceVariant;
        fgColor = ds.colors.onSurfaceVariant;
        label = Text(
          '${index + 1}',
          style: ds.typography.labelSmall.copyWith(
            color: fgColor,
            fontWeight: FontWeight.w500,
            fontSize: 12,
          ),
        );
    }

    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final scale = isCurrentStep ? scaleAnimation.value : 1.0;
        final opacity = isCurrentStep ? 1.0 : _opacityValue(state);

        return Transform.scale(
          scale: scale,
          child: Opacity(
            opacity: opacity,
            child: _buildContent(ds, bgColor, fgColor, child),
          ),
        );
      },
      child: label,
    );
  }

  double _opacityValue(TrStepState state) {
    switch (state) {
      case TrStepState.completed:
        return 1;
      case TrStepState.active:
        return animation.value < 0.5 ? 0.7 : 1.0;
      case TrStepState.pending:
        return 1;
    }
  }

  Widget _buildContent(
    TrTheme ds,
    Color bgColor,
    Color fgColor,
    Widget? child,
  ) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: bgColor,
            shape: BoxShape.circle,
            border: state == TrStepState.active
                ? Border.all(color: ds.colors.primary, width: 2)
                : null,
            boxShadow: state == TrStepState.active
                ? [
                    BoxShadow(
                      color: ds.colors.primary.withValues(alpha: 0.3),
                      blurRadius: 8,
                      spreadRadius: 1,
                    ),
                  ]
                : null,
          ),
          alignment: Alignment.center,
          child: child,
        ),
        if (label != null) ...[
          const SizedBox(height: 4),
          AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 200),
            style: ds.typography.labelSmall.copyWith(
              color: state == TrStepState.pending
                  ? ds.colors.onSurfaceVariant
                  : ds.colors.primary,
              fontSize: 10,
              fontWeight: state == TrStepState.active
                  ? FontWeight.bold
                  : FontWeight.normal,
            ),
            child: Text(
              label!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ],
    );
  }
}

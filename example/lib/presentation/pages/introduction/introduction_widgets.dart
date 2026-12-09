import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:trama_ui/trama_ui.dart';

/// Bloco de código com identidade visual de arquivo/terminal e cópia real
/// para a área de transferência com feedback temporário no próprio botão.
class IntroCodeBlock extends StatefulWidget {
  /// Cria um [IntroCodeBlock].
  const IntroCodeBlock({
    required this.code,
    this.label = 'Dart',
    this.isCommand = false,
    super.key,
  });

  /// Snippet exibido e gravado na área de transferência ao copiar.
  final String code;

  /// Rótulo exibido no cabeçalho do bloco (ex.: linguagem ou ferramenta).
  final String label;

  /// Quando `true`, usa o ícone de play e representa um comando de terminal.
  final bool isCommand;

  @override
  State<IntroCodeBlock> createState() => _IntroCodeBlockState();
}

class _IntroCodeBlockState extends State<IntroCodeBlock> {
  static const Duration _feedbackDuration = Duration(seconds: 2);

  bool _copied = false;
  Timer? _feedbackTimer;

  Future<void> _copyToClipboard() async {
    try {
      await Clipboard.setData(ClipboardData(text: widget.code));
    } on PlatformException {
      return;
    }
    if (!mounted) return;
    setState(() => _copied = true);
    _feedbackTimer?.cancel();
    _feedbackTimer = Timer(_feedbackDuration, () {
      if (mounted) setState(() => _copied = false);
    });
  }

  @override
  void dispose() {
    _feedbackTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.sm,
        border: Border.all(
          color: ds.colors.outlineVariant.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: ds.spacing.md,
              vertical: ds.spacing.xs,
            ),
            decoration: BoxDecoration(
              color: ds.colors.surfaceContainerHighest,
              borderRadius: BorderRadius.only(
                topLeft: ds.borderRadius.sm.topLeft,
                topRight: ds.borderRadius.sm.topRight,
              ),
            ),
            child: Row(
              children: [
                TrIcon(
                  widget.isCommand ? TrIcons.play : TrIcons.fileText,
                  size: 14,
                  color: ds.colors.onSurfaceVariant,
                ),
                SizedBox(width: ds.spacing.xs),
                Text(
                  widget.label,
                  style: ds.typography.labelSmall.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                ),
                const Spacer(),
                _buildCopyControl(ds),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(ds.spacing.md),
            child: SelectableText(
              widget.code,
              style: ds.typography.bodySmall.copyWith(
                fontFamily: 'monospace',
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCopyControl(TrTheme ds) {
    if (_copied) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          TrIcon(TrIcons.check, size: 14, color: ds.colors.success),
          SizedBox(width: ds.spacing.xxs),
          Text(
            'Copiado!',
            style: ds.typography.labelSmall.copyWith(
              color: ds.colors.success,
            ),
          ),
        ],
      );
    }

    return TrIconButton(
      icon: TrIcons.copy,
      tooltip: 'Copiar código',
      size: 18,
      onPressed: _copyToClipboard,
    );
  }
}

/// Card de navegação clicável com ícone destacado, título e descrição,
/// usado para conduzir o leitor entre as páginas da Introdução.
class IntroNavCard extends StatelessWidget {
  /// Cria um [IntroNavCard].
  const IntroNavCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.route,
    super.key,
  });

  /// Ícone exibido no chip de destaque do card.
  final TrIconData icon;

  /// Título principal do card.
  final String title;

  /// Texto complementar exibido abaixo do título.
  final String description;

  /// Rota de destino recebida do caller, executada via `context.go`.
  final String route;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return TrCard(
      onTap: () => context.go(route),
      semanticsLabel: '$title. $description',
      child: ExcludeSemantics(
        child: Padding(
          padding: EdgeInsets.all(ds.spacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(ds.spacing.sm),
                decoration: BoxDecoration(
                  color: ds.colors.primaryContainer,
                  borderRadius: ds.borderRadius.sm,
                ),
                child: TrIcon(
                  icon,
                  size: 24,
                  color: ds.colors.onPrimaryContainer,
                ),
              ),
              SizedBox(height: ds.spacing.md),
              Text(
                title,
                style: ds.typography.titleMedium.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: ds.spacing.xs),
              Text(
                description,
                style: ds.typography.bodySmall.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Linha de chips "Construído com:" em que cada item navega para a sua
/// documentação ao ser tocado.
class BuiltWithChips extends StatelessWidget {
  /// Cria um [BuiltWithChips].
  const BuiltWithChips({required this.items, super.key});

  /// Pares `(label, rota)` renderizados como um chip navegável por item.
  final List<(String, String)> items;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Wrap(
      spacing: ds.spacing.sm,
      runSpacing: ds.spacing.sm,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          'Construído com:',
          style: ds.typography.labelLarge.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
        for (final (label, route) in items)
          TrTappable(
            onPress: () => context.go(route),
            semanticsButton: true,
            semanticsLabel: 'Ver documentação: $label',
            borderRadius: ds.borderRadius.full,
            child: ExcludeSemantics(
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 44),
                child: TrBadge.secondary(child: Text(label)),
              ),
            ),
          ),
      ],
    );
  }
}

/// Card de rodapé que anuncia o próximo passo da trilha e navega para a
/// rota informada pelo caller ao ser tocado.
class NextStepCard extends StatelessWidget {
  /// Cria um [NextStepCard].
  const NextStepCard({
    required this.title,
    this.description,
    required this.nextRoute,
    super.key,
  });

  /// Título do próximo passo, anunciado como "Próximo passo: [title]".
  final String title;

  /// Texto complementar opcional exibido abaixo do título.
  final String? description;

  /// Rota de destino recebida do caller, executada via `context.go`.
  final String nextRoute;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return TrCard(
      onTap: () => context.go(nextRoute),
      semanticsLabel: description != null
          ? 'Próximo passo: $title. $description'
          : 'Próximo passo: $title',
      child: ExcludeSemantics(
        child: Padding(
          padding: EdgeInsets.all(ds.spacing.md),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Próximo passo: $title',
                      style: ds.typography.titleMedium.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (description != null) ...[
                      SizedBox(height: ds.spacing.xs),
                      Text(
                        description!,
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(width: ds.spacing.md),
              TrIcon(TrIcons.arrowRight, size: 24, color: ds.colors.primary),
            ],
          ),
        ),
      ),
    );
  }
}

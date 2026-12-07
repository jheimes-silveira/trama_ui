import 'package:flutter/material.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Implementação legada do container de card preservada para compatibilidade
/// retroativa durante a transição do catálogo da Trama UI.
@Deprecated('Use TrCard instead. Will be removed in a future major version.')
class TrLegacyCard extends StatelessWidget {
  /// Cria um [TrLegacyCard].
  const TrLegacyCard({
    required this.child,
    super.key,
    this.onTap,
    this.padding,
    this.elevation,
  });

  /// Conteúdo principal renderizado dentro do card.
  final Widget child;

  /// Callback opcional de toque.
  final VoidCallback? onTap;

  /// Sobrescrita opcional do padding interno.
  final EdgeInsetsGeometry? padding;

  /// Sobrescrita opcional de elevação preservada da assinatura legada.
  final double? elevation;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: ds.colors.surface,
        borderRadius: ds.borderRadius.sm,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
        border: Border.all(
          color: ds.colors.outline,
        ),
      ),
      child: ClipRRect(
        borderRadius: ds.borderRadius.sm,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: padding ?? EdgeInsets.all(ds.spacing.md),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

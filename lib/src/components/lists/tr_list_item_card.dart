import 'package:trama_ui/src/components/button/button.dart';
import 'package:trama_ui/src/components/card/card.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:flutter/material.dart';

/// Card de item de lista para exibição em mobile.
///
/// Usado em telas de lista que precisam alternar entre
/// tabela (desktop) e cards (mobile).
class TrListItemCard extends StatelessWidget {
  const TrListItemCard({
    required this.title,
    super.key,
    this.subtitle,
    this.leading,
    this.trailing,
    this.badge,
    this.onTap,
    this.actions,
    this.metadata,
    this.trailingAction,
  });

  /// Título principal do card.
  final String title;

  /// Subtítulo descritivo.
  final String? subtitle;

  /// Widget opcional à esquerda do título.
  final Widget? leading;

  /// Widget opcional à direita (após badge).
  final Widget? trailing;

  /// Badge de status opcional.
  final Widget? badge;

  /// Callback chamado ao tocar no card.
  final VoidCallback? onTap;

  /// Botões de ação na parte inferior do card.
  final List<Widget>? actions;

  /// Pares de chave-valor para metadados (ex: "Plano: Premium").
  final List<TrListItemMetadata>? metadata;

  /// Ação secundária na parte inferior (típico: "Ver Detalhes").
  final String? trailingAction;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return TrCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Cabeçalho: título + badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (leading != null) ...[
                      leading!,
                      SizedBox(height: ds.spacing.xs),
                    ],
                    Row(
                      children: [
                        if (leading == null && subtitle != null) ...[
                          Icon(
                            Icons.business,
                            size: 16,
                            color: ds.colors.onSurfaceVariant,
                          ),
                          SizedBox(width: ds.spacing.xxs),
                        ],
                        Expanded(
                          child: Text(
                            title,
                            style: ds.typography.bodyLarge.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    if (subtitle != null) ...[
                      SizedBox(height: ds.spacing.xxs),
                      Text(
                        subtitle!,
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (badge != null) ...[
                SizedBox(width: ds.spacing.sm),
                badge!,
              ],
              if (trailing != null) ...[
                SizedBox(width: ds.spacing.sm),
                trailing!,
              ],
            ],
          ),

          // Linhas de metadados
          if (metadata != null && metadata!.isNotEmpty) ...[
            SizedBox(height: ds.spacing.sm),
            Divider(color: ds.colors.outlineVariant),
            SizedBox(height: ds.spacing.sm),
            ...metadata!.map(
              (item) => Padding(
                padding: EdgeInsets.only(bottom: ds.spacing.xxs),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      item.label,
                      style: ds.typography.bodySmall.copyWith(
                        color: ds.colors.onSurfaceVariant,
                      ),
                    ),
                    Flexible(
                      child: Text(
                        item.value,
                        style: ds.typography.bodySmall,
                        textAlign: TextAlign.end,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],

          // Ação secundária
          if (trailingAction != null) ...[
            SizedBox(height: ds.spacing.sm),
            Align(
              alignment: Alignment.centerRight,
              child: TrButton(
                label: trailingAction!,
                variant: TrButtonVariant.secondary,
                onPressed: onTap,
              ),
            ),
          ],

          // Ações customizadas
          if (actions != null && actions!.isNotEmpty) ...[
            SizedBox(height: ds.spacing.sm),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: actions!
                  .map(
                    (action) => Padding(
                      padding: EdgeInsets.only(left: ds.spacing.xs),
                      child: action,
                    ),
                  )
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }
}

/// Par de metadados (label + value) para TrListItemCard.
class TrListItemMetadata {
  const TrListItemMetadata({
    required this.label,
    required this.value,
    this.valueColor,
  });

  /// Label descritivo.
  final String label;

  /// Valor a ser exibido.
  final String value;

  /// Cor opcional para o valor.
  final Color? valueColor;
}

import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrSkeleton`.
final class SkeletonVariants extends ComponentVariantsTab<TrSkeleton> {
  /// Cria uma [SkeletonVariants].
  const SkeletonVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrSkeleton>> get variants => [
    DocumentationVariant<TrSkeleton>(
      name: 'Box Shimmer (TrSkeleton)',
      description:
          'Aplica ShaderMask com gradiente deslizante sobre widgets box '
          'enquanto bloqueia ponteiro e semântica.',
      example: DocumentationExample<TrSkeleton>(
        title: 'Shimmer ativo (enabled: true)',
        description: 'Efeito padrão com duração de 1400ms.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrSkeleton(
            enabled: true,
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surface,
                borderRadius: ds.borderRadius.md,
                border: Border.all(color: ds.colors.outlineVariant),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Nota Fiscal #004921',
                    style: ds.typography.titleSmall.copyWith(
                      color: ds.colors.onSurface,
                    ),
                  ),
                  SizedBox(height: ds.spacing.xxs),
                  Text(
                    'Emitida em 14/05/2026 • R\$ 890,00',
                    style: ds.typography.bodySmall.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    ),
    DocumentationVariant<TrSkeleton>(
      name: 'Desativado (enabled: false)',
      description: 'Retorna child diretamente sem ShaderMask nem AnimationController ativo.',
      example: DocumentationExample<TrSkeleton>(
        title: 'Conteúdo carregado',
        description: 'Mesmo layout pronto para interação.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrSkeleton(
            enabled: false,
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surface,
                borderRadius: ds.borderRadius.md,
                border: Border.all(color: ds.colors.outlineVariant),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Nota Fiscal #004921',
                    style: ds.typography.titleSmall.copyWith(
                      color: ds.colors.onSurface,
                    ),
                  ),
                  SizedBox(height: ds.spacing.xxs),
                  Text(
                    'Emitida em 14/05/2026 • R\$ 890,00',
                    style: ds.typography.bodySmall.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Ativo (enabled: true)',
      description:
          'Executa animação contínua, bloqueia toques via IgnorePointer e '
          'oculta filhos temporários da árvore semântica via ExcludeSemantics.',
    ),
    StateItem(
      name: 'Inativo (enabled: false)',
      description: 'Interrompe a animação e devolve child diretamente sem wrappers extras.',
    ),
    StateItem(
      name: 'Sliver (TrSkeleton.sliver)',
      description:
          'Aplica SliverIgnorePointer e SliverOpacity pulsante (0.45 a 0.90) '
          'para uso direto em CustomScrollView.',
    ),
  ];
}

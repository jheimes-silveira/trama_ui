import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrResizable].
class ResizableVariantsPage extends StatelessWidget {
  /// Creates a [ResizableVariantsPage].
  const ResizableVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrResizable — Variantes',
      description: 'Suporte a 2 ou mais painéis nos eixos horizontal e vertical com restrições independentes.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: '3 Painéis Horizontais',
            description: 'Múltiplos divisores sincronizados mantendo soma normalizada igual a 1.0.',
            child: Container(
              height: 160,
              decoration: BoxDecoration(
                border: Border.all(color: ds.colors.outline),
                borderRadius: ds.borderRadius.sm,
              ),
              clipBehavior: Clip.antiAlias,
              child: TrResizable(
                initialRatios: const <double>[0.25, 0.5, 0.25],
                minExtent: 48.0,
                children: <Widget>[
                  _SamplePane(
                    label: 'Navegação',
                    color: ds.colors.surfaceVariant,
                    ds: ds,
                  ),
                  _SamplePane(
                    label: 'Editor',
                    color: ds.colors.surface,
                    ds: ds,
                  ),
                  _SamplePane(
                    label: 'Inspetor',
                    color: ds.colors.primaryContainer.withValues(alpha: 0.35),
                    ds: ds,
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Divisão Vertical',
            description: 'Ideal para console, logs ou painéis empilhados.',
            child: Container(
              height: 200,
              decoration: BoxDecoration(
                border: Border.all(color: ds.colors.outline),
                borderRadius: ds.borderRadius.sm,
              ),
              clipBehavior: Clip.antiAlias,
              child: TrResizable(
                axis: Axis.vertical,
                initialRatios: const <double>[0.65, 0.35],
                minExtent: 48.0,
                children: <Widget>[
                  _SamplePane(
                    label: 'Conteúdo Superior',
                    color: ds.colors.surface,
                    ds: ds,
                  ),
                  _SamplePane(
                    label: 'Console Inferior',
                    color: ds.colors.surfaceVariant,
                    ds: ds,
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Configurações de Eixo',
            description: 'Modos suportados pelo TrResizable.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'Axis.horizontal',
                  description:
                      'Painéis lado a lado com cursor resizeLeftRight.',
                ),
                VariantItem(
                  name: 'Axis.vertical',
                  description: 'Painéis empilhados com cursor resizeUpDown.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SamplePane extends StatelessWidget {
  const _SamplePane({
    required this.label,
    required this.color,
    required this.ds,
  });

  final String label;
  final Color color;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: color,
      padding: EdgeInsets.all(ds.spacing.sm),
      alignment: Alignment.center,
      child: Text(
        label,
        style: ds.typography.labelMedium,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

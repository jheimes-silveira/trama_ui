import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrResizable].
class ResizableOverviewPage extends StatefulWidget {
  /// Creates a [ResizableOverviewPage].
  const ResizableOverviewPage({super.key});

  @override
  State<ResizableOverviewPage> createState() => _ResizableOverviewPageState();
}

class _ResizableOverviewPageState extends State<ResizableOverviewPage> {
  final TrResizableController _controller = TrResizableController(
    initialRatios: const <double>[0.4, 0.6],
    minExtents: const <double>[90.0, 100.0],
  );
  Axis _axis = Axis.horizontal;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrResizable',
      description: 'Container multipainel com divisores arrastáveis e acessíveis por teclado, mantendo proporções normalizadas (soma 1.0) e respeitando minExtent.',
      componentPath: 'lib/src/components/resizable/tr_resizable.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description: 'Arraste o divisor ou use Tab + Setas para redimensionar os painéis.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      TrButton(
                        label: _axis == Axis.horizontal
                            ? 'Eixo: Horizontal'
                            : 'Eixo: Vertical',
                        onPressed: () {
                          setState(() {
                            _axis = _axis == Axis.horizontal
                                ? Axis.vertical
                                : Axis.horizontal;
                          });
                        },
                      ),
                      TrButton(
                        label: 'Resetar proporções',
                        variant: TrButtonVariant.outline,
                        onPressed: _controller.reset,
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  AnimatedBuilder(
                    animation: _controller,
                    builder: (context, _) {
                      final ratios = _controller.ratios;
                      return Text(
                        'Proporções: ${(ratios[0] * 100).toStringAsFixed(0)}% / ${(ratios[1] * 100).toStringAsFixed(0)}% (mínimo 90px / 100px)',
                        style: ds.typography.labelMedium.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      );
                    },
                  ),
                  SizedBox(height: ds.spacing.sm),
                  Container(
                    height: 240,
                    decoration: BoxDecoration(
                      borderRadius: ds.borderRadius.sm,
                      border: Border.all(color: ds.colors.outline),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: TrResizable(
                      axis: _axis,
                      controller: _controller,
                      minExtents: const <double>[90.0, 100.0],
                      children: <Widget>[
                        Container(
                          color: ds.colors.primaryContainer.withValues(
                            alpha: 0.45,
                          ),
                          padding: EdgeInsets.all(ds.spacing.md),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text('Painel A', style: ds.typography.titleSmall),
                              SizedBox(height: ds.spacing.xs),
                              Text(
                                'minExtent: 90px',
                                style: ds.typography.bodySmall.copyWith(
                                  color: ds.colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          color: ds.colors.surface,
                          padding: EdgeInsets.all(ds.spacing.md),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text('Painel B', style: ds.typography.titleSmall),
                              SizedBox(height: ds.spacing.xs),
                              Text(
                                'minExtent: 100px',
                                style: ds.typography.bodySmall.copyWith(
                                  color: ds.colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

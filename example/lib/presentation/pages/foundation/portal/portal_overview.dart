import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrPortal].
class PortalOverviewPage extends StatefulWidget {
  /// Creates a [PortalOverviewPage].
  const PortalOverviewPage({super.key});

  @override
  State<PortalOverviewPage> createState() => _PortalOverviewPageState();
}

class _PortalOverviewPageState extends State<PortalOverviewPage> {
  final TrPortalController _controller = TrPortalController();
  TrPortalOverflowStrategy _overflow = TrPortalOverflowStrategy.flipThenShift;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrPortal',
      description:
          'Primitiva de sobreposição ancorada construída sobre OverlayPortal e LayerLink, com cálculo automático de flip/shift dentro dos limites seguros da viewport.',
      componentPath: 'lib/src/components/portal/tr_portal.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Abra e feche o portal ancorado ao botão alvo e alterne a estratégia de overflow.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      for (final strategy in TrPortalOverflowStrategy.values)
                        ChoiceChip(
                          label: Text(strategy.name),
                          selected: _overflow == strategy,
                          onSelected: (_) =>
                              setState(() => _overflow = strategy),
                        ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.lg),
                  Center(
                    child: ListenableBuilder(
                      listenable: _controller,
                      builder: (context, _) {
                        return TrPortal(
                          controller: _controller,
                          overflow: _overflow,
                          offset: const Offset(0, 8),
                          portalBuilder: (context, controller) {
                            return Container(
                              width: 240,
                              padding: EdgeInsets.all(ds.spacing.md),
                              decoration: BoxDecoration(
                                color: ds.colors.surface,
                                borderRadius: ds.borderRadius.md,
                                border: Border.all(color: ds.colors.outline),
                                boxShadow: <BoxShadow>[ds.shadows.md],
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    'Overlay Ancorado',
                                    style: ds.typography.titleSmall.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: ds.spacing.xs),
                                  Text(
                                    'Posicionamento relativo ao target com OverlayPortal.',
                                    style: ds.typography.bodySmall.copyWith(
                                      color: ds.colors.onSurfaceVariant,
                                    ),
                                  ),
                                  SizedBox(height: ds.spacing.sm),
                                  TrButton(
                                    label: 'Fechar',
                                    variant: TrButtonVariant.outline,
                                    height: 36,
                                    onPressed: controller.hide,
                                  ),
                                ],
                              ),
                            );
                          },
                          child: TrButton(
                            label: _controller.isShowing
                                ? 'Fechar Portal'
                                : 'Abrir Portal',
                            onPressed: _controller.toggle,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Estratégias de Posicionamento',
            description:
                'Controle como o TrPortal reage quando o conteúdo ultrapassa os limites da tela.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'flipThenShift',
                  description: 'Inverte eixo se couber melhor e ajusta margem.',
                ),
                VariantItem(
                  name: 'flip',
                  description: 'Inverte âncoras vertical/horizontalmente.',
                ),
                VariantItem(
                  name: 'shift',
                  description: 'Mantém âncoras e desliza dentro da viewport.',
                ),
                VariantItem(
                  name: 'none',
                  description: 'Mantém deslocamento bruto sem ajuste.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrPersistentSheet].
class PersistentSheetVariantsPage extends StatefulWidget {
  /// Creates a [PersistentSheetVariantsPage].
  const PersistentSheetVariantsPage({super.key});

  @override
  State<PersistentSheetVariantsPage> createState() =>
      _PersistentSheetVariantsPageState();
}

class _PersistentSheetVariantsPageState
    extends State<PersistentSheetVariantsPage> {
  final TrPersistentSheetController _bottomController =
      TrPersistentSheetController(initialOpen: true);

  @override
  void dispose() {
    _bottomController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrPersistentSheet — Variantes',
      description: 'Uso declarativo via TrScaffold.bottomSheet ou imperativo via showTrPersistentSheet em qualquer borda.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Abertura Imperativa (showTrPersistentSheet)',
            description: 'Permite abrir um painel não modal ancorado em qualquer borda sobre o Overlay sem scrim bloqueante.',
            child: Wrap(
              spacing: ds.spacing.sm,
              runSpacing: ds.spacing.sm,
              children: <Widget>[
                TrButton(
                  label: 'Abrir Bottom (Scaffold)',
                  variant: TrButtonVariant.outline,
                  onPressed: () {
                    showTrPersistentSheet(
                      context: context,
                      builder: (sheetContext, controller) => Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            'Sheet Persistente Imperativo',
                            style: ds.typography.titleMedium,
                          ),
                          SizedBox(height: ds.spacing.xs),
                          Text(
                            'Sem scrim bloqueante: o restante da tela continua acessível.',
                            style: ds.typography.bodySmall,
                          ),
                          SizedBox(height: ds.spacing.sm),
                          TrButton(
                            label: 'Fechar',
                            onPressed: controller.close,
                          ),
                        ],
                      ),
                    );
                  },
                ),
                TrButton(
                  label: 'Abrir Right (Non-Modal)',
                  variant: TrButtonVariant.outline,
                  onPressed: () {
                    showTrPersistentSheet(
                      context: context,
                      side: TrSheetSide.right,
                      builder: (sheetContext, controller) => Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            'Inspetor Lateral',
                            style: ds.typography.titleMedium,
                          ),
                          SizedBox(height: ds.spacing.xs),
                          Text(
                            'Painel lateral direito não modal.',
                            style: ds.typography.bodySmall,
                          ),
                          SizedBox(height: ds.spacing.sm),
                          TrButton(
                            label: 'Fechar',
                            onPressed: controller.close,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Modos de Integração',
            description:
                'Opções de ciclo de vida com TrPersistentSheetController.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'Declarativo (TrScaffold.bottomSheet)',
                  description:
                      'Controlado diretamente via TrPersistentSheetController.',
                ),
                VariantItem(
                  name: 'Imperativo (showTrPersistentSheet)',
                  description:
                      'Anexa automaticamente ao Scaffold ou Overlay sem scrim.',
                ),
                VariantItem(
                  name: 'close() Idempotente',
                  description:
                      'Chamadas repetidas a close() são no-ops seguros.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

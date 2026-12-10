import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrToast].
class ToastVariantsPage extends StatelessWidget {
  /// Creates a [ToastVariantsPage].
  const ToastVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrToast — Variantes',
      description: 'Todas as variantes semânticas de TrToast derivadas de TrToastStyle.inherit(TrTheme).',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Variantes Semânticas',
            description:
                'Default, success, warning e destructive em claro e escuro.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const TrToast(
                  title: Text('Sincronização concluída'),
                  description: Text('Os dados locais estão atualizados.'),
                ),
                SizedBox(height: ds.spacing.md),
                const TrToast.success(
                  title: Text('Salvo com sucesso'),
                  description: Text('As alterações foram publicadas.'),
                ),
                SizedBox(height: ds.spacing.md),
                const TrToast.warning(
                  title: Text('Conexão instável'),
                  description: Text('Tentando reconectar em segundo plano.'),
                ),
                SizedBox(height: ds.spacing.md),
                TrToast.destructive(
                  title: const Text('Erro ao enviar'),
                  description: const Text(
                    'Verifique as credenciais informadas.',
                  ),
                  showCloseButton: true,
                  onDismiss: () {},
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Valores de TrToastVariant.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'default_',
                  description: 'Superfície neutra com ícone primary.',
                ),
                VariantItem(
                  name: 'success',
                  description: 'Container successContainer com alto contraste.',
                ),
                VariantItem(
                  name: 'warning',
                  description:
                      'Container warningContainer para alertas preventivos.',
                ),
                VariantItem(
                  name: 'destructive',
                  description: 'Container errorContainer para falhas críticas.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrTextFormField].
class TextFormFieldVariantsPage extends StatelessWidget {
  /// Creates a [TextFormFieldVariantsPage].
  const TextFormFieldVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrTextFormField — Variantes',
      description:
          'Estados de validação, obrigatório, desabilitado e somente leitura.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Configurações',
            description: 'Demonstrações interativas de TrTextFormField.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  TrTextFormField(
                    label: const Text('Nome obrigatório'),
                    hint: 'Digite seu nome',
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Campo obrigatório';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: ds.spacing.lg),
                  TrTextFormField(
                    label: const Text('E-mail'),
                    hint: 'nome@empresa.com.br',
                    validator: (value) {
                      final text = value?.trim() ?? '';
                      if (text.isEmpty) return 'Informe o e-mail';
                      if (!text.contains('@')) return 'E-mail inválido';
                      return null;
                    },
                  ),
                  SizedBox(height: ds.spacing.lg),
                  TrTextFormField(
                    label: const Text('Desabilitado'),
                    hint: 'Não editável',
                    enabled: false,
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Combinações suportadas pela API de TrTextFormField.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'TrTextFormField()',
                  description: 'Campo de formulário com suporte a validator.',
                ),
                VariantItem(
                  name: 'validator:',
                  description: 'Exibe mensagem de erro integrada ao TrLabel.',
                ),
                VariantItem(
                  name: 'enabled: false',
                  description: 'Estado desabilitado, não interativo.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

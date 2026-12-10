import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrButton].
class ButtonCodePage extends StatelessWidget {
  /// Creates a [ButtonCodePage].
  const ButtonCodePage({super.key});

  static const String _snippet = '''
TrButton(
  label: 'Salvar alterações',
  variant: TrButtonVariant.primary,
  isLoading: isSubmitting,
  onPressed: handleSubmit,
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrButton — Código',
      description: 'Exemplo de uso e referência de parâmetros.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description: 'Botão com suporte nativo a isLoading.',
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: SelectableText(
                _snippet,
                style: ds.typography.bodySmall.copyWith(
                  fontFamily: 'monospace',
                ),
              ),
            ),
          ),
          const ComponentSection(
            title: 'Parâmetros',
            description: 'Contrato público de TrButton.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'label / child',
                  type: 'String? / Widget?',
                  isRequired: true,
                  description: 'Texto ou widget principal do botão.',
                ),
                ParamRow(
                  param: 'variant',
                  type: 'TrButtonVariant',
                  defaultValue: 'primary',
                  description: 'Variante visual (primary, secondary, destructive, outline, ghost, text).',
                ),
                ParamRow(
                  param: 'isLoading',
                  type: 'bool',
                  defaultValue: 'false',
                  description:
                      'Exibe TrProgress.circular e bloqueia onPressed.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

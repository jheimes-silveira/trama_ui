import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import '../../widgets/documentation_widgets.dart';

class FixedBottomBarPage extends StatelessWidget {
  const FixedBottomBarPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrFixedBottomBar',
      description:
          'Barra de ação fixa no rodapé para telas de formulário e detalhes.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Estilos',
            description: 'Layout em linha (row) ou coluna (column).',
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.all(ds.spacing.md),
                  decoration: BoxDecoration(
                    color: ds.colors.surfaceContainerHighest,
                    borderRadius: ds.borderRadius.sm,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Style: row',
                        style: ds.typography.labelMedium.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: ds.spacing.sm),
                      TrFixedBottomBar(
                        style: TrFixedBottomBarStyle.row,
                        textNegative: 'Cancelar',
                        onPressedNegative: () {},
                        textPositive: 'Salvar',
                        onPressedPositive: () {},
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                Container(
                  padding: EdgeInsets.all(ds.spacing.md),
                  decoration: BoxDecoration(
                    color: ds.colors.surfaceContainerHighest,
                    borderRadius: ds.borderRadius.sm,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Style: column',
                        style: ds.typography.labelMedium.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: ds.spacing.sm),
                      TrFixedBottomBar(
                        style: TrFixedBottomBarStyle.column,
                        textNegative: 'Cancelar',
                        onPressedNegative: () {},
                        textPositive: 'Salvar alterações',
                        onPressedPositive: () {},
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Estados',
            description: 'Normal, loading e disabled.',
            child: Column(
              children: [
                _StateExample(
                  name: 'Normal',
                  ds: ds,
                  child: TrFixedBottomBar(
                    style: TrFixedBottomBarStyle.row,
                    textNegative: 'Voltar',
                    onPressedNegative: () {},
                    textPositive: 'Enviar',
                    onPressedPositive: () {},
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                _StateExample(
                  name: 'Loading',
                  ds: ds,
                  child: TrFixedBottomBar(
                    style: TrFixedBottomBarStyle.row,
                    textNegative: 'Voltar',
                    onPressedNegative: () {},
                    textPositive: 'Enviando...',
                    onPressedPositive: () {},
                    isLoadingPositive: true,
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                _StateExample(
                  name: 'Disabled (negativo)',
                  ds: ds,
                  child: TrFixedBottomBar(
                    style: TrFixedBottomBarStyle.row,
                    textNegative: 'Cancelar',
                    onPressedNegative: null,
                    textPositive: 'Salvar',
                    onPressedPositive: () {},
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                _StateExample(
                  name: 'Disabled (positivo)',
                  ds: ds,
                  child: TrFixedBottomBar(
                    style: TrFixedBottomBarStyle.row,
                    textNegative: 'Cancelar',
                    onPressedNegative: () {},
                    textPositive: 'Salvar',
                    onPressedPositive: null,
                  ),
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Variações de Texto',
            description: 'Diferentes textos para diferentes ações.',
            child: Column(
              children: [
                TrFixedBottomBar(
                  style: TrFixedBottomBarStyle.row,
                  textNegative: 'Descartar',
                  onPressedNegative: () {},
                  textPositive: 'Salvar rascunho',
                  onPressedPositive: () {},
                ),
                SizedBox(height: ds.spacing.md),
                TrFixedBottomBar(
                  style: TrFixedBottomBarStyle.row,
                  textNegative: 'Voltar',
                  onPressedNegative: () {},
                  textPositive: 'Confirmar e continuar',
                  onPressedPositive: () {},
                ),
                SizedBox(height: ds.spacing.md),
                TrFixedBottomBar(
                  style: TrFixedBottomBarStyle.row,
                  textPositive: 'Confirmar',
                  onPressedPositive: () {},
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Com Texto Info',
            description: 'Barra com texto informativo adicional.',
            child: TrFixedBottomBar(
              style: TrFixedBottomBarStyle.row,
              text: 'Confirme os dados antes de continuar',
              textNegative: 'Voltar',
              onPressedNegative: () {},
              textPositive: 'Confirmar',
              onPressedPositive: () {},
            ),
          ),
          ComponentSection(
            title: 'Parâmetros',
            description: 'Propriedades configuráveis do TrFixedBottomBar.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ParamRow(
                  param: 'textPositive',
                  type: 'String?',
                  description: 'Texto do botão positivo (primário).',
                ),
                ParamRow(
                  param: 'onPressedPositive',
                  type: 'VoidCallback?',
                  description: 'Callback do botão positivo.',
                ),
                ParamRow(
                  param: 'textNegative',
                  type: 'String?',
                  description: 'Texto do botão negativo (secundário).',
                ),
                ParamRow(
                  param: 'onPressedNegative',
                  type: 'VoidCallback?',
                  description: 'Callback do botão negativo.',
                ),
                ParamRow(
                  param: 'style',
                  type: 'TrFixedBottomBarStyle',
                  defaultValue: 'column',
                  description: 'Layout dos botões (row ou column).',
                ),
                ParamRow(
                  param: 'isLoadingPositive',
                  type: 'bool',
                  defaultValue: 'false',
                  description: 'Se o botão positivo está em estado de loading.',
                ),
                ParamRow(
                  param: 'isLoadingNegative',
                  type: 'bool',
                  defaultValue: 'false',
                  description: 'Se o botão negativo está em estado de loading.',
                ),
                ParamRow(
                  param: 'text',
                  type: 'String?',
                  description: 'Texto informativo opcional.',
                ),
                ParamRow(
                  param: 'center',
                  type: 'Widget?',
                  description: 'Widget central opcional.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Uso em Formulário',
            description: 'Exemplo completo de formulário com TrFixedBottomBar.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: const SelectableText(
                'TrScaffold(\n'
                '  ...\n'
                '  fixedBottomBar: TrFixedBottomBar(\n'
                '    style: TrFixedBottomBarStyle.row,\n'
                '    textNegative: "Cancelar",\n'
                '    onPressedNegative: () => Navigator.pop(),\n'
                '    textPositive: "Salvar alterações",\n'
                '    onPressedPositive: isValid ? save : null,\n'
                '    isLoadingPositive: isSaving,\n'
                '  ),\n'
                '  body: Form(\n'
                '    key: formKey,\n'
                '    child: ListView([...]),\n'
                '  ),\n'
                ')',
                style: TextStyle(fontFamily: 'monospace'),
              ),
            ),
          ),
          ComponentSection(
            title: 'Regras de Uso',
            description: 'Boas práticas para TrFixedBottomBar.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UsageRule(
                  rule: 'Sempre visível',
                  description:
                      'Mantenha ações acessíveis sem scroll para formulários curtos.',
                ),
                UsageRule(
                  rule: 'Validação visual',
                  description:
                      'Desabilite botão positivo quando formulário for inválido.',
                ),
                UsageRule(
                  rule: 'Loading state',
                  description: 'Mostre isLoading para evitar double-submit.',
                ),
                UsageRule(
                  rule: 'Estilo adaptativo',
                  description: 'Use column em mobile e row em desktop.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StateExample extends StatelessWidget {
  final String name;
  final TrTheme ds;
  final Widget child;

  const _StateExample({
    required this.name,
    required this.ds,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name,
            style: ds.typography.labelMedium.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
          SizedBox(height: ds.spacing.sm),
          child,
        ],
      ),
    );
  }
}

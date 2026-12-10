import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrEmptyState].
class EmptyStateCodePage extends StatelessWidget {
  /// Creates an [EmptyStateCodePage].
  const EmptyStateCodePage({super.key});

  static const String _basicSnippet = '''
TrEmptyState(
  icon: TrIcons.fileText,
  title: 'Nenhum documento encontrado',
  description: 'Adicione seu primeiro documento para começar.',
)''';

  static const String _withActionSnippet = '''
Column(
  mainAxisSize: MainAxisSize.min,
  children: [
    TrEmptyState(
      icon: TrIcons.account,
      title: 'Nenhum cliente cadastrado',
      description: 'Cadastre seu primeiro cliente.',
    ),
    SizedBox(height: 24),
    TrButton(
      label: 'Cadastrar cliente',
      variant: TrButtonVariant.primary,
      onPressed: () {},
    ),
  ],
)''';

  static const String _customIconSizeSnippet = '''
TrEmptyState(
  icon: TrIcons.chartBar,
  title: 'Sem dados no período',
  description: 'Selecione outro intervalo.',
  iconSize: 160,
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrEmptyState — Código',
      description: 'Exemplos copiáveis e referência completa de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description: 'Estado vazio simples com ícone, título e descrição.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Com Ação (CTA)',
            description: 'Botão de ação renderizado separadamente abaixo do estado vazio.',
            child: _CopyableSnippet(code: _withActionSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Ícone Personalizado',
            description: 'Ajuste do tamanho do ícone via parâmetro iconSize.',
            child: _CopyableSnippet(code: _customIconSizeSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros de TrEmptyState',
            description: 'Contrato público de TrEmptyState.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'icon',
                  type: 'TrIconData',
                  defaultValue: 'obrigatório',
                  description:
                      'Ícone ilustrativo exibido em container circular.',
                ),
                ParamRow(
                  param: 'title',
                  type: 'String',
                  defaultValue: 'obrigatório',
                  description: 'Título principal do estado vazio.',
                ),
                ParamRow(
                  param: 'description',
                  type: 'String',
                  defaultValue: 'obrigatório',
                  description: 'Descrição orientativa abaixo do título.',
                ),
                ParamRow(
                  param: 'iconSize',
                  type: 'double',
                  defaultValue: '120',
                  description:
                      'Tamanho do ícone em pixels lógicos (padrão 120).',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CopyableSnippet extends StatelessWidget {
  const _CopyableSnippet({required this.code, required this.ds});

  final String code;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Align(
            alignment: Alignment.centerRight,
            child: TrIconButton(
              icon: TrIcons.copy,
              tooltip: 'Copiar snippet',
              size: 18,
              onPressed: () {
                Clipboard.setData(ClipboardData(text: code));
                ScaffoldMessenger.maybeOf(context)?.showSnackBar(
                  const SnackBar(content: Text('Código copiado!')),
                );
              },
            ),
          ),
          SelectableText(
            code,
            style: ds.typography.bodySmall.copyWith(fontFamily: 'monospace'),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrSkeleton].
class SkeletonCodePage extends StatelessWidget {
  /// Creates a [SkeletonCodePage].
  const SkeletonCodePage({super.key});

  static const String _basicSnippet = '''
TrSkeleton(
  enabled: isLoading,
  child: Content(),
)''';

  static const String _sliverSnippet = '''
CustomScrollView(
  slivers: [
    TrSkeleton.sliver(
      enabled: isLoading,
      child: SliverList(...),
    ),
  ],
)''';

  static const String _stateMachineSnippet = '''
switch (state) {
  case ListState.loading() when items.isEmpty:
    return const _SkeletonView();
  case ListState.loaded() when items.isEmpty:
    return TrEmptyState(...);
  case ListState.loaded():
    return _buildList();
}''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSkeleton — Código',
      description: 'Exemplos copiáveis e referência completa de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Skeleton Básico',
            description: 'Wrapper padrão ativado durante o carregamento.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Versão Sliver',
            description:
                'Use TrSkeleton.sliver dentro de CustomScrollView.',
            child: _CopyableSnippet(code: _sliverSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Máquina de Estados',
            description:
                'Combine skeleton com empty e loaded na mesma tela.',
            child: _CopyableSnippet(code: _stateMachineSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros de TrSkeleton',
            description: 'Contrato público de TrSkeleton.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'child',
                  type: 'Widget',
                  defaultValue: 'obrigatório',
                  description:
                      'Conteúdo exibido em modo skeleton quando enabled é verdadeiro.',
                ),
                ParamRow(
                  param: 'enabled',
                  type: 'bool',
                  defaultValue: 'true',
                  description:
                      'Quando verdadeiro, ativa o efeito pulsante do skeletonizer.',
                ),
                ParamRow(
                  param: 'isSliver',
                  type: 'bool',
                  description:
                      'Interno: verdadeiro apenas para TrSkeleton.sliver.',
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

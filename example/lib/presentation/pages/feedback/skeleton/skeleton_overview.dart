import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrSkeleton].
class SkeletonOverviewPage extends StatefulWidget {
  /// Creates a [SkeletonOverviewPage].
  const SkeletonOverviewPage({super.key});

  @override
  State<SkeletonOverviewPage> createState() => _SkeletonOverviewPageState();
}

class _SkeletonOverviewPageState extends State<SkeletonOverviewPage> {
  bool _isLoading = true;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSkeleton',
      description:
          'Wrapper de skeletonizer para estados de loading. Mantém o layout '
          'percebido durante o carregamento ao substituir o conteúdo por '
          'formas pulsantes herdadas do tema ativo, adaptando-se aos modos '
          'claro e escuro.',
      componentPath: 'lib/src/components/tr_skeleton.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Alterne entre o skeleton e o conteúdo real para comparar o '
                'layout preservado durante o carregamento.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      TrButton(
                        label: _isLoading ? 'Loading...' : 'Loaded',
                        variant: TrButtonVariant.primary,
                        isLoading: _isLoading,
                        onPressed: () =>
                            setState(() => _isLoading = !_isLoading),
                      ),
                      SizedBox(width: ds.spacing.md),
                      Text(
                        _isLoading ? 'Skeleton visível' : 'Conteúdo real',
                        style: ds.typography.bodyMedium.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.lg),
                  TrSkeleton(
                    enabled: _isLoading,
                    child: _buildContent(ds),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description:
                'Diretrizes práticas para aplicar skeletons sem causar '
                'saltos de layout.',
            child: const DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Mantenha o mesmo layout do conteúdo carregado',
                  description:
                      'O skeleton deve ocupar exatamente o mesmo espaço do '
                      'conteúdo real para evitar layout shift ao carregar.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use cores do tema (surfaceContainerHighest)',
                  description:
                      'Nunca use branco puro; derive a cor do TrTheme para '
                      'manter contraste correto no modo escuro.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Combine com estados empty, error e loaded',
                  description:
                      'Sempre cubra os quatro estados: loading (skeleton), '
                      'empty, error e loaded.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title:
                      'Não use spinner para listas longas ou páginas completas',
                  description:
                      'Para carregamentos de conteúdo estruturado, prefira '
                      'skeletons que preservam o layout. Reserve spinners '
                      'para ações pontuais.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não skeletonize conteúdo interativo foco principal',
                  description:
                      'Evite skeleton em botões ou campos ativos que o usuário '
                      'precisa operar durante o carregamento.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description:
                'Cenários autênticos de produto demonstrando TrSkeleton em '
                'fluxos reais.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Lista de Pedidos — Carregando',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xs),
                      Text(
                        'Itens da lista simulam o formato final antes da '
                        'resposta da API.',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: ds.spacing.md),
                      TrSkeleton(
                        enabled: true,
                        child: _buildList(ds, 3),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Card de Produto — Carregando',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xs),
                      Text(
                        'Imagem, título e preço mantêm proporções durante o '
                        'carregamento.',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: ds.spacing.md),
                      TrSkeleton(
                        enabled: true,
                        child: _buildCard(ds),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(TrTheme ds) {
    return Row(
      children: <Widget>[
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: ds.colors.surfaceContainerHighest,
            borderRadius: ds.borderRadius.sm,
          ),
        ),
        SizedBox(width: ds.spacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Container(
                width: 120,
                height: 16,
                color: ds.colors.surfaceVariant,
              ),
              SizedBox(height: ds.spacing.xs),
              Container(
                width: 80,
                height: 12,
                color: ds.colors.surfaceVariant,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildList(TrTheme ds, int count) {
    return Column(
      children: List<Widget>.generate(
        count,
        (index) => Padding(
          padding: EdgeInsets.only(bottom: ds.spacing.sm),
          child: _buildContent(ds),
        ),
      ),
    );
  }

  Widget _buildCard(TrTheme ds) {
    return TrCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            height: 100,
            decoration: BoxDecoration(
              color: ds.colors.surfaceContainerHighest,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(ds.spacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  width: 100,
                  height: 16,
                  color: ds.colors.surfaceVariant,
                ),
                SizedBox(height: ds.spacing.sm),
                Container(
                  width: 60,
                  height: 14,
                  color: ds.colors.surfaceVariant,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

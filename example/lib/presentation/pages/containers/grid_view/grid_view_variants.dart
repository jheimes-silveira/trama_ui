import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Visual variants and configurations for [TrGridView].
class GridViewVariantsPage extends StatelessWidget {
  /// Creates a [GridViewVariantsPage].
  const GridViewVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrGridView — Variantes',
      description:
          'Configurações de colunas (2, 3 e 4), densidade de espaçamento, preenchimento interno (padding) e ordem reversa.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: '2 Colunas (Padrão)',
            description:
                'Ideal para cards de produto, métricas e blocos informativos em telas mobile.',
            child: TrCard(
              padding: EdgeInsets.all(ds.spacing.md),
              child: TrGridView(
                crossAxisCount: 2,
                crossAxisSpacing: ds.spacing.sm,
                mainAxisSpacing: ds.spacing.sm,
                itemCount: 4,
                itemBuilder: (context, index) => _VariantTile(
                  title: 'Card ${index + 1}',
                  subtitle: '2 colunas',
                ),
              ),
            ),
          ),
          ComponentSection(
            title: '3 Colunas',
            description:
                'Indicado para grades de categorias, atalhos com ícone ou miniaturas.',
            child: TrCard(
              padding: EdgeInsets.all(ds.spacing.md),
              child: TrGridView(
                crossAxisCount: 3,
                crossAxisSpacing: ds.spacing.sm,
                mainAxisSpacing: ds.spacing.sm,
                itemCount: 6,
                itemBuilder: (context, index) => _VariantTile(
                  title: 'Atalho ${index + 1}',
                  subtitle: '3 colunas',
                ),
              ),
            ),
          ),
          ComponentSection(
            title: '4 Colunas',
            description:
                'Adequado para tablets/desktop ou seletores compactos de ícones e cores.',
            child: TrCard(
              padding: EdgeInsets.all(ds.spacing.md),
              child: TrGridView(
                crossAxisCount: 4,
                crossAxisSpacing: ds.spacing.xs,
                mainAxisSpacing: ds.spacing.xs,
                itemCount: 8,
                itemBuilder: (context, index) => _VariantTile(
                  title: '#${index + 1}',
                  subtitle: '4 col',
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Espaçamento Compacto vs Amplo e Padding',
            description:
                'Compare crossAxisSpacing/mainAxisSpacing compactos (4px) com espaçamentos amplos (20px) combinados com padding.',
            child: Column(
              children: <Widget>[
                TrCard(
                  padding: EdgeInsets.all(ds.spacing.sm),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Compacto (spacing: 4, padding: EdgeInsets.zero)',
                        style: ds.typography.labelMedium.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xs),
                      TrGridView(
                        crossAxisCount: 3,
                        crossAxisSpacing: 4,
                        mainAxisSpacing: 4,
                        padding: EdgeInsets.zero,
                        itemCount: 6,
                        itemBuilder: (context, index) => _VariantTile(
                          title: 'C${index + 1}',
                          subtitle: '4px',
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                TrCard(
                  padding: EdgeInsets.all(ds.spacing.sm),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Amplo (spacing: 20, padding: EdgeInsets.all(16))',
                        style: ds.typography.labelMedium.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xs),
                      TrGridView(
                        crossAxisCount: 2,
                        crossAxisSpacing: 20,
                        mainAxisSpacing: 20,
                        padding: const EdgeInsets.all(16),
                        itemCount: 4,
                        itemBuilder: (context, index) => _VariantTile(
                          title: 'Bloco ${index + 1}',
                          subtitle: '20px + padding',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Ordem Reversa (reverse: true)',
            description:
                'Inverte a direção de empilhamento das linhas no eixo principal.',
            child: TrCard(
              padding: EdgeInsets.all(ds.spacing.md),
              child: TrGridView(
                crossAxisCount: 3,
                crossAxisSpacing: ds.spacing.sm,
                mainAxisSpacing: ds.spacing.sm,
                reverse: true,
                itemCount: 6,
                itemBuilder: (context, index) => _VariantTile(
                  title: 'Item ${index + 1}',
                  subtitle: 'reverse',
                ),
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Resumo das configurações suportadas por TrGridView.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: '2 Colunas (crossAxisCount: 2)',
                  description:
                      'Configuração padrão para vitrines de produtos e painéis de KPIs.',
                ),
                VariantItem(
                  name: '3 Colunas (crossAxisCount: 3)',
                  description:
                      'Densidade intermediária para atalhos de navegação e galerias.',
                ),
                VariantItem(
                  name: '4 Colunas (crossAxisCount: 4)',
                  description:
                      'Alta densidade recomendada para telas largas ou itens compactos.',
                ),
                VariantItem(
                  name: 'Espaçamento e Padding',
                  description:
                      'Controle independente via crossAxisSpacing, mainAxisSpacing e padding.',
                ),
                VariantItem(
                  name: 'Ordem Reversa (reverse: true)',
                  description:
                      'Inverte a ordem das linhas mantendo a animação de entrada escalonada.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _VariantTile extends StatelessWidget {
  const _VariantTile({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Container(
      padding: EdgeInsets.all(ds.spacing.sm),
      decoration: BoxDecoration(
        color: ds.colors.background,
        borderRadius: ds.borderRadius.sm,
        border: Border.all(color: ds.colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            title,
            style: ds.typography.labelLarge.copyWith(
              color: ds.colors.onSurface,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: ds.spacing.xxs),
          Text(
            subtitle,
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

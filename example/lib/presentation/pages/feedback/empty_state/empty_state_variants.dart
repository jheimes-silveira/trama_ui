import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrEmptyState].
class EmptyStateVariantsPage extends StatelessWidget {
  /// Creates an [EmptyStateVariantsPage].
  const EmptyStateVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrEmptyState — Variantes',
      description:
          'Variações de ícone contextual, título, descrição e presença ou '
          'ausência de ação secundária via TrEmptyState.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Ícones por Contexto',
            description:
                'Ícones semânticos ajudam o usuário a entender o tipo de '
                'conteúdo ausente.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  _VariantRow(
                    icon: TrIcons.fileText,
                    title: 'Nenhum documento encontrado',
                    description: 'Adicione seu primeiro documento para começar.',
                    ds: ds,
                  ),
                  SizedBox(height: ds.spacing.lg),
                  _VariantRow(
                    icon: TrIcons.account,
                    title: 'Nenhum cliente cadastrado',
                    description:
                        'Cadastre seu primeiro cliente para gerenciar suas informações.',
                    ds: ds,
                  ),
                  SizedBox(height: ds.spacing.lg),
                  _VariantRow(
                    icon: TrIcons.search,
                    title: 'Nenhum resultado',
                    description: 'Tente ajustar sua busca ou filtros.',
                    ds: ds,
                  ),
                  SizedBox(height: ds.spacing.lg),
                  _VariantRow(
                    icon: TrIcons.chartBar,
                    title: 'Lista vazia',
                    description: 'Não há itens para exibir no momento.',
                    ds: ds,
                  ),
                  SizedBox(height: ds.spacing.lg),
                  _VariantRow(
                    icon: TrIcons.parcel,
                    title: 'Sem produtos no catálogo',
                    description:
                        'Adicione produtos para começar a vender online.',
                    ds: ds,
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Com e Sem Ação',
            description:
                'Adicione TrButton quando houver próximo passo óbvio; omita a '
                'ação quando o vazio depender de processo externo.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Com ação (CTA)',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: ds.spacing.xs),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      TrEmptyState(
                        icon: TrIcons.parcel,
                        title: 'Sem produtos',
                        description:
                            'Adicione produtos ao seu catálogo.',
                      ),
                      SizedBox(height: ds.spacing.lg),
                      TrButton(
                        label: 'Adicionar produto',
                        variant: TrButtonVariant.primary,
                        onPressed: () {},
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.xl),
                  Text(
                    'Sem ação',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: ds.spacing.xs),
                  TrEmptyState(
                    icon: TrIcons.search,
                    title: 'Nenhum resultado',
                    description:
                        'Selecione outro período ou aguarde novas movimentações.',
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Recursos disponíveis na API do TrEmptyState.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'TrEmptyState(...)',
                  description:
                      'Ícone circular, título e descrição centralizados em branco.',
                ),
                VariantItem(
                  name: 'iconSize',
                  description: 'Tamanho do ícone (padrão 120).',
                ),
                VariantItem(
                  name: 'botão separado',
                  description:
                      'Ação opcional renderizada abaixo do TrEmptyState com onPressed.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _VariantRow extends StatelessWidget {
  const _VariantRow({
    required this.icon,
    required this.title,
    required this.description,
    required this.ds,
  });

  final TrIconData icon;
  final String title;
  final String description;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ds.spacing.lg),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.md,
      ),
      child: TrEmptyState(
        icon: icon,
        title: title,
        description: description,
      ),
    );
  }
}

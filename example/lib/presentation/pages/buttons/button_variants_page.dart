import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import '../../widgets/documentation_widgets.dart';

class ButtonVariantsPage extends StatelessWidget {
  const ButtonVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrButton - Variantes',
      description:
          'Botões com diferentes variantes visuais. Use primary para ação principal e secondary/outline/text para ações secundárias.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Variantes Principais',
            description: 'As 4 variantes de botão disponíveis.',
            child: Column(
              children: [
                Row(
                  children: [
                    TrButton(
                      label: 'Primary',
                      variant: TrButtonVariant.primary,
                      onPressed: () {},
                    ),
                    SizedBox(width: ds.spacing.md),
                    TrButton(
                      label: 'Secondary',
                      variant: TrButtonVariant.secondary,
                      onPressed: () {},
                    ),
                  ],
                ),
                SizedBox(height: ds.spacing.md),
                Row(
                  children: [
                    TrButton(
                      label: 'Outline',
                      variant: TrButtonVariant.outline,
                      onPressed: () {},
                    ),
                    SizedBox(width: ds.spacing.md),
                    TrButton(
                      label: 'Text',
                      variant: TrButtonVariant.text,
                      onPressed: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Com Ícone',
            description: 'Botões com ícone à esquerda ou à direita.',
            child: Column(
              children: [
                Row(
                  children: [
                    TrButton(
                      icon: TrIcon(
                        TrIcons.add,
                        size: 18,
                        color: ds.colors.onPrimary,
                      ),
                      label: 'Adicionar',
                      variant: TrButtonVariant.primary,
                      onPressed: () {},
                    ),
                    SizedBox(width: ds.spacing.md),
                    TrButton(
                      icon: TrIcon(
                        TrIcons.pencil,
                        size: 18,
                        color: ds.colors.onPrimary,
                      ),
                      label: 'Editar',
                      variant: TrButtonVariant.secondary,
                      onPressed: () {},
                    ),
                  ],
                ),
                SizedBox(height: ds.spacing.md),
                Row(
                  children: [
                    TrButton(
                      icon: TrIcon(
                        TrIcons.upload,
                        size: 18,
                        color: ds.colors.primary,
                      ),
                      label: 'Baixar',
                      variant: TrButtonVariant.outline,
                      onPressed: () {},
                    ),
                    SizedBox(width: ds.spacing.md),
                    TrButton(
                      icon: TrIcon(
                        TrIcons.arrowForward,
                        size: 18,
                        color: ds.colors.primary,
                      ),
                      label: 'Avançar',
                      variant: TrButtonVariant.text,
                      onPressed: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Apenas Ícone',
            description:
                'Botão com apenas ícone. Use label para acessibilidade.',
            child: Row(
              children: [
                TrButton(
                  icon: TrIcon(
                    TrIcons.add,
                    size: 18,
                    color: ds.colors.onPrimary,
                  ),
                  label: 'Adicionar',
                  variant: TrButtonVariant.primary,
                  onPressed: () {},
                ),
                SizedBox(width: ds.spacing.md),
                TrButton(
                  icon: TrIcon(
                    TrIcons.favorite,
                    size: 18,
                    color: ds.colors.onPrimary,
                  ),
                  label: 'Favoritar',
                  variant: TrButtonVariant.secondary,
                  onPressed: () {},
                ),
                SizedBox(width: ds.spacing.md),
                TrButton(
                  icon: TrIcon(
                    TrIcons.star,
                    size: 18,
                    color: ds.colors.primary,
                  ),
                  label: 'Avaliar',
                  variant: TrButtonVariant.outline,
                  onPressed: () {},
                ),
                SizedBox(width: ds.spacing.md),
                TrButton(
                  icon: TrIcon(
                    TrIcons.share,
                    size: 18,
                    color: ds.colors.primary,
                  ),
                  label: 'Compartilhar',
                  variant: TrButtonVariant.text,
                  onPressed: () {},
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Apenas Label',
            description: 'Botão de texto sem ícone.',
            child: Row(
              children: [
                TrButton(
                  label: 'Cancelar',
                  variant: TrButtonVariant.text,
                  onPressed: () {},
                ),
                SizedBox(width: ds.spacing.md),
                TrButton(
                  label: 'Confirmar',
                  variant: TrButtonVariant.primary,
                  onPressed: () {},
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Regras de Uso',
            description: 'Quando usar cada variante.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _UsageRule(
                  variant: 'Primary',
                  use:
                      'Uma ação principal por tela. Use para os CTAs mais importantes.',
                ),
                _UsageRule(
                  variant: 'Secondary',
                  use: 'Ações de mesma importância ou menos críticas.',
                ),
                _UsageRule(
                  variant: 'Outline',
                  use: 'Ações alternativas ou menos destacadas.',
                ),
                _UsageRule(
                  variant: 'Text',
                  use: 'Ações terciárias, links inline ou botões em cards.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Uso em Código',
            description: 'Exemplos de uso das variantes.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: const SelectableText(
                '// Primary (ação principal)\n'
                'TrButton(\n'
                '  label: "Salvar",\n'
                '  variant: TrButtonVariant.primary,\n'
                '  onPressed: () {},\n'
                ')\n\n'
                '// Secondary\n'
                'TrButton(\n'
                '  label: "Cancelar",\n'
                '  variant: TrButtonVariant.secondary,\n'
                '  onPressed: () {},\n'
                ')\n\n'
                '// Outline\n'
                'TrButton(\n'
                '  label: "Ver detalhes",\n'
                '  variant: TrButtonVariant.outline,\n'
                '  onPressed: () {},\n'
                ')\n\n'
                '// Text\n'
                'TrButton(\n'
                '  label: "Saiba mais",\n'
                '  variant: TrButtonVariant.text,\n'
                '  onPressed: () {},\n'
                ')',
                style: TextStyle(fontFamily: 'monospace'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _UsageRule extends StatelessWidget {
  final String variant;
  final String use;

  const _UsageRule({required this.variant, required this.use});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: ds.spacing.sm,
              vertical: ds.spacing.xxs,
            ),
            decoration: BoxDecoration(
              color: ds.colors.primaryContainer,
              borderRadius: ds.borderRadius.xs,
            ),
            child: Text(
              variant,
              style: ds.typography.labelSmall.copyWith(
                fontWeight: FontWeight.bold,
                color: ds.colors.onPrimaryContainer,
              ),
            ),
          ),
          SizedBox(width: ds.spacing.md),
          Expanded(child: Text(use, style: ds.typography.bodyMedium)),
        ],
      ),
    );
  }
}

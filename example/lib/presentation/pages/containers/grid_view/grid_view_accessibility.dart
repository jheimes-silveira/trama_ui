import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Accessibility documentation page for the TrGridView component.
class GridViewAccessibilityPage extends StatelessWidget {
  const GridViewAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return SingleChildScrollView(
      padding: EdgeInsets.all(ds.spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(ds),
          SizedBox(height: ds.spacing.xl),
          _buildSemanticStructure(ds),
          SizedBox(height: ds.spacing.xl),
          _buildKeyboardNavigation(ds),
          SizedBox(height: ds.spacing.xl),
          _buildScreenReader(ds),
          SizedBox(height: ds.spacing.xl),
          _buildMotionConsiderations(ds),
        ],
      ),
    );
  }

  Widget _buildHeader(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Acessibilidade',
          style: ds.typography.headlineMedium.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: ds.spacing.sm),
        Text(
          'O TrGridView foi construído com foco em acessibilidade, mas algumas considerações '
          'devem ser observadas ao implementar layouts em grade.',
          style: ds.typography.bodyLarge.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildSemanticStructure(TrTheme ds) {
    return ComponentSection(
      title: 'Estrutura Semântica',
      description:
          'Os itens da grade devem ter significado semântico adequado para tecnologias assistivas.',
      child: TrLayoutGrid(
        minColumnWidth: 300,
        children: [
          TrCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    TrIcon(TrIcons.checkCircle, color: ds.colors.success),
                    SizedBox(width: ds.spacing.sm),
                    Text(
                      'Conteúdo Semanticamente Significativo',
                      style: ds.typography.titleSmall.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: ds.spacing.sm),
                Text(
                  'Os itens da grade devem conter informações significativas que possam ser '
                  'compreendidas por leitores de tela, não apenas elementos decorativos.',
                  style: ds.typography.bodySmall.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          TrCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    TrIcon(TrIcons.checkCircle, color: ds.colors.success),
                    SizedBox(width: ds.spacing.sm),
                    Text(
                      'Rótulos Descritivos',
                      style: ds.typography.titleSmall.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: ds.spacing.sm),
                Text(
                  'Use semanticTextFraction ou accessibilityLabel em elementos interativos '
                  'para fornecer descrições claras.',
                  style: ds.typography.bodySmall.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKeyboardNavigation(TrTheme ds) {
    return ComponentSection(
      title: 'Navegação por Teclado',
      description:
          'Garanta que o conteúdo da grade possa ser navegado pelo teclado.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UsageRule(
            rule: 'Navegação com Tab',
            description:
                'Cada elemento interativo na grade deve ser alcançável pela tecla Tab.',
          ),
          SizedBox(height: ds.spacing.sm),
          UsageRule(
            rule: 'Teclas de Seta',
            description:
                'Considere implementar navegação pelas teclas de seta dentro da grade em conteúdos densos.',
          ),
          SizedBox(height: ds.spacing.sm),
          UsageRule(
            rule: 'Indicadores de Foco',
            description:
                'Garanta indicadores de foco visíveis nos elementos interativos. Use '
                'Focus ou TrFocusable para widgets personalizados.',
          ),
        ],
      ),
    );
  }

  Widget _buildScreenReader(TrTheme ds) {
    return ComponentSection(
      title: 'Suporte a Leitores de Tela',
      description:
          'Recomendações para tornar o conteúdo da grade acessível a usuários de leitores de tela.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TrCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Anúncios de Layout da Grade',
                  style: ds.typography.titleSmall.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: ds.spacing.sm),
                _buildBulletPoint(
                  ds,
                  'Leitores de tela podem anunciar a posição na grade como "linha X, coluna Y"',
                ),
                _buildBulletPoint(
                  ds,
                  'Garanta que a grade tenha um rótulo ou título adequado para fornecer contexto',
                ),
                _buildBulletPoint(
                  ds,
                  'Considere envolver a grade com um widget Semantics para anúncios personalizados',
                ),
              ],
            ),
          ),
          SizedBox(height: ds.spacing.md),
          TrCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Conteúdo dos Itens',
                  style: ds.typography.titleSmall.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: ds.spacing.sm),
                _buildBulletPoint(
                  ds,
                  'Cada item deve ter um conteúdo textual único e descritivo',
                ),
                _buildBulletPoint(
                  ds,
                  'Evite textos genéricos como "Item 1" como único conteúdo',
                ),
                _buildBulletPoint(
                  ds,
                  'Imagens devem possuir texto alternativo ou ser marcadas como decorativas',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMotionConsiderations(TrTheme ds) {
    return ComponentSection(
      title: 'Considerações sobre Movimento',
      description:
          'A animação escalonada de revelação deve respeitar as preferências do usuário.',
      child: TrLayoutGrid(
        minColumnWidth: 300,
        children: [
          TrCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    TrIcon(TrIcons.checkCircle, color: ds.colors.success),
                    SizedBox(width: ds.spacing.sm),
                    Text(
                      'Suporte a Movimento Reduzido',
                      style: ds.typography.titleSmall.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: ds.spacing.sm),
                Text(
                  'A animação é breve e sutil. Para maior conformidade, '
                  'considere verificar MediaQuery.disableAnimations e exibir os itens '
                  'imediatamente quando o usuário preferir movimento reduzido.',
                  style: ds.typography.bodySmall.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          TrCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    TrIcon(TrIcons.accessibility, color: ds.colors.primary),
                    SizedBox(width: ds.spacing.sm),
                    Text(
                      'Duração da Animação',
                      style: ds.typography.titleSmall.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: ds.spacing.sm),
                Text(
                  'A duração da animação escalonada cresce conforme a quantidade de itens '
                  '(280 ms + 40 ms por item, com máximo de ~1,5 s para 32 itens). Ela é '
                  'intencionalmente rápida para minimizar distrações.',
                  style: ds.typography.bodySmall.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBulletPoint(TrTheme ds, String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.xxs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('• ', style: const TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: Text(text, style: ds.typography.bodyMedium)),
        ],
      ),
    );
  }
}

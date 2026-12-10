import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Documentação de acessibilidade do TrChosen
class ChosenAccessibilityPage extends StatelessWidget {
  const ChosenAccessibilityPage({super.key});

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
          _buildWcagCompliance(ds),
          SizedBox(height: ds.spacing.xl),
          _buildKeyboardNavigation(ds),
          SizedBox(height: ds.spacing.xl),
          _buildScreenReader(ds),
          SizedBox(height: ds.spacing.xl),
          _buildBestPractices(ds),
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
          'O componente TrChosen foi projetado para ser totalmente acessível, '
          'em conformidade com WCAG 2.1 Nível AA, suportando navegação por teclado '
          'e leitores de tela.',
          style: ds.typography.bodyLarge.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildWcagCompliance(TrTheme ds) {
    return ComponentSection(
      title: 'Conformidade WCAG 2.1 Nível AA',
      description: 'O TrChosen atende aos seguintes critérios de sucesso:',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildComplianceItem(
            ds,
            '1.3.1 Info e Relacionamentos',
            'Estrutura semântica adequada com roles e estados ARIA.',
            true,
          ),
          _buildComplianceItem(
            ds,
            '1.4.3 Contraste (Mínimo)',
            'Relação de contraste de pelo menos 4.5:1 para texto.',
            true,
          ),
          _buildComplianceItem(
            ds,
            '1.4.11 Contraste de Não-Texto',
            'Bordas e elementos gráficos com contraste adequado.',
            true,
          ),
          _buildComplianceItem(
            ds,
            '2.1.1 Teclado',
            'Todas as funcionalidades são acessíveis via teclado.',
            true,
          ),
          _buildComplianceItem(
            ds,
            '2.1.2 Sem Armadilha de Teclado',
            'O foco pode ser movido para fora do componente.',
            true,
          ),
          _buildComplianceItem(
            ds,
            '2.4.3 Foco Navegável',
            'A ordem de foco é lógica e intuitiva.',
            true,
          ),
          _buildComplianceItem(
            ds,
            '2.4.7 Foco Visível',
            'Indicador de foco claro e visível.',
            true,
          ),
          _buildComplianceItem(
            ds,
            '2.4.11 Appearance of Focus',
            'Indicador de foco não removido por estilos CSS.',
            true,
          ),
          _buildComplianceItem(
            ds,
            '4.1.2 Nome, Papel, Valor',
            'Todos os elementos têm nomes, papéis e valores acessíveis.',
            true,
          ),
        ],
      ),
    );
  }

  Widget _buildComplianceItem(
    TrTheme ds,
    String criterion,
    String description,
    bool compliant,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TrIcon(
            compliant ? TrIcons.checkCircle : TrIcons.cancel,
            size: 18,
            color: compliant ? ds.colors.success : ds.colors.error,
          ),
          SizedBox(width: ds.spacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  criterion,
                  style: ds.typography.titleSmall.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  description,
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
      description: 'O TrChosen suporta navegação completa por teclado.',
      child: TrCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildKeyRow(ds, 'Tab', 'Move o foco para o campo ou sai dele'),
            Divider(color: ds.colors.outlineVariant),
            _buildKeyRow(ds, 'Enter / Space', 'Abre o dropdown quando focado'),
            Divider(color: ds.colors.outlineVariant),
            _buildKeyRow(
              ds,
              'Escape',
              'Fecha o dropdown e move o foco para o campo',
            ),
            Divider(color: ds.colors.outlineVariant),
            _buildKeyRow(
              ds,
              'Arrow Down',
              'Navega para próxima opção / Abre dropdown',
            ),
            Divider(color: ds.colors.outlineVariant),
            _buildKeyRow(ds, 'Arrow Up', 'Navega para opção anterior'),
            Divider(color: ds.colors.outlineVariant),
            _buildKeyRow(ds, 'Home', 'Vai para a primeira opção'),
            Divider(color: ds.colors.outlineVariant),
            _buildKeyRow(ds, 'End', 'Vai para a última opção'),
            Divider(color: ds.colors.outlineVariant),
            _buildKeyRow(
              ds,
              'Type',
              'Busca opções que começam com a letra digitada',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKeyRow(TrTheme ds, String key, String description) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.sm),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: ds.spacing.sm,
              vertical: ds.spacing.xxs,
            ),
            decoration: BoxDecoration(
              color: ds.colors.surfaceContainerHighest,
              borderRadius: ds.borderRadius.xs,
              border: Border.all(color: ds.colors.outline),
            ),
            child: Text(
              key,
              style: ds.typography.bodySmall.copyWith(
                fontFamily: 'monospace',
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(width: ds.spacing.md),
          Expanded(child: Text(description, style: ds.typography.bodyMedium)),
        ],
      ),
    );
  }

  Widget _buildScreenReader(TrTheme ds) {
    return ComponentSection(
      title: 'Leitores de Tela',
      description:
          'O TrChosen fornece labels e descrições para leitores de tela.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TrCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ARIA Roles e Estados',
                  style: ds.typography.titleSmall.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: ds.spacing.sm),
                _buildBulletPoint(ds, 'role="listbox" no campo principal'),
                _buildBulletPoint(ds, 'role="option" em cada opção'),
                _buildBulletPoint(ds, 'aria-selected para opções selecionadas'),
                _buildBulletPoint(ds, 'aria-expanded para estado do dropdown'),
                _buildBulletPoint(
                  ds,
                  'aria-disabled para opções desabilitadas',
                ),
                _buildBulletPoint(ds, 'aria-live para anúncios dinâmicos'),
              ],
            ),
          ),
          SizedBox(height: ds.spacing.md),
          TrCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Anúncios de Estado',
                  style: ds.typography.titleSmall.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: ds.spacing.sm),
                _buildBulletPoint(ds, 'Número de opções disponíveis'),
                _buildBulletPoint(ds, 'Opção atual selecionada'),
                _buildBulletPoint(ds, 'Estado do dropdown (aberto/fechado)'),
                _buildBulletPoint(
                  ds,
                  'Mensagem quando busca não encontra resultados',
                ),
                _buildBulletPoint(ds, 'Limite de selections atingido'),
              ],
            ),
          ),
          SizedBox(height: ds.spacing.md),
          TrCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Touch Targets',
                  style: ds.typography.titleSmall.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: ds.spacing.sm),
                _buildBulletPoint(
                  ds,
                  'Mínimo de 44x44px para todas as áreas clicáveis',
                ),
                _buildBulletPoint(ds, 'Espaçamento adequado entre opções'),
                _buildBulletPoint(
                  ds,
                  'Área de toque do chip de seleção removível',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBestPractices(TrTheme ds) {
    return ComponentSection(
      title: 'Boas Práticas',
      description: 'Recomendações para garantir acessibilidade.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPracticeItem(
            ds,
            'Use Placeholder Descritivo',
            'O placeholder deve indicar claramente o que é esperado. '
                'Exemplo: "Selecione um país..." é melhor que "Selecione..."',
          ),
          _buildPracticeItem(
            ds,
            'Mantenha Labels Visíveis',
            'Não use apenas placeholder como rótulo. '
                'O label deve estar sempre visível acima do campo.',
          ),
          _buildPracticeItem(
            ds,
            'Forneça Contexto',
            'Se o campo for obrigatório, indique isso visualmente e no label.',
          ),
          _buildPracticeItem(
            ds,
            'Teste com Leitores de Tela',
            'Sempre teste o componente com JAWS, NVDA ou VoiceOver.',
          ),
          _buildPracticeItem(
            ds,
            'Verifique Contraste',
            'Certifique-se de que o texto tem contraste suficiente (4.5:1 mínimo).',
          ),
          _buildPracticeItem(
            ds,
            'Limite de Seleções',
            'Quando usar maxSelectedOptions, informe o usuário sobre o limite.',
          ),
          _buildPracticeItem(
            ds,
            'Texto de Busca',
            'Personalize noResultsText para melhor experiência do usuário.',
          ),
        ],
      ),
    );
  }

  Widget _buildPracticeItem(TrTheme ds, String title, String description) {
    return Padding(
      padding: EdgeInsets.only(bottom: ds.spacing.md),
      child: TrCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: ds.typography.titleSmall.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: ds.spacing.xs),
            Text(
              description,
              style: ds.typography.bodyMedium.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBulletPoint(TrTheme ds, String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.xxs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('• ', style: TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: Text(text, style: ds.typography.bodyMedium)),
        ],
      ),
    );
  }
}

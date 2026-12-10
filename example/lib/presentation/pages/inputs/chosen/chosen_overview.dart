import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

/// Documentação completa do componente TrChosen
///
/// Esta página apresenta uma visão geral completa de como utilizar
/// o componente TrChosen de forma eficiente e acessível.
///
/// ## URLs de Referência
/// - Visão Geral: ds/components/chosen?tab=overview
/// - Single Select: ds/components/chosen?tab=single
/// - Multiple Select: ds/components/chosen?tab=multiple
/// - Grupos: ds/components/chosen?tab=groups
/// - Código: ds/components/chosen?tab=code
/// - Acessibilidade: ds/components/chosen?tab=accessibility
class ChosenOverviewPage extends StatelessWidget {
  const ChosenOverviewPage({super.key});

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
          _buildDefinition(ds),
          SizedBox(height: ds.spacing.xl),
          _buildAnatomy(ds),
          SizedBox(height: ds.spacing.xl),
          _buildVariants(ds),
          SizedBox(height: ds.spacing.xl),
          _buildStates(ds),
          SizedBox(height: ds.spacing.xl),
          _buildCorrectUsage(ds),
          SizedBox(height: ds.spacing.xl),
          _buildIncorrectUsage(ds),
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
          'TrChosen (Select Avançado)',
          style: ds.typography.headlineMedium.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: ds.spacing.sm),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: ds.spacing.md,
            vertical: ds.spacing.xs,
          ),
          decoration: BoxDecoration(
            color: ds.colors.primaryContainer,
            borderRadius: ds.borderRadius.sm,
          ),
          child: Text(
            'Componente',
            style: ds.typography.labelMedium.copyWith(
              color: ds.colors.onPrimaryContainer,
            ),
          ),
        ),
        SizedBox(height: ds.spacing.md),
        Text(
          'Selectbox avançado com busca, múltiplas Seleções, grupos e mais. '
          'Inspirado no Chosen.js do Harvest, oferece uma experiência rica '
          'para seleção de opções em formulários.',
          style: ds.typography.bodyLarge.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildDefinition(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Definição'),
        SizedBox(height: ds.spacing.md),
        Text(
          'O TrChosen é um componente de seleção avançado que permite aos usuários '
          'escolher uma ou múltiplas opções de uma lista suspensa com busca integrada. '
          'É ideal para listas longas onde a navegação manual seria lenta ou tediosa.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrLayoutGrid(
          minColumnWidth: 250,
          children: [
            TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Quando usar',
                    style: ds.typography.titleSmall.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: ds.spacing.sm),
                  _buildBulletPoint(ds, 'Listas com mais de 10 opções'),
                  _buildBulletPoint(ds, 'Quando busca/filtro é necessário'),
                  _buildBulletPoint(
                    ds,
                    'Seleção de países, categorias ou tags',
                  ),
                  _buildBulletPoint(ds, 'Formulários com múltiplas selections'),
                ],
              ),
            ),
            TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Quando NÃO usar',
                    style: ds.typography.titleSmall.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: ds.spacing.sm),
                  _buildBulletPoint(
                    ds,
                    'Poucas opções fixas (use Radio ou Checkbox)',
                  ),
                  _buildBulletPoint(
                    ds,
                    'Quando há hierarquia complexa (use TreeSelect)',
                  ),
                  _buildBulletPoint(ds, 'Seleção de datas (use DatePicker)'),
                  _buildBulletPoint(
                    ds,
                    'Entrada de texto livre (use TrTextField)',
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAnatomy(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Anatomia'),
        SizedBox(height: ds.spacing.md),
        Text(
          'O componente TrChosen é composto por diferentes partes que trabalham juntas '
          'para proporcionar uma experiência de usuário intuitiva e acessível.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildAnatomyPart(
                ds,
                '1. Campo de Seleção',
                'Área clicável que exibe o valor ou placeholder selecionado.',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildAnatomyPart(
                ds,
                '2. Dropdown',
                'Lista suspensa com opções filtráveis.',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildAnatomyPart(
                ds,
                '3. Campo de Busca',
                'Input para filtrar opções em listas longas.',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildAnatomyPart(
                ds,
                '4. Tags de Seleção',
                'Para múltiplas selections, exibe tags selecionadas.',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildAnatomyPart(
                ds,
                '5. Botão Limpar',
                'Botão X para limpar a seleção (quando allowClear é true).',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildAnatomyPart(
                ds,
                '6. Grupo de Opções',
                'Cabeçalhos que agrupam opções relacionadas.',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAnatomyPart(TrTheme ds, String title, String description) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: ds.typography.titleSmall.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: ds.spacing.xxs),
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

  Widget _buildVariants(TrTheme ds) {
    final variants = [
      _buildVariantCard(
        ds,
        'Single Select',
        'Permite selecionar apenas uma opção da lista.',
        'TrChosenSingle<T>(...)',
      ),
      _buildVariantCard(
        ds,
        'Multiple Select',
        'Permite selecionar múltiplas opções com tags.',
        'TrChosenMultiple<T>(...)',
      ),
      _buildVariantCard(
        ds,
        'Com Grupos',
        'Opções organizadas em grupos com cabeçalhos.',
        'TrChosenOption(children: [...])',
      ),
      _buildVariantCard(
        ds,
        'Com Busca',
        'Campo de busca para filtrar opções.',
        'allowSearch: true',
      ),
      _buildVariantCard(
        ds,
        'Com Limpeza',
        'Botão para limpar seleção.',
        'allowClear: true',
      ),
      _buildVariantCard(
        ds,
        'Com Limite',
        'Limita número de selections.',
        'maxSelectedOptions: 3',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Variantes'),
        SizedBox(height: ds.spacing.md),
        Text(
          'O componente TrChosen oferece diferentes variantes para atender diversas necessidades.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrLayoutGrid(minColumnWidth: 200, children: variants),
      ],
    );
  }

  Widget _buildVariantCard(
    TrTheme ds,
    String title,
    String description,
    String code,
  ) {
    return TrCard(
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
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
          SizedBox(height: ds.spacing.sm),
          Container(
            padding: EdgeInsets.all(ds.spacing.sm),
            decoration: BoxDecoration(
              color: ds.colors.surfaceContainerHighest,
              borderRadius: ds.borderRadius.xs,
            ),
            child: Text(
              code,
              style: ds.typography.bodySmall.copyWith(
                fontFamily: 'monospace',
                color: ds.colors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStates(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Estados'),
        SizedBox(height: ds.spacing.md),
        Text(
          'O componente TrChosen pode apresentar diferentes estados visuais que comunicam '
          'ao usuário o status atual do campo.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        _buildStateRow(
          ds,
          'Enabled (Habilitado)',
          'Estado padrão para seleção de opções.',
          ds.colors.success,
          true,
        ),
        _buildStateRow(
          ds,
          'Focused (Focado)',
          'Campo ativo aguardando seleção.',
          ds.colors.primary,
          true,
        ),
        _buildStateRow(
          ds,
          'Open (Aberto)',
          'Dropdown expandido com opções.',
          ds.colors.primary,
          true,
        ),
        _buildStateRow(
          ds,
          'Filled (Preenchido)',
          'Campo com valor(es) selecionado(s).',
          ds.colors.onSurface,
          true,
        ),
        _buildStateRow(
          ds,
          'Disabled (Desabilitado)',
          'Campo não interagível (opacidade reduzida).',
          ds.colors.onSurfaceVariant,
          false,
        ),
        _buildStateRow(
          ds,
          'Error (Erro)',
          'Seleção inválida com mensagem.',
          ds.colors.error,
          true,
        ),
      ],
    );
  }

  Widget _buildStateRow(
    TrTheme ds,
    String title,
    String description,
    Color indicatorColor,
    bool interactive,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.xs),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: indicatorColor,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: ds.spacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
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

  Widget _buildCorrectUsage(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Como Usar Corretamente'),
        SizedBox(height: ds.spacing.md),
        Container(
          padding: EdgeInsets.all(ds.spacing.md),
          decoration: BoxDecoration(
            color: ds.colors.successContainer.withValues(alpha: 0.3),
            borderRadius: ds.borderRadius.sm,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  TrIcon(TrIcons.checkCircle, color: ds.colors.success),
                  SizedBox(width: ds.spacing.sm),
                  Expanded(
                    child: Text(
                      'Práticas Recomendadas',
                      style: ds.typography.titleSmall.copyWith(
                        fontWeight: FontWeight.bold,
                        color: ds.colors.success,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: ds.spacing.md),
              _buildCorrectItem(ds, 'Use para listas com mais de 5 opções'),
              _buildCorrectItem(ds, 'Forneça placeholder descritivo'),
              _buildCorrectItem(
                ds,
                'Agrupe opções relacionadas com TrChosenOption(children:)',
              ),
              _buildCorrectItem(
                ds,
                'Use maxSelectedOptions para limitar selections',
              ),
              _buildCorrectItem(
                ds,
                'Configure disableSearchThreshold para listas curtas',
              ),
              _buildCorrectItem(ds, 'Habilite allowClear quando apropriado'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCorrectItem(TrTheme ds, String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.xxs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '✓ ',
            style: TextStyle(
              color: ds.colors.success,
              fontWeight: FontWeight.bold,
            ),
          ),
          Expanded(child: Text(text, style: ds.typography.bodyMedium)),
        ],
      ),
    );
  }

  Widget _buildIncorrectUsage(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Como Não Usar'),
        SizedBox(height: ds.spacing.md),
        Container(
          padding: EdgeInsets.all(ds.spacing.md),
          decoration: BoxDecoration(
            color: ds.colors.errorContainer.withValues(alpha: 0.3),
            borderRadius: ds.borderRadius.sm,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  TrIcon(TrIcons.cancel, color: ds.colors.error),
                  SizedBox(width: ds.spacing.sm),
                  Text(
                    'Práticas a Evitar',
                    style: ds.typography.titleSmall.copyWith(
                      fontWeight: FontWeight.bold,
                      color: ds.colors.error,
                    ),
                  ),
                ],
              ),
              SizedBox(height: ds.spacing.md),
              _buildIncorrectItem(
                ds,
                'Não use para listas muito pequenas (2-3 itens)',
              ),
              _buildIncorrectItem(ds, 'Não omita placeholder descritivo'),
              _buildIncorrectItem(
                ds,
                'Não use maxSelectedOptions excessivamente baixo',
              ),
              _buildIncorrectItem(
                ds,
                'Não desabilite busca em listas com mais de 20 itens',
              ),
              _buildIncorrectItem(
                ds,
                'Não use placeholder como substituto de label',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildIncorrectItem(TrTheme ds, String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.xxs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '✗ ',
            style: TextStyle(
              color: ds.colors.error,
              fontWeight: FontWeight.bold,
            ),
          ),
          Expanded(child: Text(text, style: ds.typography.bodyMedium)),
        ],
      ),
    );
  }

  Widget _buildBestPractices(TrTheme ds) {
    final practices = [
      _buildBestPracticeCard(
        ds,
        '1. Placeholder Descritivo',
        'Use placeholders claros que indiquem o que é esperado. '
            'Evite ambiguidade.',
        'Exemplo: "Selecione um país..." é melhor que "Selecione..."',
      ),
      _buildBestPracticeCard(
        ds,
        '2. Grupos de Opções',
        'Agrupe opções relacionadas para facilitar a navegação. '
            'Use TrChosenOption com children para criar grupos.',
        'Exemplo: NFC East, NFC North como grupos de times',
      ),
      _buildBestPracticeCard(
        ds,
        '3. Busca Inteligente',
        'Configure disableSearchThreshold adequadamente. '
            'Ocultar busca em listas curtas melhora a UX.',
        'Exemplo: disableSearchThreshold: 10',
      ),
      _buildBestPracticeCard(
        ds,
        '4. Limite de Seleções',
        'Use maxSelectedOptions para evitar selections excessivas. '
            'Informe o usuário sobre o limite.',
        'Exemplo: maxSelectedOptions: 3',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Boas Práticas de Utilização'),
        SizedBox(height: ds.spacing.md),
        Text(
          'As seguintes práticas foram analisadas e recomendadas com base em UX research '
          'e diretrizes de acessibilidade.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrLayoutGrid(minColumnWidth: 280, children: practices),
      ],
    );
  }

  Widget _buildBestPracticeCard(
    TrTheme ds,
    String title,
    String description,
    String example,
  ) {
    return TrCard(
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
          Text(description, style: ds.typography.bodyMedium),
          SizedBox(height: ds.spacing.sm),
          Container(
            padding: EdgeInsets.all(ds.spacing.sm),
            decoration: BoxDecoration(
              color: ds.colors.primaryContainer.withValues(alpha: 0.3),
              borderRadius: ds.borderRadius.xs,
              border: Border.all(
                color: ds.colors.primary.withValues(alpha: 0.3),
              ),
            ),
            child: Row(
              children: [
                TrIcon(TrIcons.lightbulb, size: 16, color: ds.colors.primary),
                SizedBox(width: ds.spacing.sm),
                Expanded(
                  child: Text(
                    example,
                    style: ds.typography.bodySmall.copyWith(
                      fontStyle: FontStyle.italic,
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(TrTheme ds, String title) {
    return Text(
      title,
      style: ds.typography.titleLarge.copyWith(fontWeight: FontWeight.bold),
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

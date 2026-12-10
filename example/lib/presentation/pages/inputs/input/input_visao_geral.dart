import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

/// Documentação completa do componente Input (TrTextField)
///
/// Esta página apresenta uma visão geral completa de como utilizar
/// o componente TrTextField de forma eficiente e acessível.
///
/// ## URLs de Referência
/// - Visão Geral: ds/components/input?tab=visao-geral
/// - Código: ds/components/input?tab=codigos
/// - Acessibilidade: ds/components/input?tab=acessibilidade
/// - Storybook: ds/components/input?tab=storybook
class InputVisaoGeralPage extends StatelessWidget {
  const InputVisaoGeralPage({super.key});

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
          _buildDefinicao(ds),
          SizedBox(height: ds.spacing.xl),
          _buildAnatomia(ds),
          SizedBox(height: ds.spacing.xl),
          _buildVariantes(ds),
          SizedBox(height: ds.spacing.xl),
          _buildEstados(ds),
          SizedBox(height: ds.spacing.xl),
          _buildUsoCorreto(ds),
          SizedBox(height: ds.spacing.xl),
          _buildUsoIncorreto(ds),
          SizedBox(height: ds.spacing.xl),
          _buildBoasPraticas(ds),
          SizedBox(height: ds.spacing.xl),
          _buildCombinacoes(ds),
        ],
      ),
    );
  }

  Widget _buildHeader(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Input (Campo de Texto)',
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
          'O componente Input permite que usuários insiram e editem textos em formulários e interfaces. '
          'É um dos elementos fundamentais de interação em qualquer aplicação, utilizado para coletar '
          'dados como nomes, e-mails, senhas e outros tipos de informação.',
          style: ds.typography.bodyLarge.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildDefinicao(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Definição'),
        SizedBox(height: ds.spacing.md),
        Text(
          'O campo de entrada de texto (Input) é um elemento de interface que permite aos usuários '
          'inserir e editar textos. Ele é essencial para a coleta de dados em formulários, buscas, '
          'e outras interações que requerem entrada de texto livre.',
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
                  _buildBulletPoint(
                    ds,
                    'Quando precisa coletar informações do usuário',
                  ),
                  _buildBulletPoint(
                    ds,
                    'Em formulários de cadastro, login e contato',
                  ),
                  _buildBulletPoint(ds, 'Para campos de busca e filtragem'),
                  _buildBulletPoint(
                    ds,
                    'Para entrada de dados sensíveis como senhas',
                  ),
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
                    'Para seleção de opções únicas ou múltiplas (use Chosen)',
                  ),
                  _buildBulletPoint(
                    ds,
                    'Para entrada de datas (use seletor de data)',
                  ),
                  _buildBulletPoint(
                    ds,
                    'Para entrada de números com formatação específica',
                  ),
                  _buildBulletPoint(
                    ds,
                    'Quando há poucas opções fixas disponíveis',
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAnatomia(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Anatomia'),
        SizedBox(height: ds.spacing.md),
        Text(
          'O componente Input é composto por diferentes partes que trabalham juntas '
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
                '1. Rótulo (Label)',
                'Identifica o propósito do campo de forma clara e curta.',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildAnatomyPart(
                ds,
                '2. Campo de Entrada',
                'Área onde o usuário digita o texto.',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildAnatomyPart(
                ds,
                '3. Placeholder',
                'Texto de exemplo que desaparece ao começar a digitar.',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildAnatomyPart(
                ds,
                '4. Ícone Opcional',
                'Ícones à esquerda (pesquisa) ou à direita (ação).',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildAnatomyPart(
                ds,
                '5. Texto de Ajuda',
                'Instruções adicionais abaixo do campo.',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildAnatomyPart(
                ds,
                '6. Mensagem de Erro',
                'Indica quando o valor inserido é inválido.',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildAnatomyPart(
                ds,
                '7. Contador de Caracteres',
                'Mostra o número de caracteres utilizados/permitidos.',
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

  Widget _buildVariantes(TrTheme ds) {
    final variants = [
      _buildVariantCard(
        ds,
        'Texto Padrão',
        'Campo de entrada para texto genérico. Use para coletar informações gerais.',
        'TrTextField(controller: _controller)',
      ),
      _buildVariantCard(
        ds,
        'CPF',
        'Campo com formatação automática para CPF (000.000.000-00).',
        'TrTextField.cpf(controller: _controller)',
      ),
      _buildVariantCard(
        ds,
        'Telefone',
        'Campo com formatação automática para telefone brasileiro.',
        'TrTextField.phone(controller: _controller)',
      ),
      _buildVariantCard(
        ds,
        'E-mail',
        'Campo otimizado para entrada de endereços de e-mail.',
        'TrTextField.email(controller: _controller)',
      ),
      _buildVariantCard(
        ds,
        'CPF ou CNPJ',
        'Campo com formatação automática para CPF ou CNPJ.',
        'TrTextField.cpfOrCnpj(controller: _controller)',
      ),
      _buildVariantCard(
        ds,
        'Senha',
        'Campo com texto oculto e toggle de visibilidade.',
        'TrTextField.password(controller: _controller)',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Variantes'),
        SizedBox(height: ds.spacing.md),
        Text(
          'O componente Input oferece diferentes variantes para atender diversas necessidades de entrada de dados.',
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

  Widget _buildEstados(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Estados'),
        SizedBox(height: ds.spacing.md),
        Text(
          'O componente Input pode apresentar diferentes estados visuais que comunicam '
          'ao usuário o status atual do campo.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        _buildStateRow(
          ds,
          'Enabled (Habilitado)',
          'Estado padrão para entrada de dados.',
          ds.colors.success,
          true,
        ),
        _buildStateRow(
          ds,
          'Focused (Focado)',
          'Campo ativo aguardando entrada.',
          ds.colors.primary,
          true,
        ),
        _buildStateRow(
          ds,
          'Filled (Preenchido)',
          'Campo com valor inserido.',
          ds.colors.onSurface,
          true,
        ),
        _buildStateRow(
          ds,
          'Disabled (Desabilitado)',
          'Campo não editável (opacidade reduzida).',
          ds.colors.onSurfaceVariant,
          false,
        ),
        _buildStateRow(
          ds,
          'Error (Erro)',
          'Valor inválido com mensagem.',
          ds.colors.error,
          true,
        ),
        _buildStateRow(
          ds,
          'Read Only (Somente Leitura)',
          'Campo não editável mas visível.',
          ds.colors.onSurfaceVariant,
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

  Widget _buildUsoCorreto(TrTheme ds) {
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
              _buildCorrectItem(ds, 'Use rótulos claros e descritivos'),
              _buildCorrectItem(ds, 'Forneça texto de ajuda quando necessário'),
              _buildCorrectItem(
                ds,
                'Mantenha o campo proporcional ao conteúdo esperado',
              ),
              _buildCorrectItem(
                ds,
                'Posicione rótulos acima ou à esquerda do campo',
              ),
              _buildCorrectItem(
                ds,
                'Use máscaras apropriadas para dados formatados',
              ),
              _buildCorrectItem(
                ds,
                'Valide entrada em tempo real quando apropriado',
              ),
              _buildCorrectItem(
                ds,
                'Mantenha foco no campo após erro de validação',
              ),
              _buildCorrectItem(
                ds,
                'Forneça feedback visual imediato ao digitar',
              ),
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

  Widget _buildUsoIncorreto(TrTheme ds) {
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
                'Não use rótulos vagos como "Digite aqui"',
              ),
              _buildIncorrectItem(ds, 'Não omita rótulos em campos isolados'),
              _buildIncorrectItem(
                ds,
                'Não use campos muito longos para poucos caracteres',
              ),
              _buildIncorrectItem(ds, 'Não exiba mensagens de erro genéricas'),
              _buildIncorrectItem(
                ds,
                'Não force validação prematura antes do blur',
              ),
              _buildIncorrectItem(
                ds,
                'Não use placeholder como substituto de rótulo',
              ),
              _buildIncorrectItem(ds, 'Não desabilite validação de segurança'),
              _buildIncorrectItem(
                ds,
                'Não esqueça de configurar autofocus adequadamente',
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

  Widget _buildBoasPraticas(TrTheme ds) {
    final practices = [
      _buildBestPracticeCard(
        ds,
        '1. Rótulos Descritivos',
        'Use rótulos claros que indiquem exatamente o que é esperado. '
            'Evite ambiguidade e certifique-se de que o usuário sabe o que inserir.',
        'Exemplo: "CPF" é melhor que "Número de documento"',
      ),
      _buildBestPracticeCard(
        ds,
        '2. Texto de Ajuda Contextual',
        'Forneça instruções adicionais quando o campo tiver requisitos específicos. '
            'O texto de ajuda deve complementar, não repetir, o rótulo.',
        'Exemplo: "Formato: 000.000.000-00" para CPF',
      ),
      _buildBestPracticeCard(
        ds,
        '3. Validação em Tempo Real',
        'Valide a entrada conforme o usuário digita, mas de forma não intrusiva. '
            'Destaque erros apenas quando o campo perder o foco ou o formulário for enviado.',
        'Exemplo: Formatar CPF automaticamente enquanto digita',
      ),
      _buildBestPracticeCard(
        ds,
        '4. Ordem Lógica de Tabulação',
        'Garanta que a ordem de navegação pelo teclado (Tab) siga uma sequência lógica. '
            'Agrupe campos relacionados e siga o fluxo natural de preenchimento.',
        'Exemplo: Nome → E-mail → Telefone → Endereço',
      ),
      _buildBestPracticeCard(
        ds,
        '5. Tamanho Adequado',
        'O tamanho do campo deve ser proporcional ao conteúdo esperado. '
            'Use maxLength para limitar entrada quando necessário.',
        'Exemplo: Campo de CEP não precisa de 500px de largura',
      ),
      _buildBestPracticeCard(
        ds,
        '6. Feedback Visual de Ações',
        'Indique claramente quando uma ação foi realizada com sucesso. '
            'Use ícones e cores para comunicar o estado do campo.',
        'Exemplo: Ícone de check quando e-mail é válido',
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

  Widget _buildCombinacoes(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Combinações Comuns'),
        SizedBox(height: ds.spacing.md),
        Text(
          'O componente Input pode ser combinado com outros componentes para criar '
          'experiências de usuário mais ricas.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildCombinationItem(
                ds,
                'Input + Chosen',
                'Use ChosenSingle/ChosenMultiple para campos de seleção.',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildCombinationItem(
                ds,
                'Input + Button',
                'Combine com TrButton para ações de busca ou envio.',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildCombinationItem(
                ds,
                'Input + IconButton',
                'Adicione ícones funcionais (limpar, buscar, etc).',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildCombinationItem(
                ds,
                'Input + Form',
                'Use com TrForm para validação centralizada.',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCombinationItem(TrTheme ds, String title, String description) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TrIcon(TrIcons.link, size: 16, color: ds.colors.primary),
          SizedBox(width: ds.spacing.sm),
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

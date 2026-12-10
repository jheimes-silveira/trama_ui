import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

/// Documentação de acessibilidade do componente Input (TrTextField)
///
/// Esta página apresenta as diretrizes de acessibilidade para garantir
/// que o componente TrTextField seja utilizável por todos os usuários.
///
/// ## URLs de Referência
/// - Visão Geral: ds/components/input?tab=visao-geral
/// - Código: ds/components/input?tab=codigos
/// - Acessibilidade: ds/components/input?tab=acessibilidade
/// - Storybook: ds/components/input?tab=storybook
class InputAcessibilidadePage extends StatelessWidget {
  const InputAcessibilidadePage({super.key});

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
          _buildOverview(ds),
          SizedBox(height: ds.spacing.xl),
          _buildKeyboardNavigation(ds),
          SizedBox(height: ds.spacing.xl),
          _buildScreenReader(ds),
          SizedBox(height: ds.spacing.xl),
          _buildVisualRequirements(ds),
          SizedBox(height: ds.spacing.xl),
          _buildMotionAccessibility(ds),
          SizedBox(height: ds.spacing.xl),
          _buildChecklist(ds),
          SizedBox(height: ds.spacing.xl),
          _buildReferences(ds),
        ],
      ),
    );
  }

  Widget _buildHeader(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            TrIcon(TrIcons.accessibility, size: 32, color: ds.colors.primary),
            SizedBox(width: ds.spacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Acessibilidade',
                    style: ds.typography.headlineMedium.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Diretrizes para garantir acesso universal',
                    style: ds.typography.bodyMedium.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        Container(
          padding: EdgeInsets.all(ds.spacing.md),
          decoration: BoxDecoration(
            color: ds.colors.primaryContainer.withValues(alpha: 0.5),
            borderRadius: ds.borderRadius.sm,
          ),
          child: Row(
            children: [
              TrIcon(TrIcons.info, size: 20, color: ds.colors.primary),
              SizedBox(width: ds.spacing.sm),
              Expanded(
                child: Text(
                  'O componente TrTextField foi projetado para atender às diretrizes '
                  'WCAG 2.1 nível AA e às melhores práticas de acessibilidade.',
                  style: ds.typography.bodyMedium.copyWith(
                    color: ds.colors.onPrimaryContainer,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOverview(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Visão Geral'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Acessibilidade em campos de entrada é fundamental para garantir que todos os '
          'usuários, incluindo aqueles que usam tecnologias assistivas, possam interagir '
          'efetivamente com sua aplicação.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Princípios WCAG Aplicados',
                style: ds.typography.titleSmall.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: ds.spacing.md),
              _buildWcagItem(
                ds,
                'Perceptível',
                'Informações e componentes de interface devem ser apresentáveis de maneiras que os usuários possam perceber.',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildWcagItem(
                ds,
                'Operável',
                'Componentes de interface e navegação devem ser operáveis.',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildWcagItem(
                ds,
                'Compreensível',
                'Informações e a operação da interface devem ser compreensíveis.',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildWcagItem(
                ds,
                'Robusto',
                'Conteúdo deve ser robusto o suficiente para ser interpretado por uma grande variedade de agentes de usuário, incluindo tecnologias assistivas.',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildWcagItem(TrTheme ds, String title, String description) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ds.spacing.sm,
                  vertical: ds.spacing.xxs,
                ),
                decoration: BoxDecoration(
                  color: ds.colors.primary,
                  borderRadius: ds.borderRadius.xs,
                ),
                child: Text(
                  title,
                  style: ds.typography.labelSmall.copyWith(
                    color: ds.colors.onPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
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
    );
  }

  Widget _buildKeyboardNavigation(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Navegação por Teclado'),
        SizedBox(height: ds.spacing.md),
        Text(
          'O componente deve ser totalmente operável via teclado para usuários que '
          'não podem usar mouse ou dispositivos apontadores.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Atalhos e Comportamentos',
                style: ds.typography.titleSmall.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: ds.spacing.md),
              _buildKeyboardItem(
                ds,
                'Tab',
                'Move o foco para o próximo campo de entrada.',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildKeyboardItem(
                ds,
                'Shift + Tab',
                'Move o foco para o campo anterior.',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildKeyboardItem(
                ds,
                'Enter',
                'Ativa ações associadas ao campo (envio do formulário).',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildKeyboardItem(
                ds,
                'Escape',
                'Cancela edição e restaura valor anterior.',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildKeyboardItem(
                ds,
                'Space/Enter',
                'Ativa dropdown de sugestões quando aplicável.',
              ),
            ],
          ),
        ),
        SizedBox(height: ds.spacing.md),
        Container(
          padding: EdgeInsets.all(ds.spacing.md),
          decoration: BoxDecoration(
            color: ds.colors.warningContainer.withValues(alpha: 0.3),
            borderRadius: ds.borderRadius.sm,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  TrIcon(TrIcons.warning, size: 20, color: ds.colors.warning),
                  SizedBox(width: ds.spacing.sm),
                  Text(
                    'Importante',
                    style: ds.typography.titleSmall.copyWith(
                      fontWeight: FontWeight.bold,
                      color: ds.colors.warning,
                    ),
                  ),
                ],
              ),
              SizedBox(height: ds.spacing.sm),
              Text(
                'A ordem de tabulação deve seguir uma sequência lógica que reflita '
                'o fluxo natural de preenchimento do formulário. Use a propriedade '
                '`autofocus` com moderação para evitar confusão.',
                style: ds.typography.bodyMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildKeyboardItem(TrTheme ds, String key, String description) {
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
              color: ds.colors.surfaceContainerHighest,
              borderRadius: ds.borderRadius.xs,
              border: Border.all(color: ds.colors.outline),
            ),
            child: Text(
              key,
              style: ds.typography.labelSmall.copyWith(
                fontFamily: 'monospace',
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(width: ds.spacing.md),
          Expanded(child: Text(description, style: ds.typography.bodySmall)),
        ],
      ),
    );
  }

  Widget _buildScreenReader(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Compatibilidade com Leitores de Tela'),
        SizedBox(height: ds.spacing.md),
        Text(
          'O componente deve fornecer informações claras e descritivas para '
          'usuários de leitores de tela.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Requisitos de Acessibilidade Semântica',
                style: ds.typography.titleSmall.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: ds.spacing.md),
              _buildSemanticItem(
                ds,
                'Rótulo Descriptive',
                'Use labelText que descreva claramente o propósito do campo.',
              ),
              _buildSemanticItem(
                ds,
                'Estado do Campo',
                'Informe quando o campo está vazio, preenchido, com erro ou desabilitado.',
              ),
              _buildSemanticItem(
                ds,
                'Texto de Ajuda',
                'Forneça instruções adicionais via helperText.',
              ),
              _buildSemanticItem(
                ds,
                'Mensagens de Erro',
                'Use errorText para comunicar erros de forma clara e acionável.',
              ),
              _buildSemanticItem(
                ds,
                'Formato Esperado',
                'Indique o formato esperado quando aplicável (ex: "CPF: 000.000.000-00").',
              ),
            ],
          ),
        ),
        SizedBox(height: ds.spacing.md),
        _buildCodeBlock(ds, '''
// Exemplo de código acessível
TrTextField(
  controller: _cpfController,
  decoration: InputDecoration(
    labelText: 'CPF',
    hintText: '000.000.000-00',
    helperText: 'Digite os 11 números do seu CPF',
    errorText: _cpfError, // null quando válido
    prefixIcon: TrIcon(TrIcons.badgeId, size: 20),
  ),
);

// Para campos sem rótulo visível, use aria-label
Semantics(
  label: 'Campo de busca de produtos',
  child: TrTextField(
    controller: _searchController,
    decoration: InputDecoration(
      hintText: 'Buscar produtos...',
    ),
  ),
);
'''),
      ],
    );
  }

  Widget _buildSemanticItem(TrTheme ds, String title, String description) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TrIcon(TrIcons.checkCircle, size: 16, color: ds.colors.success),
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

  Widget _buildVisualRequirements(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Requisitos Visuais'),
        SizedBox(height: ds.spacing.md),
        Text(
          'O design visual do componente deve atender a requisitos mínimos de '
          'contraste, tamanho e espaçamento para garantir legibilidade.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildVisualRequirement(
                ds,
                'Contraste de Cores',
                'Relação de contraste mínimo de 4.5:1 para texto normal e 3:1 para texto grande.',
                ds.colors.primary,
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildVisualRequirement(
                ds,
                'Tamanho do Campo',
                'Altura mínima de 44px (toque) para área de entrada em dispositivos touch.',
                ds.colors.success,
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildVisualRequirement(
                ds,
                'Área de Toque',
                'Targets de interação com no mínimo 44x44 pixels.',
                ds.colors.warning,
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildVisualRequirement(
                ds,
                'Espaçamento',
                'Espaço mínimo de 8px entre campos adjacentes para evitar ativações acidentais.',
                ds.colors.tertiary,
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildVisualRequirement(
                ds,
                'Indicadores de Foco',
                'Borda de foco visível de 2px ou mais com cor contrastante.',
                ds.colors.error,
              ),
            ],
          ),
        ),
        SizedBox(height: ds.spacing.md),
        Container(
          padding: EdgeInsets.all(ds.spacing.md),
          decoration: BoxDecoration(
            color: ds.colors.surfaceContainerHighest,
            borderRadius: ds.borderRadius.sm,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Exemplo de Indicador de Foco',
                style: ds.typography.titleSmall.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: ds.spacing.md),
              Focus(
                child: Builder(
                  builder: (context) {
                    final hasFocus = Focus.of(context).hasFocus;
                    return Container(
                      decoration: BoxDecoration(
                        borderRadius: ds.borderRadius.sm,
                        border: Border.all(
                          color: hasFocus
                              ? ds.colors.primary
                              : ds.colors.outline,
                          width: hasFocus ? 2 : 1,
                        ),
                      ),
                      child: TrTextField(
                        controller: TextEditingController(),
                        decoration: const InputDecoration(
                          labelText: 'Campo com foco',
                          hintText: 'Clique ou tab para focar',
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildVisualRequirement(
    TrTheme ds,
    String title,
    String description,
    Color color,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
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

  Widget _buildMotionAccessibility(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Movimento e Animações'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Para usuários sensíveis a movimento, o componente deve respeitar '
          'as preferências do sistema e evitar animações desnecessárias.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Recomendações',
                style: ds.typography.titleSmall.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: ds.spacing.md),
              _buildMotionItem(
                ds,
                'Reduced Motion',
                'Respeite a preferência do sistema reduced-motion.',
              ),
              _buildMotionItem(
                ds,
                'Transições Sutis',
                'Use transições de no máximo 200ms para feedback de estado.',
              ),
              _buildMotionItem(
                ds,
                'Alternativas Estáticas',
                'Forneça indicadores visuais estáticos além de animações.',
              ),
              _buildMotionItem(
                ds,
                'Sem Flash',
                'Evite animações que pisquem mais de 3 vezes por segundo.',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMotionItem(TrTheme ds, String title, String description) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TrIcon(TrIcons.lightning, size: 16, color: ds.colors.primary),
          SizedBox(width: ds.spacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: ds.typography.labelMedium.copyWith(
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

  Widget _buildChecklist(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Checklist de Acessibilidade'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Use esta lista de verificação para garantir que suas implementações '
          'de TrTextField atendam aos padrões de acessibilidade.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildChecklistItem(ds, 'Rótulo visível ou ARIA label definido'),
              _buildChecklistItem(ds, 'Texto de ajuda para campos complexos'),
              _buildChecklistItem(ds, 'Mensagens de erro claras e acionáveis'),
              _buildChecklistItem(ds, 'Ordem de tabulação lógica'),
              _buildChecklistItem(ds, 'Indicador de foco visível'),
              _buildChecklistItem(ds, 'Contraste de cores adequado (4.5:1)'),
              _buildChecklistItem(
                ds,
                'Tamanho de área de toque adequado (44px)',
              ),
              _buildChecklistItem(
                ds,
                'Estados visuais distintos (enabled, disabled, error, focused)',
              ),
              _buildChecklistItem(
                ds,
                'Formato esperado indicado quando aplicável',
              ),
              _buildChecklistItem(
                ds,
                'Teclado virtual não bloqueia o campo em mobile',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildChecklistItem(TrTheme ds, String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              border: Border.all(color: ds.colors.outline),
              borderRadius: ds.borderRadius.xs,
            ),
          ),
          SizedBox(width: ds.spacing.sm),
          Expanded(child: Text(text, style: ds.typography.bodyMedium)),
        ],
      ),
    );
  }

  Widget _buildReferences(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Referências e Leituras Adicionais'),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildReferenceItem(
                ds,
                'WCAG 2.1',
                'Diretrizes de Acessibilidade para Conteúdo Web',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildReferenceItem(
                ds,
                'WAI-ARIA',
                'Práticas de Criação de Widgets Acessíveis',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildReferenceItem(
                ds,
                'Material Design Accessibility',
                'Diretrizes de Acessibilidade do Material',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildReferenceItem(
                ds,
                'WebAIM Contrast Checker',
                'Ferramenta para verificar contraste de cores',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildReferenceItem(
                ds,
                'Inclusive Components',
                'Padrões de Componentes Acessíveis',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildReferenceItem(TrTheme ds, String title, String description) {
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
                    color: ds.colors.primary,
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

  Widget _buildCodeBlock(TrTheme ds, String code) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.sm,
        border: Border.all(color: ds.colors.outlineVariant),
      ),
      child: SelectableText(
        code.trim(),
        style: ds.typography.bodySmall.copyWith(
          fontFamily: 'monospace',
          color: ds.colors.onSurface,
        ),
      ),
    );
  }

  Widget _buildSectionTitle(TrTheme ds, String title) {
    return Text(
      title,
      style: ds.typography.titleLarge.copyWith(fontWeight: FontWeight.bold),
    );
  }
}

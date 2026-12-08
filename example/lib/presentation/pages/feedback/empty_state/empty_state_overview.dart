import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrEmptyState].
class EmptyStateOverviewPage extends StatefulWidget {
  /// Creates an [EmptyStateOverviewPage].
  const EmptyStateOverviewPage({super.key});

  @override
  State<EmptyStateOverviewPage> createState() => _EmptyStateOverviewPageState();
}

enum _PlaygroundIcon {
  fileText('Documentos', TrIcons.fileText),
  account('Clientes', TrIcons.account),
  search('Busca', TrIcons.search),
  chartBar('Listas', TrIcons.chartBar),
  parcel('Produtos', TrIcons.parcel);

  const _PlaygroundIcon(this.label, this.icon);
  final String label;
  final TrIconData icon;
}

enum _PlaygroundAction { none, primary, outline }

class _EmptyStateOverviewPageState extends State<EmptyStateOverviewPage> {
  _PlaygroundIcon _icon = _PlaygroundIcon.fileText;
  _PlaygroundAction _action = _PlaygroundAction.none;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrEmptyState',
      description:
          'Tela vazia padronizada: ícone em container circular + título + descrição opcional + ação opcional. '
          'Herda automaticamente cores (primary, onSurface, onSurfaceVariant), tipografia (headlineMedium, bodyLarge) '
          'e espaçamentos (spacing.xl, spacing.xxl) do TrTheme ativo, adaptando-se aos modos claro e escuro.',
      componentPath: 'lib/src/components/tr_empty_state.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Alterne ícone contextual, presença de ação e variante do botão.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: _PlaygroundIcon.values.map((icon) {
                      final isSelected = _icon == icon;
                      return TrButton(
                        label: icon.label,
                        variant: isSelected
                            ? TrButtonVariant.primary
                            : TrButtonVariant.outline,
                        onPressed: () => setState(() => _icon = icon),
                      );
                    }).toList(),
                  ),
                  SizedBox(height: ds.spacing.md),
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: _PlaygroundAction.values.map((action) {
                      final isSelected = _action == action;
                      return TrButton(
                        label: switch (action) {
                          _PlaygroundAction.none => 'Sem ação',
                          _PlaygroundAction.primary => 'Ação: Primary',
                          _PlaygroundAction.outline => 'Ação: Outline',
                        },
                        variant: isSelected
                            ? TrButtonVariant.primary
                            : TrButtonVariant.outline,
                        onPressed: () => setState(() => _action = action),
                      );
                    }).toList(),
                  ),
                  SizedBox(height: ds.spacing.lg),
                  Center(
                    child: _buildPreview(ds),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description:
                'Diretrizes práticas para aplicar estados vazios com clareza e propósito.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use ícone ilustrativo relevante ao contexto vazio',
                  description:
                      'O ícone deve comunicar visualmente o tipo de conteúdo ausente (ex.: TrIcons.fileText para documentos, TrIcons.account para usuários, TrIcons.search para buscas sem resultado).',
                  example: _EmptyStateExample(
                    icon: TrIcons.fileText,
                    title: 'Nenhum documento encontrado',
                    description: 'Adicione seu primeiro documento para começar.',
                    ds: ds,
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Ofereça ação clara (CTA) quando houver próximo passo óbvio',
                  description:
                      'Se o usuário pode resolver o estado vazio com uma ação única, adicione botão primário com label imperativo ("Cadastrar cliente", "Nova busca", "Adicionar produto").',
                  example: _EmptyStateExample(
                    icon: TrIcons.account,
                    title: 'Nenhum cliente cadastrado',
                    description:
                        'Cadastre seu primeiro cliente para gerenciar suas informações.',
                    ds: ds,
                    action: TrButton(
                      label: 'Cadastrar cliente',
                      variant: TrButtonVariant.primary,
                      onPressed: () {},
                    ),
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use descrição orientativa, não apenas "lista vazia"',
                  description:
                      'Explique o porquê do vazio e o que o usuário ganha ao preencher. Ex.: "Suas faturas aparecerão aqui após o primeiro fechamento" é melhor que "Nenhuma fatura".',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use ícone genérico (ex.: TrIcons.inbox) para todos os vazios',
                  description:
                      'Ícones genéricos não ajudam o usuário a entender o contexto. Prefira ícones semânticos por domínio.',
                  code:
                      '// Evite:\nTrEmptyState(icon: TrIcons.inbox, title: "Vazio", description: "...")\n\n// Prefira:\nTrEmptyState(icon: TrIcons.fileText, title: "Nenhum documento", description: "Adicione seu primeiro documento.")',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não adicione ação se não houver próximo passo real',
                  description:
                      'Botões que não levam a lugar algum geram frustração. Se o vazio depende de processo externo (ex.: sincronização), use apenas texto informativo.',
                  code:
                      '// Evite quando não há ação imediata:\nTrEmptyState(...)\nTrButton(label: "Aguardar sincronização", onPressed: null)',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não esconda estado vazio atrás de scroll ou abas',
                  description:
                      'O TrEmptyState deve ser o conteúdo principal da tela quando não há dados. Coloque-o centralizado (Center) ou como filho único de SliverFillRemaining.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description:
                'Cenários autênticos de produto demonstrando TrEmptyState em fluxos reais.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                // Cenário 1: Dashboard financeiro - nenhuma fatura
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Dashboard Financeiro — Primeira Acesso',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xs),
                      Text(
                        'Usuário entra no painel pela primeira vez; nenhuma fatura gerada ainda.',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: ds.spacing.md),
                      Center(
                        child: TrEmptyState(
                          icon: TrIcons.fileText,
                          title: 'Nenhuma fatura gerada',
                          description:
                              'As faturas aparecerão aqui após o primeiro fechamento mensal.',
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),

                // Cenário 2: Lista de clientes - busca sem resultado
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Gestão de Clientes — Busca sem Resultado',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xs),
                      Text(
                        'Filtro aplicado não retornou nenhum cliente cadastrado.',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: ds.spacing.md),
                      Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            TrEmptyState(
                              icon: TrIcons.search,
                              title: 'Nenhum cliente encontrado',
                              description:
                                  'Tente ajustar os filtros ou cadastre um novo cliente.',
                            ),
                            SizedBox(height: ds.spacing.lg),
                            TrButton(
                              label: 'Limpar filtros',
                              variant: TrButtonVariant.outline,
                              onPressed: () {},
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),

                // Cenário 3: Catálogo de produtos - vazio com ação
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Catálogo de Produtos — Inicialização',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xs),
                      Text(
                        'Loja recém-criada sem produtos; CTA direto para cadastro.',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: ds.spacing.md),
                      Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            TrEmptyState(
                              icon: TrIcons.parcel,
                              title: 'Sem produtos no catálogo',
                              description:
                                  'Adicione produtos para começar a vender online.',
                            ),
                            SizedBox(height: ds.spacing.lg),
                            TrButton(
                              label: 'Adicionar primeiro produto',
                              variant: TrButtonVariant.primary,
                              onPressed: () {},
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),

                // Cenário 4: Relatório vazio - apenas informativo
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Relatórios — Período sem Dados',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xs),
                      Text(
                        'Período selecionado não possui movimentações para exibir.',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: ds.spacing.md),
                      Center(
                        child: TrEmptyState(
                          icon: TrIcons.chartBar,
                          title: 'Nenhum dado no período',
                          description:
                              'Selecione outro intervalo ou aguarde novas movimentações.',
                        ),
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

  Widget _buildPreview(TrTheme ds) {
    Widget actionWidget;
    switch (_action) {
      case _PlaygroundAction.primary:
        actionWidget = TrButton(
          label: 'Ação principal',
          variant: TrButtonVariant.primary,
          onPressed: () {},
        );
      case _PlaygroundAction.outline:
        actionWidget = TrButton(
          label: 'Ação secundária',
          variant: TrButtonVariant.outline,
          onPressed: () {},
        );
      case _PlaygroundAction.none:
        actionWidget = const SizedBox.shrink();
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        TrEmptyState(
          icon: _icon.icon,
          title: _getTitleForIcon(_icon),
          description: _getDescriptionForIcon(_icon),
        ),
        if (_action != _PlaygroundAction.none) ...<Widget>[
          SizedBox(height: ds.spacing.lg),
          actionWidget,
        ],
      ],
    );
  }

  String _getTitleForIcon(_PlaygroundIcon icon) {
    return switch (icon) {
      _PlaygroundIcon.fileText => 'Nenhum documento encontrado',
      _PlaygroundIcon.account => 'Nenhum cliente cadastrado',
      _PlaygroundIcon.search => 'Nenhum resultado',
      _PlaygroundIcon.chartBar => 'Lista vazia',
      _PlaygroundIcon.parcel => 'Sem produtos',
    };
  }

  String _getDescriptionForIcon(_PlaygroundIcon icon) {
    return switch (icon) {
      _PlaygroundIcon.fileText => 'Adicione seu primeiro documento para começar.',
      _PlaygroundIcon.account =>
        'Cadastre seu primeiro cliente para gerenciar suas informações.',
      _PlaygroundIcon.search => 'Tente ajustar sua busca ou filtros.',
      _PlaygroundIcon.chartBar => 'Não há itens para exibir no momento.',
      _PlaygroundIcon.parcel => 'Adicione produtos ao seu catálogo.',
    };
  }
}

class _EmptyStateExample extends StatelessWidget {
  const _EmptyStateExample({
    required this.icon,
    required this.title,
    required this.description,
    required this.ds,
    this.action,
  });

  final TrIconData icon;
  final String title;
  final String description;
  final TrTheme ds;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ds.spacing.lg),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.md,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          TrEmptyState(icon: icon, title: title, description: description),
          if (action != null) ...<Widget>[
            SizedBox(height: ds.spacing.lg),
            action!,
          ],
        ],
      ),
    );
  }
}

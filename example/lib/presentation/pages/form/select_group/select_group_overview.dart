import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrSelectGroup].
class SelectGroupOverviewPage extends StatefulWidget {
  /// Creates a [SelectGroupOverviewPage].
  const SelectGroupOverviewPage({super.key});

  @override
  State<SelectGroupOverviewPage> createState() =>
      _SelectGroupOverviewPageState();
}

class _SelectGroupOverviewPageState extends State<SelectGroupOverviewPage> {
  final TrSelectGroupController<String> _plan =
      TrSelectGroupController<String>.radio(value: 'mensal');
  final TrSelectGroupController<String> _channels =
      TrSelectGroupController<String>.checkbox();

  bool _checkboxMode = false;
  bool _enabled = true;
  bool _showDescription = true;

  @override
  void dispose() {
    _plan.dispose();
    _channels.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSelectGroup',
      description:
          'Campo de formulário que agrupa opções de seleção exclusiva (rádio) ou múltipla '
          '(checkbox), compondo TrRadio/TrCheckbox com TrLabel e integração ao Form do Flutter. '
          'Cores, bordas, raios e espaçamentos herdam automaticamente do TrTheme, mantendo '
          'contraste correto nos modos claro e escuro.',
      componentPath: 'lib/src/components/select_group/tr_select_group.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description: 'Alterne o modo de seleção, o estado habilitado e a exibição das descrições auxiliares.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      TrButton(
                        label: _checkboxMode ? 'Modo: Checkbox' : 'Modo: Rádio',
                        onPressed: () {
                          setState(() => _checkboxMode = !_checkboxMode);
                        },
                      ),
                      TrButton(
                        label: _enabled ? 'Habilitado' : 'Desabilitado',
                        variant: TrButtonVariant.outline,
                        onPressed: () {
                          setState(() => _enabled = !_enabled);
                        },
                      ),
                      TrButton(
                        label: _showDescription
                            ? 'Descrição: visível'
                            : 'Descrição: oculta',
                        variant: TrButtonVariant.outline,
                        onPressed: () {
                          setState(() => _showDescription = !_showDescription);
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(ds.spacing.md),
                    decoration: BoxDecoration(
                      color: ds.colors.surfaceVariant,
                      borderRadius: ds.borderRadius.sm,
                      border: Border.all(color: ds.colors.outlineVariant),
                    ),
                    child: _checkboxMode
                        ? ListenableBuilder(
                            listenable: _channels,
                            builder: (context, _) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  TrSelectGroup<String>.checkbox(
                                    controller: _channels,
                                    enabled: _enabled,
                                    label: const Text('Canais de notificação'),
                                    description: _showDescription
                                        ? const Text(
                                            'Escolha como deseja receber alertas da conta.',
                                          )
                                        : null,
                                    items: <TrSelectGroupItem<String>>[
                                      const TrSelectGroupItem<String>(
                                        value: 'Email',
                                        label: Text('E-mail'),
                                        description: Text(
                                          'Resumo diário no seu inbox.',
                                        ),
                                      ),
                                      const TrSelectGroupItem<String>(
                                        value: 'Push',
                                        label: Text('Push'),
                                        description: Text(
                                          'Notificações instantâneas no app.',
                                        ),
                                      ),
                                      TrSelectGroupItem<String>(
                                        value: 'SMS',
                                        label: const Text('SMS'),
                                        description: _showDescription
                                            ? const Text(
                                                'Apenas alertas críticos.',
                                              )
                                            : null,
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: ds.spacing.sm),
                                  Text(
                                    'Selecionado: ${_channels.value.isEmpty ? 'nenhum' : _channels.value.join(', ')}',
                                    style: ds.typography.bodySmall.copyWith(
                                      color: ds.colors.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              );
                            },
                          )
                        : ListenableBuilder(
                            listenable: _plan,
                            builder: (context, _) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  TrSelectGroup<String>.radio(
                                    controller: _plan,
                                    enabled: _enabled,
                                    label: const Text('Plano de assinatura'),
                                    description: _showDescription
                                        ? const Text(
                                            'Escolha a periodicidade de cobrança.',
                                          )
                                        : null,
                                    items: <TrSelectGroupItem<String>>[
                                      const TrSelectGroupItem<String>(
                                        value: 'mensal',
                                        label: Text('Mensal'),
                                        description: Text(
                                          'Cobrança todo mês, cancele quando quiser.',
                                        ),
                                      ),
                                      const TrSelectGroupItem<String>(
                                        value: 'anual',
                                        label: Text('Anual'),
                                        description: Text(
                                          'Economize 20% pagando à vista.',
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: ds.spacing.sm),
                                  Text(
                                    'Selecionado: ${_plan.value.isEmpty ? 'nenhum' : _plan.value.first}',
                                    style: ds.typography.bodySmall.copyWith(
                                      color: ds.colors.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description: 'Diretrizes para escolher entre seleção exclusiva (rádio) e múltipla (checkbox) com clareza semântica.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use rádio para escolhas mutuamente exclusivas',
                  description: 'Planos, métodos de pagamento, período de um relatório ou qualquer cenário em que apenas uma opção pode ficar ativa.',
                  example: TrSelectGroup<String>.radio(
                    initialValue: 'cartao',
                    items: const <TrSelectGroupItem<String>>[
                      TrSelectGroupItem<String>(
                        value: 'cartao',
                        label: Text('Cartão de crédito'),
                      ),
                      TrSelectGroupItem<String>(
                        value: 'pix',
                        label: Text('Pix'),
                      ),
                    ],
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use checkbox quando mais de uma opção pode ser escolhida',
                  description: 'Canais de notificação, permissões de perfil ou categorias de interesse combinam com múltipla seleção e validação de mínimo.',
                  example: TrSelectGroup<String>.checkbox(
                    initialValue: const <String>{'Email', 'Push'},
                    items: const <TrSelectGroupItem<String>>[
                      TrSelectGroupItem<String>(
                        value: 'Email',
                        label: Text('E-mail'),
                      ),
                      TrSelectGroupItem<String>(
                        value: 'Push',
                        label: Text('Push'),
                      ),
                      TrSelectGroupItem<String>(
                        value: 'SMS',
                        label: Text('SMS'),
                      ),
                    ],
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Sempre forneça um label que descreva o grupo',
                  description: 'O label identifica o conjunto de opções para todos os usuários, inclusive leitores de tela. Use description para dar contexto adicional.',
                  example: TrSelectGroup<String>.radio(
                    initialValue: 'sim',
                    label: const Text('Deseja receber novidades?'),
                    items: const <TrSelectGroupItem<String>>[
                      TrSelectGroupItem<String>(
                        value: 'sim',
                        label: Text('Sim'),
                      ),
                      TrSelectGroupItem<String>(
                        value: 'nao',
                        label: Text('Não'),
                      ),
                    ],
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use para listas longas de opções',
                  description: 'Com muitos itens o grupo vertical fica extenso e difícil de escanear. Para listas grandes, prefira um campo de busca/dropdown.',
                  code: '''// Evite dezenas de opções em um grupo vertical
TrSelectGroup<String>.radio(
  items: List.generate(40, (i) => TrSelectGroupItem(
    value: 'opcao_\$i',
    label: Text('Opção \$i'),
  )),
);

// Prefira um seletor com busca
// TrSelect<String>(...)''',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não misture semânticas de rádio e checkbox no mesmo grupo',
                  description: 'Escolha um único modo por grupo. Misturar seleção exclusiva e múltipla confunde o usuário e quebra leitores de tela.',
                  code: '''// Evite alternar o modo do mesmo grupo entre estados
TrSelectGroup<String>.radio(
  mode: TrSelectGroupMode.checkbox, // conflito
  items: items,
);''',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não dependa apenas da cor para indicar indisponibilidade',
                  description: 'Itens desabilitados devem ficar realmente não interativos (enabled: false) e vir acompanhados de texto que explique a restrição.',
                  example: TrSelectGroup<String>.checkbox(
                    items: const <TrSelectGroupItem<String>>[
                      TrSelectGroupItem<String>(
                        value: 'free',
                        label: Text('Relatórios avançados'),
                        description: Text('Disponível no plano Pro.'),
                        enabled: false,
                      ),
                      TrSelectGroupItem<String>(
                        value: 'basic',
                        label: Text('Relatórios básicos'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description: 'Cenários de produção que combinam o grupo com cards, descrições e estados de indisponibilidade.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                // Cenário 1 — Onboarding de assinatura
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Escolha seu plano',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xxs),
                      Text(
                        'Você pode mudar de plano a qualquer momento.',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: ds.spacing.md),
                      TrSelectGroup<String>.radio(
                        initialValue: 'equipe',
                        items: const <TrSelectGroupItem<String>>[
                          TrSelectGroupItem<String>(
                            value: 'individual',
                            label: Text('Individual'),
                            description: Text('R\$ 49/mês · 1 usuário'),
                          ),
                          TrSelectGroupItem<String>(
                            value: 'equipe',
                            label: Text('Equipe'),
                            description: Text('R\$ 189/mês · até 10 usuários'),
                          ),
                          TrSelectGroupItem<String>(
                            value: 'empresa',
                            label: Text('Empresa'),
                            description: Text(
                              'Fale com vendas · usuários ilimitados',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),

                // Cenário 2 — Configurações de conta (canais)
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Notificações da conta',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xxs),
                      Text(
                        'Escolha por onde deseja ser avisado sobre a atividade da equipe.',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: ds.spacing.md),
                      TrSelectGroup<String>.checkbox(
                        initialValue: const <String>{'Email'},
                        items: const <TrSelectGroupItem<String>>[
                          TrSelectGroupItem<String>(
                            value: 'Email',
                            label: Text('E-mail'),
                            description: Text('Resumo diário às 8h.'),
                          ),
                          TrSelectGroupItem<String>(
                            value: 'Push',
                            label: Text('Push no app'),
                            description: Text(
                              'Alertas instantâneos de menções.',
                            ),
                          ),
                          TrSelectGroupItem<String>(
                            value: 'SMS',
                            label: Text('SMS'),
                            description: Text(
                              'Apenas alertas críticos de segurança.',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),

                // Cenário 3 — Permissões de perfil (com restrição)
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Permissões do perfil',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xxs),
                      Text(
                        'Defina o que este perfil pode acessar. Recursos avançados dependem do plano da conta.',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: ds.spacing.md),
                      TrSelectGroup<String>.checkbox(
                        initialValue: const <String>{'view'},
                        items: const <TrSelectGroupItem<String>>[
                          TrSelectGroupItem<String>(
                            value: 'view',
                            label: Text('Visualizar relatórios'),
                          ),
                          TrSelectGroupItem<String>(
                            value: 'edit',
                            label: Text('Editar configurações'),
                          ),
                          TrSelectGroupItem<String>(
                            value: 'billing',
                            label: Text('Gerenciar cobrança'),
                            description: Text(
                              'Disponível apenas para administradores.',
                            ),
                            enabled: false,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),

                // Cenário 4 — Preferência exclusiva em rodapé de ação
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Frequência do resumo semanal',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.md),
                      TrSelectGroup<String>.radio(
                        initialValue: 'sexta',
                        items: const <TrSelectGroupItem<String>>[
                          TrSelectGroupItem<String>(
                            value: 'segunda',
                            label: Text('Segunda-feira'),
                          ),
                          TrSelectGroupItem<String>(
                            value: 'sexta',
                            label: Text('Sexta-feira'),
                          ),
                        ],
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
}

import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrAccordion].
class AccordionOverviewPage extends StatefulWidget {
  /// Creates an [AccordionOverviewPage].
  const AccordionOverviewPage({super.key});

  @override
  State<AccordionOverviewPage> createState() => _AccordionOverviewPageState();
}

class _AccordionOverviewPageState extends State<AccordionOverviewPage> {
  late TrAccordionController _controller;
  bool _radioMode = false;

  @override
  void initState() {
    super.initState();
    _controller = TrAccordionController(initialExpanded: const <int>{0});
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleMode(bool radio) {
    if (_radioMode == radio) return;
    _controller.dispose();
    setState(() {
      _radioMode = radio;
      _controller = radio
          ? TrAccordionController.radio(initialExpanded: 0)
          : TrAccordionController(initialExpanded: const <int>{0});
    });
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrAccordion',
      description: 'Acordeão de seções expansíveis composto por TrCollapsible, TrTappable e TrDivider, com suporte a limites min/max e modo radio.',
      componentPath: 'lib/src/components/accordion/tr_accordion.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description: 'Alterne entre expansão múltipla livre e modo radio (máximo 1 item aberto simultaneamente).',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      TrButton(
                        label: 'Múltiplo (livre)',
                        variant: !_radioMode
                            ? TrButtonVariant.primary
                            : TrButtonVariant.outline,
                        onPressed: () => _toggleMode(false),
                      ),
                      TrButton(
                        label: 'Único (max: 1)',
                        variant: _radioMode
                            ? TrButtonVariant.primary
                            : TrButtonVariant.outline,
                        onPressed: () => _toggleMode(true),
                      ),
                      TrButton(
                        label: 'Recolher todos',
                        variant: TrButtonVariant.secondary,
                        onPressed: _controller.collapseAll,
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  TrAccordion(
                    controller: _controller,
                    children: const <TrAccordionItem>[
                      TrAccordionItem(
                        title: Text('Como funciona a tematização no Trama UI?'),
                        child: Text(
                          'Cada componente resolve seus tokens via Tr<Comp>Style.inherit(TrTheme.of(context)), reagindo automaticamente a temas claro, escuro e customizados.',
                        ),
                      ),
                      TrAccordionItem(
                        title: Text(
                          'Como limitar itens abertos simultaneamente?',
                        ),
                        child: Text(
                          'Use TrAccordionController(min: ..., max: ...) ou TrAccordionController.radio() para manter no máximo 1 seção expandida.',
                        ),
                      ),
                      TrAccordionItem(
                        title: Text('Respeita movimento reduzido?'),
                        child: Text(
                          'Sim. Tanto TrCollapsible quanto a rotação do indicador verificam MediaQuery.disableAnimationsOf(context).',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description: 'Diretrizes para agrupar conteúdo secundário sem esconder informações essenciais.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use para revelar conteúdo secundário sob demanda',
                  description: 'FAQ, especificações técnicas e seções de configuração avançada são bons candidatos: o usuário decide quando expandir.',
                  example: _ExampleAccordion(
                    items: const <(String, String)>[
                      (
                        'Como faço upgrade de plano?',
                        'Acesse Faturamento e escolha o novo plano.',
                      ),
                      (
                        'Posso cancelar a qualquer momento?',
                        'Sim, o cancelamento é imediato.',
                      ),
                    ],
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Mantenha os títulos descritivos e curtos',
                  description: 'O cabeçalho é a única pista de conteúdo quando recolhido. Um título claro evita que o usuário precise abrir todas as seções.',
                  example: _ExampleAccordion(
                    items: const <(String, String)>[
                      (
                        'Dados de cobrança',
                        'Cartão final 4821, validade 09/28.',
                      ),
                      (
                        'Endereço de entrega',
                        'Rua Augusta, 1000 — São Paulo/SP.',
                      ),
                    ],
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use modo radio quando só uma seção deve ficar aberta',
                  description: 'Em formulários longos ou passos de configuração, TrAccordionController.radio() mantém o foco em uma seção por vez.',
                  example: _ExampleAccordion(
                    items: const <(String, String)>[
                      ('Etapa 1 — Identificação', 'Dados básicos do titular.'),
                      (
                        'Etapa 2 — Pagamento',
                        'Forma de pagamento e nota fiscal.',
                      ),
                    ],
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não esconda informação crítica no painel recolhido',
                  description: 'Alertas de erro, totais de pagamento ou ações destrutivas devem ficar visíveis, não atrás de uma expansão.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não aninhe botões interativos dentro do título',
                  description: 'O cabeçalho inteiro já atua como botão de alternância via TrTappable; controles internos competem pelo toque.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description: 'Cenários comuns de produção mostrando o TrAccordion organizando conteúdo secundário.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Central de Ajuda',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xxs),
                      Text(
                        'Perguntas frequentes com respostas reveladas sob demanda.',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: ds.spacing.sm),
                      const TrAccordion(
                        children: <TrAccordionItem>[
                          TrAccordionItem(
                            initiallyExpanded: true,
                            title: Text('Como redefinir minha senha?'),
                            child: Text(
                              'Em Perfil → Segurança, toque em "Alterar senha" e siga as instruções enviadas por e-mail.',
                            ),
                          ),
                          TrAccordionItem(
                            title: Text(
                              'Quais formas de pagamento são aceitas?',
                            ),
                            child: Text(
                              'Cartões de crédito, boleto e Pix para planos anuais.',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Configurações da Conta',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xxs),
                      Text(
                        'Seções de preferências agrupadas em um único bloco.',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: ds.spacing.sm),
                      const TrAccordion(
                        children: <TrAccordionItem>[
                          TrAccordionItem(
                            title: Text('Notificações'),
                            child: Text(
                              'Resumo semanal por e-mail, alertas de segurança e novidades.',
                            ),
                          ),
                          TrAccordionItem(
                            title: Text('Privacidade'),
                            child: Text(
                              'Visibilidade do perfil e compartilhamento de dados de uso.',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Ficha do Produto',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xxs),
                      Text(
                        'Especificações e políticas sob demanda em uma página de produto.',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: ds.spacing.sm),
                      const TrAccordion(
                        children: <TrAccordionItem>[
                          TrAccordionItem(
                            title: Text('Especificações técnicas'),
                            child: Text(
                              'Conexão USB-C, bateria de 18h e garantia de 24 meses.',
                            ),
                          ),
                          TrAccordionItem(
                            title: Text('Política de troca'),
                            child: Text(
                              'Devolução gratuita em até 30 dias corridos.',
                            ),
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

class _ExampleAccordion extends StatelessWidget {
  const _ExampleAccordion({required this.items});

  final List<(String, String)> items;

  @override
  Widget build(BuildContext context) {
    return TrAccordion(
      children: <TrAccordionItem>[
        for (final (title, body) in items)
          TrAccordionItem(title: Text(title), child: Text(body)),
      ],
    );
  }
}

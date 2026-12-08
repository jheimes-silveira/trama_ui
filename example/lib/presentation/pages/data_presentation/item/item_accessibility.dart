import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrItem].
class ItemAccessibilityPage extends StatelessWidget {
  /// Creates an [ItemAccessibilityPage].
  const ItemAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrItem — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para área de toque mínima, estados semânticos e responsividade.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Garantias aplicadas pelo TrItem.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '2.5.5 Tamanho do Alvo',
                  description:
                      'Altura mínima padrão de 44dp garante área confortável de toque em dispositivos móveis.',
                ),
                UsageRule(
                  rule: '4.1.2 Nome, Papel, Valor',
                  description:
                      'Itens acionáveis reportam button, enabled e selected via TrTappable; itens desabilitados removem SemanticsAction.tap.',
                ),
                UsageRule(
                  rule: '1.4.4 Redimensionamento de Texto',
                  description:
                      'Título e subtítulo ocupam Expanded com quebra automática de linhas.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações para listas e menus.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use TrItem como unidade de TrItemGroup e menus',
                  description:
                      'Padroniza altura, foco por teclado e contraste claro/escuro.',
                  example: TrItem(
                    prefix: TrIcon(TrIcons.notifications),
                    title: const Text('Notificações'),
                    subtitle: const Text('Alertas e resumos por e-mail'),
                    onPress: () {},
                  ),
                ),
                const DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não omita feedback ao usar enabled: false',
                  description:
                      'Sempre sinalize visualmente itens indisponíveis mantendo o contraste adequado do estado disabled.',
                  example: TrItem(
                    enabled: false,
                    title: Text('Modo avançado'),
                    subtitle: Text('Disponível no plano Enterprise'),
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

// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guidelines for [TrTopSnackbar].
class TopSnackbarAccessibilityPage extends StatelessWidget {
  /// Creates a [TopSnackbarAccessibilityPage].
  const TopSnackbarAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrTopSnackbar — Acessibilidade',
      description:
          'Critérios WCAG 2.1 AA atendidos, comportamento de contraste nos temas claro e escuro e recomendações para notificações transitórias acessíveis.',
      componentPath: 'lib/src/components/top_snackbar/tr_top_snackbar.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description:
                'Requisitos de contraste, tempo de leitura e comunicação semântica aplicados ao TrTopSnackbar.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const UsageRule(
                    rule: '1.4.3 Contraste Mínimo (AA)',
                    description:
                        'Os métodos semânticos pareiam automaticamente fundo e texto pelos tokens do TrTheme (primary/onPrimary, secondaryContainer/onSecondaryContainer e error/onError), preservando legibilidade nos temas claro e escuro.',
                  ),
                  SizedBox(height: ds.spacing.sm),
                  const UsageRule(
                    rule: '1.4.1 Uso de Cor',
                    description:
                        'Além da cor de fundo semântica, cada variante exibe um ícone distinto (checkCircle, info ou error) e texto explícito, não dependendo apenas de cor para transmitir o status.',
                  ),
                  SizedBox(height: ds.spacing.sm),
                  const UsageRule(
                    rule: '2.2.1 Tempo Ajustável',
                    description:
                        'displayDuration permite ampliar o tempo de exibição (padrão de 3000ms para success/info e 3500ms para error) e persistent: true mantém a mensagem até dispensa manual quando necessário.',
                  ),
                  SizedBox(height: ds.spacing.sm),
                  const UsageRule(
                    rule: '4.1.3 Mensagens de Status',
                    description:
                        'Em showCustom, envolva mensagens críticas com Semantics(liveRegion: true) para garantir anúncio imediato por leitores de tela (TalkBack / VoiceOver) sem roubar o foco atual.',
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description:
                'Cuidados essenciais ao escrever mensagens e configurar durações e layouts customizados.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Aumente displayDuration para mensagens de erro',
                  description:
                      'Mensagens de erro exigem leitura e compreensão do próximo passo. Mantenha pelo menos 3500ms–5000ms para usuários com baixa visão ou leitores de tela.',
                  code:
                      'TrTopSnackbar.showError(\n'
                      '  context,\n'
                      '  "Falha ao conectar. Verifique sua rede e tente novamente.",\n'
                      '  displayDuration: const Duration(milliseconds: 4500),\n'
                      ');',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use liveRegion e pares de cor do tema em showCustom',
                  description:
                      'Ao montar um snackbar customizado, combine tokens pareados (ex.: warningContainer + onWarningContainer) e envolva o conteúdo em Semantics(liveRegion: true).',
                  code:
                      'Semantics(\n'
                      '  liveRegion: true,\n'
                      '  child: Container(\n'
                      '    color: ds.colors.warningContainer,\n'
                      '    child: Text(\n'
                      '      "Fatura vence hoje",\n'
                      '      style: TextStyle(color: ds.colors.onWarningContainer),\n'
                      '    ),\n'
                      '  ),\n'
                      ')',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não coloque ações obrigatórias dentro de um snackbar',
                  description:
                      'Usuários de teclado ou tecnologia assistiva podem não conseguir alcançar e acionar um botão antes do desaparecimento automático.',
                  code:
                      '// Evite ações críticas em overlay temporário:\n'
                      '// Use TrDialog ou TrAlert persistente na tela.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não fixe cores literais em showCustom',
                  description:
                      'Cores fixas como Colors.black ou Colors.yellow podem perder contraste ao alternar entre tema claro e escuro.',
                  code:
                      '// Evite:\n'
                      'Container(color: Colors.yellow, child: Text("Aviso"))',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

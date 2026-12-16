import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrSidebar].
class SidebarAccessibilityPage extends StatelessWidget {
  /// Creates a [SidebarAccessibilityPage].
  const SidebarAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrSidebar — Acessibilidade',
      description:
          'Rótulos exatos dos botões-ícone, estado apenas via Semantics e '
          'foco devolvido ao fechar camadas — o contrato verificado pelo '
          'CT-030 (T7) em telas desktop e estreitas (390px).',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description:
                'Nome acessível, papel, valor e gestão de foco nas três '
                'apresentações (desktop expandido/recolhido e mobile).',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '4.1.2 Nome, Papel, Valor — rótulos exatos',
                  description:
                      'Os botões-ícone estruturais anunciam exatamente '
                      '“Buscar” (lupa do recolhido e gatilho da gaveta), '
                      '“Abrir menu” (barra inferior) e “Assistente” '
                      '(desktop e mobile elevado). Itens/destinos '
                      'anunciam seu label — ou semanticsLabel quando '
                      'fornecido —; utilitários anunciam label, ou '
                      'activeLabel quando ativos; o perfil anuncia o '
                      'nome do usuário.',
                ),
                UsageRule(
                  rule: '4.1.2 — estado só via Semantics(selected:)',
                  description:
                      'Destino atual (currentDestinationId prevalece '
                      'sobre item.selected), utilitário active, '
                      'assistente aberto (assistantIsOpen) e entrada '
                      'destacada da paleta expõem selected; grupo '
                      'expansível e popup do perfil expõem expanded. '
                      'Nenhum estado é comunicado só por cor.',
                ),
                UsageRule(
                  rule: '2.1.1 Teclado — atalhos e precedência de camadas',
                  description:
                      'Com TrSidebarShortcuts na raiz: Ctrl+K alterna a '
                      'paleta, Ctrl+J emite a intenção do assistente e '
                      'Escape fecha a camada mais alta nesta ordem: '
                      'paleta → popup do perfil → gaveta. O Escape '
                      'local do popup (foco dentro dele) vence o '
                      'wrapper; sem camada aberta, o Escape não é '
                      'consumido e segue para os handlers do app.',
                ),
                UsageRule(
                  rule:
                      '2.4.7 Foco Visível — foco devolvido ao fechar (CT-030)',
                  description:
                      'Abrir a paleta foca o campo de busca (setas movem '
                      'o destaque, Enter seleciona); fechar — por '
                      'Escape, seleção ou .closePalette() — devolve o '
                      'foco ao gatilho de busca de origem. É o '
                      'comportamento assertado pelo CT-030: labels '
                      'Buscar/Abrir menu/Assistente exatos e '
                      'hasFocus no gatilho após o Escape, em desktop '
                      'e em 390px.',
                ),
                UsageRule(
                  rule: '1.3.1 Informações e Relações — recolhido semântico',
                  description:
                      'Grupos colapsáveis usam TrCollapsible, que '
                      'exclui foco e semântica dos filhos quando '
                      'recolhidos, e expõem Semantics(expanded) no '
                      'cabeçalho. No modo recolhido, o Tooltip '
                      'complementa o nome acessível — não o substitui. '
                      'badgeText é apenas visual (só expandido) e nunca '
                      'carrega informação exclusiva.',
                ),
                UsageRule(
                  rule: '2.5.8 Tamanho do Alvo — superfícies a partir de 48dp',
                  description:
                      'Botões da barra inferior, seções da gaveta, '
                      'voltar/fechar e destinos mobile são construídos '
                      'com áreas mínimas de toque (48dp), incluindo o '
                      'assistente elevado na barra.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description:
                'Recomendações para manter os rótulos e o foco corretos '
                'ao integrar a sidebar.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Informe semanticsLabel quando o rótulo visível for ambíguo',
                  description:
                      'Itens com label curto ou ícone genérico devem '
                      'ganhar semanticsLabel descritivo; ele substitui '
                      'o label no nome acessível em todos os modos, '
                      'inclusive na barra inferior mobile.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Mantenha um gatilho visível para cada atalho',
                  description:
                      'Ctrl+K/Ctrl+J são reforço de teclado, não o único '
                      'caminho: preserve o campo/lupa de busca e o '
                      'botão Assistente visíveis (evite desligar '
                      'searchEnabled ou omitir onAssistantToggle sem '
                      'alternativa equivalente).',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não comunique estado só por cor ou badge',
                  description:
                      'Seleção, pausa ativa e assistente aberto já são '
                      'expostos via Semantics(selected:); não dependa '
                      'de badgeText ou da cor do ícone para decidir '
                      'qual destino está ativo.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não desligue os atalhos sem caminho de teclado equivalente',
                  description:
                      'enablePaletteShortcut, enableAssistantShortcut '
                      'e enableEscapeToDismiss só devem ser desligados '
                      'se o app oferecer os mesmos gestos por outra '
                      'superfície focável — caso contrário, feche a '
                      'paleta/gaveta pelo controller e devolva o foco '
                      'ao gatilho.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

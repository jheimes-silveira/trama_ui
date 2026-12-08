import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrSkeleton].
class SkeletonAccessibilityPage extends StatelessWidget {
  /// Creates a [SkeletonAccessibilityPage].
  const SkeletonAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrSkeleton — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para skeletons: redução de movimento, '
          'anúncio de carregamento e contraste nos temas claro e escuro.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description:
                'Skeleton pulsing via skeletonizer com suporte a movimento reduzido.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '2.3.3 Animações a partir de Interações',
                  description:
                      'Respeita MediaQuery.disableAnimations removendo o pulso quando movimento reduzido está ativo.',
                ),
                UsageRule(
                  rule: '4.1.3 Mensagens de Status',
                  description:
                      'Combine o skeleton com Semantics(liveRegion: true, label: "Carregando…") para anunciadores de tela.',
                ),
                UsageRule(
                  rule: '1.4.11 Contraste Não Textual',
                  description:
                      'Usa tokens surfaceVariant/surfaceContainerHighest do TrTheme adaptados ao claro e escuro.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description:
                'Recomendações de acessibilidade ao integrar TrSkeleton.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Anuncie o carregamento para leitores de tela',
                  description:
                      'O skeleton visual não é anunciado por padrão. Adicione uma '
                      'região viva com o rótulo "Carregando…" próximo ao skeleton.',
                  code: '''
Semantics(
  liveRegion: true,
  label: 'Carregando conteúdo',
  child: TrSkeleton(
    enabled: isLoading,
    child: Content(),
  ),
)''',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Respeite movimento reduzido do sistema',
                  description:
                      'Quando MediaQuery.disableAnimations estiver ativo, o pulso '
                      'do skeleton deve ser pausado automaticamente.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não skeletonize controles interativos principais',
                  description:
                      'Evite colocar foco ou botões principais em modo skeleton; '
                      'leitores de tela podem anunciar conteúdo pulsing sem contexto.',
                  code: '''
// Evite foco dentro do skeleton durante o loading:
// TrSkeleton(enabled: true, child: TrButton(...))
''',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use cores com baixo contraste fora do tema',
                  description:
                      'Derive sempre as cores de TrTheme.colors.surfaceVariant; '
                      'cores fixas quebram a leitura no modo escuro.',
                  code: '''
// Prefira tokens do tema:
Container(color: ds.colors.surfaceVariant)''',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

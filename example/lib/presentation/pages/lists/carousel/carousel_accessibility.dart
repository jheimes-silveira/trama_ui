import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrCarouselSlider].
class CarouselAccessibilityPage extends StatelessWidget {
  /// Creates a [CarouselAccessibilityPage].
  const CarouselAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrCarouselSlider — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para conteúdo rotativo, movimento e contraste.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Garantias aplicadas ao carrossel de banners.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '2.2.2 Pausar, Parar, Ocultar',
                  description:
                      'O auto-play só é habilitado com mais de um item; prefira poucos slides e conteúdo não essencial para reduzir impacto.',
                ),
                UsageRule(
                  rule: '1.4.3 Contraste (Mínimo)',
                  description:
                      'O overlay aplica gradiente de scrim para manter o texto legível sobre imagens coloridas.',
                ),
                UsageRule(
                  rule: '1.1.1 Conteúdo Não Textual',
                  description:
                      'Forneça texto alternativo ou descrição textual para banners puramente visuais.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações para conteúdo rotativo acessível.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Garanta contraste do overlay sobre qualquer slide',
                  description:
                      'Use as cores de container do TrTheme e verifique o contraste do headline/subhead.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não coloque ações essenciais apenas em slides rotativos',
                  description:
                      'Usuários que leem com calma podem perder o momento de interagir com o slide.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

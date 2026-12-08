import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrCarouselSlider].
class CarouselOverviewPage extends StatefulWidget {
  /// Creates a [CarouselOverviewPage].
  const CarouselOverviewPage({super.key});

  @override
  State<CarouselOverviewPage> createState() => _CarouselOverviewPageState();
}

class _CarouselOverviewPageState extends State<CarouselOverviewPage> {
  int _itemCount = 3;
  bool _showOverlay = true;

  List<Widget> _banners(TrTheme ds) {
    const titles = <String>[
      'Bem-vindo ao Trama UI',
      'LCDPR Simplificada',
      'Suporte Especializado',
      'Relatórios em Tempo Real',
      'Integrações Fiscais',
    ];
    const subtitles = <String>[
      'Gestão contábil inteligente para produtores rurais',
      'Declaração de ativos digitais facilitada',
      'Equipe pronta para ajudar você',
      'Acompanhe indicadores no painel',
      'Conecte-se ao ecossistema contábil',
    ];
    final colors = <Color>[
      ds.colors.primaryContainer,
      ds.colors.secondaryContainer,
      ds.colors.tertiaryContainer,
      ds.colors.surfaceContainerHighest,
      ds.colors.primaryContainer,
    ];
    final onColors = <Color>[
      ds.colors.onPrimaryContainer,
      ds.colors.onSecondaryContainer,
      ds.colors.onTertiaryContainer,
      ds.colors.onSurface,
      ds.colors.onPrimaryContainer,
    ];
    return List<Widget>.generate(_itemCount, (index) {
      return Container(
        color: colors[index % colors.length],
        alignment: Alignment.center,
        padding: EdgeInsets.all(ds.spacing.lg),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              titles[index % titles.length],
              textAlign: TextAlign.center,
              style: ds.typography.headlineSmall.copyWith(
                color: onColors[index % onColors.length],
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: ds.spacing.xs),
            Text(
              subtitles[index % subtitles.length],
              textAlign: TextAlign.center,
              style: ds.typography.bodyMedium.copyWith(
                color: onColors[index % onColors.length],
              ),
            ),
          ],
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrCarouselSlider',
      description:
          'Carrossel de banners com auto-play (quando há mais de 1 item), '
          'overlay opcional de headline/subhead e indicador de dots.',
      componentPath: 'lib/src/components/tr_carousel_slider.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Ajuste a quantidade de banners e a exibição do overlay de texto.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      for (final count in const <int>[1, 3, 5])
                        TrButton(
                          label: '$count banner${count > 1 ? 's' : ''}',
                          variant: _itemCount == count
                              ? TrButtonVariant.primary
                              : TrButtonVariant.outline,
                          onPressed: () => setState(() => _itemCount = count),
                        ),
                      TrButton(
                        label: _showOverlay
                            ? 'Overlay: Ligado'
                            : 'Overlay: Desligado',
                        variant: TrButtonVariant.outline,
                        onPressed: () =>
                            setState(() => _showOverlay = !_showOverlay),
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  TrCarouselSlider(
                    headline: _showOverlay ? 'Gestão Contábil Inteligente' : null,
                    subhead:
                        _showOverlay ? 'Simplifique sua vida financeira' : null,
                    items: _banners(ds),
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Onde usar e onde não usar',
            description:
                'Diretrizes para aplicar carrosséis com foco e sem prejuízo de conteúdo.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use para destaques e campanhas de baixa densidade informativa',
                  description:
                      'Banners promocionais, onboarding e mensagens de contexto funcionam bem quando o conteúdo é visual e escaneável.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Mantenha no máximo 5 slides e headline curta',
                  description:
                      'Poucos slides mantêm a taxa de visualização; textos com até duas linhas evitam cortes no overlay.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Prefira um único item quando não há alternância real',
                  description:
                      'Com um único item o carrossel não entra em auto-play nem exibe dots, evitando ruído visual.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não esconda informação essencial apenas em slides rotativos',
                  description:
                      'Conteúdo crítico pode passar despercebido; use seções fixas para dados que o usuário precisa consultar.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use para formulários ou fluxos com ação',
                  description:
                      'Interações dentro de slides rotativos atrapalham o preenchimento; prefira páginas dedicadas.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description:
                'Cenários de produção com banners de onboarding e destaques de produto.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Onboarding do app',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.sm),
                      TrCarouselSlider(
                        headline: 'Bem-vindo',
                        subhead: 'Conheça os recursos principais',
                        items: _banners(ds),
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
                        'Destaque de produto único',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.sm),
                      TrCarouselSlider(items: _banners(ds).take(1).toList()),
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

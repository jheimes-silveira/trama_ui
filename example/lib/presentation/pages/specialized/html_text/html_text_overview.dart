import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrHtmlText].
class HtmlTextOverviewPage extends StatefulWidget {
  /// Creates a [HtmlTextOverviewPage].
  const HtmlTextOverviewPage({super.key});

  @override
  State<HtmlTextOverviewPage> createState() => _HtmlTextOverviewPageState();
}

class _HtmlTextOverviewPageState extends State<HtmlTextOverviewPage> {
  bool _asHtml = true;

  static const String _htmlSample =
      '<p>Camiseta <strong>Algodão Premium</strong> com '
      '<em>modelagem confortável</em>. Disponível em '
      '<a href="https://exemplo.com">5 cores</a>.</p>';

  static const String _plainSample =
      'Camiseta Algodão Premium com modelagem confortável e acabamento '
      'reforçado nas costuras.';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrHtmlText',
      description:
          'Renderiza textos que podem conter HTML (ex.: descrições vindas da '
          'API) usando flutter_html. Texto sem tags é exibido como texto puro e '
          'seguro, e links herdam a cor primária do TrTheme.',
      componentPath: 'lib/src/components/html_text/tr_html_text.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Alterne entre conteúdo com marcação HTML e texto puro.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      TrButton(
                        label: 'HTML',
                        variant: _asHtml
                            ? TrButtonVariant.primary
                            : TrButtonVariant.outline,
                        onPressed: () => setState(() => _asHtml = true),
                      ),
                      TrButton(
                        label: 'Texto puro',
                        variant: !_asHtml
                            ? TrButtonVariant.primary
                            : TrButtonVariant.outline,
                        onPressed: () => setState(() => _asHtml = false),
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  TrHtmlText(
                    data: _asHtml ? _htmlSample : _plainSample,
                    style: ds.typography.bodyMedium.copyWith(
                      color: ds.colors.onSurface,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Onde usar e onde não usar',
            description:
                'Diretrizes para exibir conteúdo rico com segurança.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use para descrições vindas da API',
                  description:
                      'Campos como descrição de produto ou termos legais costumam trazer marcação HTML pronta.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Deixe o style vir do TrTheme',
                  description:
                      'Passe ds.typography.bodyMedium para manter tipografia e contraste coerentes nos dois temas.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Limite linhas com maxLines quando o espaço é curto',
                  description:
                      'Em grades e cards, maxLines evita alturas imprevisíveis e mantém o layout estável.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use para textos que você controla',
                  description:
                      'Se você escreve o texto no app, use Text diretamente; HTML adiciona custo sem benefício.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não confie em HTML para layout complexo',
                  description:
                      'TrHtmlText é para texto rico, não para compor telas inteiras com tabelas e grids.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description: 'Descrição de produto com destaque e link.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      TrIcon(
                        TrIcons.fileText,
                        size: 20,
                        color: ds.colors.primary,
                      ),
                      SizedBox(width: ds.spacing.sm),
                      Expanded(
                        child: Text(
                          'Descrição do Produto',
                          style: ds.typography.titleSmall.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.sm),
                  TrHtmlText(
                    data: _htmlSample,
                    style: ds.typography.bodyMedium.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrHtmlText] and its helper functions.
class HtmlTextVariantsPage extends StatelessWidget {
  /// Creates a [HtmlTextVariantsPage].
  const HtmlTextVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrHtmlText — Variantes',
      description: 'Conteúdo com tags, texto puro, entidades HTML e helpers utilitários.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Texto com Marcação HTML',
            description: 'Negrito, itálico, lista e link derivados do TrTheme.',
            child: TrCard(
              child: TrHtmlText(
                data:
                    '<p>O <strong>frete</strong> é '
                    '<em>gratuito</em> acima de R\$ 199.</p>'
                    '<ul><li>Entrega em 3 dias úteis</li>'
                    '<li>Troca em até 30 dias</li></ul>',
                style: ds.typography.bodyMedium.copyWith(
                  color: ds.colors.onSurface,
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Texto Puro (sem tags)',
            description: 'Conteúdo sem marcação é exibido como Text comum.',
            child: TrCard(
              child: TrHtmlText(
                data: 'Descrição simples sem nenhuma tag HTML.',
                style: ds.typography.bodyMedium.copyWith(
                  color: ds.colors.onSurface,
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Entidades HTML (Nuvemshop)',
            description:
                'Campos com &lt;p&gt; são decodificados antes da renderização.',
            child: TrCard(
              child: TrHtmlText(
                data:
                    '&lt;p&gt;Conteúdo &lt;strong&gt;escapado&lt;/strong&gt; '
                    'vindo da API.&lt;/p&gt;',
                style: ds.typography.bodyMedium.copyWith(
                  color: ds.colors.onSurface,
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'MaxLines com Ellipsis',
            description: 'Ideal para prévias curtas em cards e grades.',
            child: TrCard(
              child: TrHtmlText(
                data:
                    '<p>Texto longo que precisa ser truncado após algumas '
                    'linhas para preservar a altura do card na grade de '
                    'produtos sem quebrar o layout.</p>',
                style: ds.typography.bodyMedium.copyWith(
                  color: ds.colors.onSurface,
                ),
                maxLines: 2,
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Modos de entrada suportados pelo componente.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'HTML com tags',
                  description:
                      'Renderizado pelo parser interno (package:html).',
                ),
                VariantItem(
                  name: 'Texto puro',
                  description: 'Exibido como Text (caminho rápido).',
                ),
                VariantItem(
                  name: 'Entidades escapadas',
                  description: 'trHtmlDecodeEntities converte &lt;p&gt; etc.',
                ),
                VariantItem(
                  name: 'Truncado',
                  description: 'maxLines + ellipsis em prévias.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrPdfViewer].
class PdfViewerAccessibilityPage extends StatelessWidget {
  /// Creates a [PdfViewerAccessibilityPage].
  const PdfViewerAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrPdfViewer — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para visualização de documentos e alternativas.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Requisitos relevantes para leitura de documentos.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '1.1.1 Conteúdo Não Textual',
                  description:
                      'PDFs são conteúdo não textual; forneça uma descrição textual ou versão acessível quando possível.',
                ),
                UsageRule(
                  rule: '2.1.1 Teclado',
                  description:
                      'A navegação entre páginas deve ser acionável por teclado, não apenas por gesto.',
                ),
                UsageRule(
                  rule: '1.4.3 Contraste (Mínimo)',
                  description:
                      'A toolbar e mensagens usam cores do TrTheme, mantendo contraste nos dois temas.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações de uso acessível.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Ofereça download ou abertura externa do documento',
                  description:
                      'Alternativas garantem acesso quando a visualização embutida não é acessível.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não dependa apenas de gestos de zoom/scroll',
                  description:
                      'Forneça controles explícitos de navegação e zoom.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrDocumentViewer].
class DocumentViewerAccessibilityPage extends StatelessWidget {
  /// Creates a [DocumentViewerAccessibilityPage].
  const DocumentViewerAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrDocumentViewer — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para visualização de documentos e imagens.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Requisitos relevantes para conteúdo não textual.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '1.1.1 Conteúdo Não Textual',
                  description:
                      'Documentos e imagens são conteúdo não textual; ofereça descrição ou versão acessível.',
                ),
                UsageRule(
                  rule: '2.1.1 Teclado',
                  description:
                      'Fechar e navegar devem ser acionáveis por teclado, não apenas por gesto.',
                ),
                UsageRule(
                  rule: '1.4.3 Contraste (Mínimo)',
                  description:
                      'A barra superior e as mensagens mantêm contraste adequado sobre o fundo escuro.',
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
                  title: 'Forneça um rótulo textual do documento',
                  description:
                      'O nome do arquivo na barra superior ajuda a orientar leitores de tela.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não dependa apenas de gestos de zoom',
                  description:
                      'Ofereça controles explícitos de zoom e reset.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

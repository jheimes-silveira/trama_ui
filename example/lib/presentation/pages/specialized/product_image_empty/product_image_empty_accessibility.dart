import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrProductImageEmpty].
class ProductImageEmptyAccessibilityPage extends StatelessWidget {
  /// Creates a [ProductImageEmptyAccessibilityPage].
  const ProductImageEmptyAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrProductImageEmpty — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para imagens ausentes e alternativas textuais.',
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
                      'A ilustração expõe o rótulo semântico "Sem imagem do produto" para leitores de tela.',
                ),
                UsageRule(
                  rule: '1.4.11 Contraste Não Textual',
                  description:
                      'O ícone de fallback usa cores do TrTheme com contraste adequado nos dois temas.',
                ),
                UsageRule(
                  rule: '4.1.2 Nome, Papel, Valor',
                  description:
                      'A área reservada comunica o estado de ausência de imagem sem depender só da cor.',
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
                  title: 'Mantenha um rótulo semântico claro',
                  description:
                      'Informe que a imagem está ausente; não deixe a área muda para leitores de tela.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use o placeholder como informação principal',
                  description:
                      'A ausência de imagem não deve ocultar dados essenciais do produto.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

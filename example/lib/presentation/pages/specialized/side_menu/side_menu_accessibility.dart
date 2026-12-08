// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for the domain-exclusive [TrSideMenu].
class SideMenuAccessibilityPage extends StatelessWidget {
  /// Creates a [SideMenuAccessibilityPage].
  const SideMenuAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrSideMenu — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para navegação lateral e estados ativos.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Requisitos relevantes para menus laterais.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '2.1.1 Teclado',
                  description:
                      'Itens de menu são focáveis e acionáveis por teclado, com estado selecionado anunciado.',
                ),
                UsageRule(
                  rule: '2.4.7 Foco Visível',
                  description:
                      'O item ativo recebe destaque de cor de fundo e texto para indicar o foco/seleção.',
                ),
                UsageRule(
                  rule: '1.4.3 Contraste (Mínimo)',
                  description:
                      'Ícones e textos derivam do TrTheme, mantendo contraste nos dois temas.',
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
                  title: 'Garanta modo compacto com rótulos acessíveis',
                  description:
                      'No modo compacto, mantenha o rótulo do item acessível por leitor de tela.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não dependa apenas do badge para sinalizar novidade',
                  description:
                      'Combine badge com rótulo textual ou ícone para não depender apenas de cor.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

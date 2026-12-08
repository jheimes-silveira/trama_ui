import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrAvatar].
class AvatarAccessibilityPage extends StatelessWidget {
  /// Creates an [AvatarAccessibilityPage].
  const AvatarAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrAvatar — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para texto alternativo em imagens, contraste de iniciais e dimensões mínimas.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description:
                'Garantias automáticas para leitores de tela e baixa visão.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '1.1.1 Conteúdo Não Textual',
                  description:
                      'Forneça semanticsLabel descritivo quando o avatar representar um usuário ou entidade relevante.',
                ),
                UsageRule(
                  rule: '1.4.3 Contraste Mínimo',
                  description:
                      'Pares onSurface / surfaceContainerHighest garantem leitura nítida de iniciais em claro e escuro.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações de uso em listas e perfis.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                const DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Sempre defina um fallback legível junto de imagens remotas',
                  description:
                      'Garante identidade visual mesmo offline ou durante falha de carregamento.',
                  example: TrAvatar(
                    size: 40,
                    fallback: Text('JD'),
                    semanticsLabel: 'Avatar de João Duarte',
                  ),
                ),
                const DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não coloque textos longos como fallback',
                  description:
                      'Limite o fallback textual a 1 ou 2 iniciais para evitar cortes em avatares pequenos.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

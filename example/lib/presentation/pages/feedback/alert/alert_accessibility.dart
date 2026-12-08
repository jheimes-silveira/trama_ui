import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrAlert].
class AlertAccessibilityPage extends StatelessWidget {
  /// Creates an [AlertAccessibilityPage].
  const AlertAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrAlert — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para live regions, contraste semântico em claro '
          'e escuro, redundância visual (cor + ícone) e tolerância a TextScaler 2.0x.',
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description:
                'Garantias nativas do TrAlert para leitores de tela e baixa visão.',
            child: Column(
              children: <Widget>[
                UsageRule(
                  rule: '4.1.3 Mensagens de Status',
                  description:
                      'Envolve o alerta em Semantics(container: true, liveRegion: true) '
                      'para anúncio imediato em TalkBack e VoiceOver sem roubar o foco.',
                ),
                UsageRule(
                  rule: '1.4.3 Contraste Mínimo',
                  description:
                      'Usa pares onSurface/surface, onErrorContainer/errorContainer, '
                      'onWarningContainer/warningContainer e onSuccessContainer/successContainer '
                      'em temas claro e escuro.',
                ),
                UsageRule(
                  rule: '1.4.1 Uso de Cor',
                  description:
                      'Cada variante combina cor semântica com um ícone distinto '
                      '(info, error, warning, checkCircle), não dependendo apenas da cor.',
                ),
                UsageRule(
                  rule: '1.4.4 Redimensionamento de Texto',
                  description:
                      'A coluna de texto é envolvida em Expanded, permitindo quebra de '
                      'linha fluida sem overflow mesmo em telas de 320px com TextScaler 2.0x.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações para alertas claros e acessíveis.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Informe semanticsLabel quando o título for composto ou abreviado',
                  description:
                      'Se title/subtitle contiverem siglas, códigos ou ícones inline, '
                      'forneça semanticsLabel com uma frase natural para leitura contínua.',
                  example: TrAlert.warning(
                    title: Text('NF-e pendente'),
                    subtitle: Text('Certificado A1 expira em 5d.'),
                    semanticsLabel:
                        'Aviso: Nota Fiscal Eletrônica pendente. O certificado A1 expira em 5 dias.',
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Preserve a redundância entre cor e ícone semântico',
                  description:
                      'Mantenha o ícone padrão da variante ou forneça um ícone '
                      'igualmente reconhecível para usuários com daltonismo.',
                  example: TrAlert.destructive(
                    title: Text('Conexão perdida'),
                    subtitle: Text('Tentando reconectar automaticamente.'),
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não coloque textos longos em Row sem Expanded dentro de title',
                  description:
                      'Ao passar um widget customizado em title ou subtitle, garanta '
                      'que textos possam quebrar linha para não estourar com fontes ampliadas.',
                  code:
                      '// Evite:\n'
                      'TrAlert(title: Row(children: [Text(\'Texto muito longo sem flex\')]))\n\n'
                      '// Prefira:\n'
                      'TrAlert(title: Text(\'Texto longo com quebra automática\'))',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

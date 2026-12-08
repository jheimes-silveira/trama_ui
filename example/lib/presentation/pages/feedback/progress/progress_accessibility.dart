import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrProgress].
class ProgressAccessibilityPage extends StatelessWidget {
  /// Creates a [ProgressAccessibilityPage].
  const ProgressAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrProgress — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para anúncio percentual, movimento reduzido, '
          'direção de leitura (LTR/RTL) e contraste nos temas claro e escuro.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description:
                'Suporte nativo a leitores de tela, movimento reduzido e alto contraste.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '4.1.2 Nome, Papel, Valor',
                  description:
                      'Envolve o indicador em Semantics(container: true, label: semanticsLabel, value: "X%") '
                      'quando determinado, permitindo que TalkBack e VoiceOver anunciem o percentual.',
                ),
                UsageRule(
                  rule: '2.3.3 Animações a partir de Interações',
                  description:
                      'Respeita MediaQuery.maybeDisableAnimationsOf(context): pausa o loop indeterminado '
                      'e renderiza um quadro estático quando movimento reduzido está ativo.',
                ),
                UsageRule(
                  rule: '1.4.11 Contraste Não Textual',
                  description:
                      'Trilha surfaceContainerHighest e preenchimento primary herdados do TrTheme '
                      'garantem leitura nítida tanto no tema claro quanto no tema escuro.',
                ),
                UsageRule(
                  rule: '1.3.1 Informações e Relações',
                  description:
                      'A barra linear usa AlignmentDirectional e respeita Directionality (LTR/RTL) '
                      'tanto no preenchimento determinado quanto no deslocamento indeterminado.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description:
                'Recomendações de acessibilidade ao integrar TrProgress em fluxos reais.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Informe semanticsLabel em operações assíncronas',
                  description:
                      'Descreva o contexto da tarefa (ex.: "Enviando anexo") para que '
                      'usuários de leitores de tela saibam o que está em andamento.',
                  code: '''
const TrProgress.linear(
  value: 0.45,
  semanticsLabel: 'Enviando anexo fiscal',
)''',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Combine cor semântica com texto explícito',
                  description:
                      'Não dependa apenas de cor (ex.: vermelho ou amarelo) para indicar '
                      'limite de cota; acompanhe o indicador com percentual ou legenda.',
                  example: Row(
                    children: <Widget>[
                      Expanded(
                        child: TrProgress.linear(
                          value: 0.9,
                          style: TrProgressStyle.inherit(ds).copyWith(
                            fillColor: ds.colors.warning,
                          ),
                          semanticsLabel: 'Uso de cota em 90%',
                        ),
                      ),
                      SizedBox(width: ds.spacing.sm),
                      Text(
                        '90% usado',
                        style: ds.typography.labelSmall.copyWith(
                          color: ds.colors.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não deixe barra indeterminada ativa fora de tela',
                  description:
                      'Desmonte o widget ou alterne para value: 1.0 ao concluir a tarefa '
                      'para evitar consumo desnecessário de bateria e anúncios desatualizados.',
                  code: '''
// Ao finalizar, substitua o estado indeterminado por concluído ou remova-o:
TrProgress.linear(
  value: isDone ? 1.0 : null,
  semanticsLabel: isDone ? 'Sincronização concluída' : 'Sincronizando',
)''',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use cores de preenchimento com baixo contraste na trilha',
                  description:
                      'Evite customizar fillColor com tons muito próximos de trackColor; '
                      'prefira sempre tokens semânticos de TrTheme.colors.',
                  code: '''
// Evite cores fixas sem contraste garantido no tema escuro:
// fillColor: Colors.grey.shade300

// Prefira tokens do tema:
TrProgressStyle.inherit(ds).copyWith(fillColor: ds.colors.primary)''',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

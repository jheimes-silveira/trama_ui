import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../app_router.dart';
import '../../widgets/do_and_dont_widgets.dart';
import '../../widgets/documentation_widgets.dart';
import 'introduction_widgets.dart';

/// Página que prova os 4 pilares do Design System em cenários reais do tipo
/// Faça vs. Evite, com exemplos práticos interativos.
class PrinciplesPage extends StatelessWidget {
  /// Cria uma [PrinciplesPage].
  const PrinciplesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'Princípios de Design',
      description:
          'Um princípio é uma decisão prévia sobre como decidir: quando a dúvida '
          'aparece no meio da tela, ele indica o caminho certo sem precisar '
          'reinventar a resposta. Abaixo, cada pilar é provado em uma situação '
          'real — o que fazer, o que evitar e o porquê.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Acessibilidade',
            description:
                'Todos os componentes seguem as diretrizes WCAG 2.1: foco visível, '
                'labels para leitores de tela e alvos tocáveis reais.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DoAndDontList(
                  items: [
                    DoAndDontItem(
                      type: DoAndDontType.do_,
                      title: 'Use componentes com foco e semântica reais',
                      description:
                          'TrTextField e TrButton já nascem com label, foco visível '
                          'e semântica de botão/campo. Teste com o teclado: tudo '
                          'precisa ser alcançável sem o mouse.',
                      example: Material(
                        color: Colors.transparent,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const TrTextField(
                              label: Text('Nome completo'),
                              hint: 'Digite seu nome',
                            ),
                            SizedBox(height: ds.spacing.md),
                            TrButton(
                              label: 'Enviar formulário',
                              onPressed: () {},
                            ),
                          ],
                        ),
                      ),
                      code:
                          "TrButton(label: 'Enviar formulário', onPressed: _enviar)",
                    ),
                    DoAndDontItem(
                      type: DoAndDontType.dont_,
                      title: 'Área clicável crua sem foco nem semântica',
                      description:
                          'Container + GestureDetector responde ao toque, mas é '
                          'invisível ao teclado e a leitores de tela: não recebe '
                          'foco, não anuncia ação e não tem estado pressionado.',
                      example: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Antipadrão didático — toque e perceba: '
                            'nada anuncia a ação',
                            style: ds.typography.labelLarge.copyWith(
                              color: ds.colors.error,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: ds.spacing.sm),
                          const _CrudeTapArea(),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: ds.spacing.md),
                const BuiltWithChips(
                  items: [
                    ('Botão', '/${AppRoutes.button}'),
                    ('Campo de texto', '/${AppRoutes.textField}'),
                  ],
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Consistência',
            description:
                'Interface uniforme em toda a aplicação: mesmas cores, ritmos e '
                'formas vindos dos tokens do tema, nunca de valores soltos.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DoAndDontList(
                  items: [
                    DoAndDontItem(
                      type: DoAndDontType.do_,
                      title: 'Monte a tela só com tokens do tema',
                      description:
                          'Cores, espaçamentos, raios e tipografia saem de '
                          'TrTheme.of(context). Ao trocar o tema, a tela acompanha '
                          'sem tocar numa linha de layout.',
                      example: Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(ds.spacing.md),
                        decoration: BoxDecoration(
                          color: ds.colors.primaryContainer,
                          borderRadius: ds.borderRadius.md,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Título com token de tipografia',
                              style: ds.typography.titleMedium.copyWith(
                                color: ds.colors.onPrimaryContainer,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: ds.spacing.xs),
                            Text(
                              'Espaçamento e cor definidos pelo tema.',
                              style: ds.typography.bodySmall.copyWith(
                                color: ds.colors.onPrimaryContainer,
                              ),
                            ),
                            SizedBox(height: ds.spacing.md),
                            TrButton(
                              label: 'Salvar alterações',
                              onPressed: () {},
                            ),
                          ],
                        ),
                      ),
                    ),
                    DoAndDontItem(
                      type: DoAndDontType.dont_,
                      title: 'Cor e espaçamento hardcoded na tela',
                      description:
                          'Valores fixos como Color(0xFF...) e padding solto '
                          'parecem certos hoje, mas divergem silenciosamente ao '
                          'trocar o tema ou o modo escuro.',
                      example: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(13),
                            decoration: BoxDecoration(
                              color: const Color(0xFF6750A4),
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: const Text(
                              'Azul pensado para um tema que não é o atual',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          SizedBox(height: ds.spacing.sm),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF6750A4),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 17,
                                vertical: 9,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(7),
                              ),
                            ),
                            child: const Text(
                              'Botão com cor fixa',
                              style: TextStyle(fontSize: 13),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: ds.spacing.md),
                const BuiltWithChips(
                  items: [
                    ('Botão', '/${AppRoutes.button}'),
                    ('Card', '/${AppRoutes.card}'),
                  ],
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Performance',
            description:
                'Componentes enxutos para renderização eficiente: const onde '
                'couber, poucos rebuilds e nada de árvore inflada à toa.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DoAndDontList(
                  items: [
                    DoAndDontItem(
                      type: DoAndDontType.do_,
                      title: 'Composição leve com widgets const',
                      description:
                          'Filhos constantes não são reconstruídos a cada frame. '
                          'Uma lista enxuta de itens const mantém a tela fluida '
                          'mesmo em dispositivos modestos.',
                      example: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const _LightRow(label: 'Item um'),
                          SizedBox(height: ds.spacing.xs),
                          const _LightRow(label: 'Item dois'),
                          SizedBox(height: ds.spacing.xs),
                          const _LightRow(label: 'Item três'),
                          SizedBox(height: ds.spacing.md),
                          TrButton(label: 'Recarregar itens', onPressed: () {}),
                        ],
                      ),
                    ),
                    DoAndDontItem(
                      type: DoAndDontType.dont_,
                      title: 'Aninhamento excessivo sem necessidade',
                      description:
                          'Cada Container/Padding desnecessário é um layout a '
                          'calcular. Empilhar camadas só por hábito custa frames — '
                          'o exemplo abaixo é propositalmente exagerado.',
                      example: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              border: Border.all(color: ds.colors.error),
                            ),
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  child: Container(
                                    padding: const EdgeInsets.all(4),
                                    child: Container(
                                      padding: const EdgeInsets.all(8),
                                      color: ds.colors.errorContainer,
                                      child: Text(
                                        '5 níveis de Container para mostrar um texto',
                                        style: ds.typography.bodySmall.copyWith(
                                          color: ds.colors.onErrorContainer,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: ds.spacing.sm),
                          Text(
                            'Ruim também é reconstruir a árvore inteira a cada '
                            'tecla digitada. Isole o estado no menor widget possível.',
                            style: ds.typography.bodySmall.copyWith(
                              color: ds.colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Composição',
            description:
                'Componentes modulares que se combinam para criar interfaces '
                'complexas sem reescrever o que já existe.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DoAndDontList(
                  items: [
                    DoAndDontItem(
                      type: DoAndDontType.do_,
                      title: 'Combine TrCard, TrTextField, botão e badge',
                      description:
                          'Cada peça resolve um problema e pode ser reutilizada em '
                          'outra tela. A composição fica declarativa, testável e '
                          'previsível.',
                      example: Material(
                        color: Colors.transparent,
                        child: TrCard(
                          child: Padding(
                            padding: EdgeInsets.all(ds.spacing.md),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        'Receber novidades',
                                        style: ds.typography.titleSmall
                                            .copyWith(
                                              fontWeight: FontWeight.bold,
                                            ),
                                      ),
                                    ),
                                    const TrBadge.secondary(
                                      child: Text('Newsletter'),
                                    ),
                                  ],
                                ),
                                SizedBox(height: ds.spacing.md),
                                const TrTextField(
                                  label: Text('E-mail'),
                                  hint: 'voce@empresa.com',
                                ),
                                SizedBox(height: ds.spacing.md),
                                TrButton(label: 'Assinar', onPressed: () {}),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    DoAndDontItem(
                      type: DoAndDontType.dont_,
                      title: 'Bloco monolítico sem reaproveitamento',
                      description:
                          'Tudo num widget só, sem peças reutilizáveis: qualquer '
                          'ajuste vira cirurgia e a próxima tela recomeça do zero.',
                      example: Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(ds.spacing.md),
                        decoration: BoxDecoration(
                          color: ds.colors.surfaceContainerHighest,
                          borderRadius: ds.borderRadius.sm,
                          border: Border.all(color: ds.colors.outlineVariant),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Monolito: título, campo e ação colados num bloco só',
                              style: ds.typography.titleSmall.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: ds.spacing.xs),
                            Text(
                              'Nenhuma parte pode ser reaproveitada em outra tela '
                              'sem copiar o bloco inteiro.',
                              style: ds.typography.bodySmall.copyWith(
                                color: ds.colors.onSurfaceVariant,
                              ),
                            ),
                            SizedBox(height: ds.spacing.sm),
                            Text(
                              'Rótulo: monolítico — sem reaproveitamento',
                              style: ds.typography.labelLarge.copyWith(
                                color: ds.colors.error,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: ds.spacing.md),
                const BuiltWithChips(
                  items: [
                    ('Card', '/${AppRoutes.card}'),
                    ('Badge', '/${AppRoutes.badge}'),
                    ('Botão', '/${AppRoutes.button}'),
                    ('Campo de texto', '/${AppRoutes.textField}'),
                  ],
                ),
              ],
            ),
          ),
          NextStepCard(
            title: 'Fundamentos — Cores',
            description:
                'Os tokens de cor que materializam os quatro pilares acima.',
            nextRoute: '/${AppRoutes.colors}',
          ),
        ],
      ),
    );
  }
}

/// Área clicável crua usada apenas como antipadrão didático do pilar de
/// Acessibilidade: sem foco, sem semântica e sem estado pressionado.
class _CrudeTapArea extends StatefulWidget {
  const _CrudeTapArea();

  @override
  State<_CrudeTapArea> createState() => _CrudeTapAreaState();
}

class _CrudeTapAreaState extends State<_CrudeTapArea> {
  int _taps = 0;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return GestureDetector(
      onTap: () => setState(() => _taps++),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(ds.spacing.md),
        decoration: BoxDecoration(
          color: ds.colors.surfaceContainerHighest,
          borderRadius: ds.borderRadius.sm,
          border: Border.all(color: ds.colors.outlineVariant),
        ),
        child: Text(
          'Simular ação — toques registrados: $_taps',
          style: ds.typography.bodyMedium,
        ),
      ),
    );
  }
}

class _LightRow extends StatelessWidget {
  const _LightRow({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: ds.spacing.md,
        vertical: ds.spacing.sm,
      ),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.sm,
      ),
      child: Text(label, style: ds.typography.bodyMedium),
    );
  }
}

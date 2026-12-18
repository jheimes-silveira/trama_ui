import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba **Acessibilidade** do [TrDivider].
final class DividerAccessibility extends ComponentAccessibilityTab<TrDivider> {
  /// Cria uma [DividerAccessibility].
  const DividerAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const <DocumentationWcagRule>[
    DocumentationWcagRule(
      criterion: '1.3.1',
      title: 'Informações e Relações',
      description:
          'Quando semanticsLabel é omitido, aplica ExcludeSemantics para não '
          'poluir leitores de tela com nós puramente decorativos.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Quando semanticsLabel é informado, expõe Semantics(container: true, '
          'label: semanticsLabel) para anunciar quebras estruturais '
          'relevantes.',
    ),
    DocumentationWcagRule(
      criterion: '1.4.11',
      title: 'Contraste Não Textual',
      description:
          'Usa TrColors.outlineVariant por padrão via '
          'TrDividerStyle.inherit(theme), garantindo visibilidade nos modos '
          'claro e escuro.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrDivider>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrDivider>(
      type: DoAndDontType.do_,
      title: 'Omita semanticsLabel em divisores puramente decorativos',
      description:
          'Por padrão (semanticsLabel: null), o TrDivider aplica '
          'ExcludeSemantics, permitindo que leitores de tela naveguem '
          'diretamente entre os conteúdos sem pausas desnecessárias.',
      code:
          '// Decorativo — ignorado por leitores de tela:\n'
          'const TrDivider.horizontal()',
    ),
    DocumentationDoAndDont<TrDivider>(
      type: DoAndDontType.do_,
      title: 'Informe semanticsLabel apenas em quebras estruturais relevantes',
      description:
          'Quando o divisor separa blocos de significado distinto (ex.: itens '
          'de cobrança e total final do pedido), um rótulo claro ajuda '
          'usuários de leitor de tela a perceber a mudança de seção.',
      example: DocumentationExample<TrDivider>(
        title: 'Quebra estrutural semântica',
        description: 'Anuncia a separação entre subtotal e total a pagar.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrDivider.horizontal(
            semanticsLabel: 'Separador do total do pedido',
            style: TrDividerStyle.inherit(ds)
                .copyWith(color: ds.colors.outline, width: 1.5),
          );
        },
        contextBuilder: (context, component) {
          final ds = TrTheme.of(context);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('Subtotal: R\$ 259,00', style: ds.typography.bodySmall),
              component,
              Text(
                'Total a pagar: R\$ 240,00',
                style: ds.typography.labelLarge.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          );
        },
      ),
    ),
    DocumentationDoAndDont<TrDivider>(
      type: DoAndDontType.do_,
      title: 'Use tokens de TrTheme para manter contraste nos temas claro e escuro',
      description:
          'Prefira colors.outlineVariant ou colors.outline via '
          'TrDividerStyle.inherit(theme) em vez de cores fixas, preservando a '
          'percepção visual em ambos os temas.',
      example: DocumentationExample<TrDivider>(
        title: 'Tokens de contraste do tema',
        description: 'Compara outlineVariant e outline no tema ativo.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrDivider(
            style: TrDividerStyle.inherit(ds)
                .copyWith(color: ds.colors.outline),
          );
        },
        contextBuilder: (context, component) {
          final ds = TrTheme.of(context);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'outlineVariant (padrão do tema)',
                style: ds.typography.bodySmall,
              ),
              const TrDivider(),
              SizedBox(height: ds.spacing.xs),
              Text('outline (maior contraste)', style: ds.typography.bodySmall),
              component,
            ],
          );
        },
      ),
    ),
    DocumentationDoAndDont<TrDivider>(
      type: DoAndDontType.dont_,
      title: 'Não adicione semanticsLabel em divisores repetitivos de listas',
      description:
          'Anunciar "Separador" entre cada linha de uma lista longa gera ruído '
          'cognitivo e atrasa a navegação por TalkBack/VoiceOver.',
      code:
          '// Evite repetir semanticsLabel em cada item da lista:\n'
          'ListView.separated(\n'
          '  itemCount: items.length,\n'
          '  separatorBuilder: (_, __) => const TrDivider(\n'
          '    semanticsLabel: \'Separador\', // Evite!\n'
          '  ),\n'
          '  itemBuilder: (_, index) => Text(items[index]),\n'
          ')',
    ),
    DocumentationDoAndDont<TrDivider>(
      type: DoAndDontType.dont_,
      title: 'Não use cores fixas ou com opacidade quase invisível no divisor',
      description:
          'Cores hardcodadas (ex.: Colors.black12) podem desaparecer no tema '
          'escuro e prejudicar usuários com baixa visão que dependem da '
          'separação visual.',
      code:
          '// Evite cores fixas que não adaptam ao tema escuro:\n'
          'TrDivider(\n'
          '  style: TrDividerStyle(\n'
          '    color: Colors.black12,\n'
          '    padding: EdgeInsets.zero,\n'
          '  ),\n'
          ')',
    ),
  ];
}

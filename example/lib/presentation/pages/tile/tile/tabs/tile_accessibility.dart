import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrTile`.
final class TileAccessibility extends ComponentAccessibilityTab<TrTile> {
  /// Cria uma [TileAccessibility].
  const TileAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '2.1.1',
      title: 'Teclado',
      description:
          'Tiles interativos usam TrTappable e respondem a Tab, Enter e Space.',
    ),
    DocumentationWcagRule(
      criterion: '2.5.8',
      title: 'Tamanho do Alvo',
      description:
          'TrTileStyle define minHeight padrão de 48px, garantindo alvo de '
          'toque confortável.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Expõe Semantics com enabled, selected, checked e semanticsLabel '
          'para leitores de tela.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrTile>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrTile>(
      type: DoAndDontType.do_,
      title: 'Forneça semanticsLabel quando title ou details forem simbólicos',
      description:
          'Ajuda leitores de tela a anunciar o significado completo da linha '
          'em uma única frase.',
      example: DocumentationExample<TrTile>(
        title: 'Tile com rótulo semântico explícito',
        description: 'Anuncia status e ação claramente.',
        componentBuilder: (context) => TrTile(
          prefix: const TrIcon(TrIcons.bell),
          title: const Text('Alertas'),
          details: const Text('3'),
          semanticsLabel: 'Alertas, 3 notificações não lidas',
          onPress: () {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrTile>(
      type: DoAndDontType.do_,
      title: 'Mantenha minHeight de pelo menos 44px em tiles interativos',
      description:
          'Preserva a área de toque recomendada para usuários em dispositivos '
          'móveis ou com baixa destreza motora.',
      code: '''
TrTileStyle.inherit(ds).copyWith(minHeight: 48)''',
    ),
    DocumentationDoAndDont<TrTile>(
      type: DoAndDontType.dont_,
      title: 'Não reduza minHeight para valores apertados em linhas clicáveis',
      description:
          'Linhas muito baixas aumentam toques acidentais em listas densas.',
      code: '''
// Evite alturas muito pequenas em tiles clicáveis:
TrTileStyle.inherit(ds).copyWith(minHeight: 24)''',
    ),
    DocumentationDoAndDont<TrTile>(
      type: DoAndDontType.dont_,
      title: 'Não dependa apenas de cor para indicar estado selecionado',
      description:
          'Combine selected: true com um ícone ou texto claro para usuários '
          'com daltonismo.',
      code: '''
// Combine selected com indicador visual em suffix:
TrTile(
  title: const Text('Plano Pro'),
  selected: isSelected,
  suffix: isSelected ? const TrIcon(TrIcons.check) : null,
  onPress: onSelect,
)''',
    ),
  ];
}

import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrBottomNavigationBar`.
final class BottomNavigationBarAccessibility
    extends ComponentAccessibilityTab<TrBottomNavigationBar> {
  /// Cria uma [BottomNavigationBarAccessibility].
  const BottomNavigationBarAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Cada destino expõe Semantics(button: true, selected: selected, '
          'enabled: item.enabled && onTap != null, label: semanticsLabel ?? label).',
    ),
    DocumentationWcagRule(
      criterion: '2.5.5',
      title: 'Tamanho do Alvo',
      description:
          'Altura mínima padrão de 60px com itens expandidos garante alvos de '
          'toque confortáveis.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrBottomNavigationBar>>
  get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrBottomNavigationBar>(
      type: DoAndDontType.do_,
      title: 'Use semanticsLabel quando o rótulo visível for abreviado',
      description:
          'Permite manter o rótulo curto na tela enquanto o leitor de tela '
          'anuncia o nome completo do destino.',
      example: DocumentationExample<TrBottomNavigationBar>(
        title: 'Rótulo semântico expandido',
        description: 'Exibe "Docs" e anuncia "Documentos fiscais".',
        componentBuilder: (_) => TrBottomNavigationBar(
          index: 0,
          safeAreaBottom: false,
          onChange: (_) {},
          children: const [
            TrBottomNavigationBarItem(icon: TrIcons.home, label: 'Início'),
            TrBottomNavigationBarItem(
              icon: TrIcons.fileText,
              label: 'Docs',
              semanticsLabel: 'Documentos fiscais',
            ),
          ],
        ),
        contextBuilder: (_, component) => component,
      ),
    ),
    DocumentationDoAndDont<TrBottomNavigationBar>(
      type: DoAndDontType.do_,
      title: 'Mantenha minHeight >= 56px em estilos customizados',
      description:
          'Preserva a área de toque recomendada para acessibilidade mobile.',
      code: '''
TrBottomNavigationBarStyle.inherit(ds).copyWith(minHeight: 60)''',
    ),
    DocumentationDoAndDont<TrBottomNavigationBar>(
      type: DoAndDontType.dont_,
      title: 'Não reduza contraste entre selectedIconColor e selectedIndicatorColor',
      description:
          'O ícone e o texto selecionados devem permanecer claramente legíveis '
          'sobre o indicador de fundo.',
      code: '''
// Mantenha baixa opacidade no selectedIndicatorColor (ex.: alpha 0.12).''',
    ),
    DocumentationDoAndDont<TrBottomNavigationBar>(
      type: DoAndDontType.dont_,
      title: 'Não deixe destinos sem rótulo visível',
      description:
          'Rótulos visíveis reduzem a carga cognitiva e evitam ambiguidade '
          'de ícones.',
      code: '''
// Sempre forneça um label significativo em TrBottomNavigationBarItem.''',
    ),
  ];
}

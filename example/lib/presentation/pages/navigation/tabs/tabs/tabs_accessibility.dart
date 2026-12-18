import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrTabs`.
final class TabsAccessibility extends ComponentAccessibilityTab<TrTabs> {
  /// Cria uma [TabsAccessibility].
  const TabsAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '2.1.1',
      title: 'Teclado',
      description:
          'Suporta ArrowLeft, ArrowRight, Home e End na barra de abas, '
          'pulando automaticamente abas com enabled: false.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Cada aba declara Semantics(button: true, selected: selected, '
          'enabled: entry.enabled, label: entry.semanticsLabel).',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrTabs>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrTabs>(
      type: DoAndDontType.do_,
      title: 'Informe semanticsLabel em TrTabEntry quando o rótulo for ícone ou sigla',
      description:
          'Garante que leitores de tela anunciem o nome completo da aba.',
      example: DocumentationExample<TrTabs>(
        title: 'Aba com rótulo semântico',
        description: 'Exibe "KPIs" e anuncia "Indicadores de desempenho".',
        componentBuilder: (_) => TrTabs(
          children: [
            TrTabEntry(
              label: Text('KPIs'),
              semanticsLabel: 'Indicadores de desempenho',
              child: SizedBox(height: 32),
            ),
            TrTabEntry(label: Text('Relatórios'), child: SizedBox(height: 32)),
          ],
        ),
        contextBuilder: (_, component) => component,
      ),
    ),
    DocumentationDoAndDont<TrTabs>(
      type: DoAndDontType.do_,
      title:
          'Preserve contraste claro entre selectedLabelStyle e indicatorColor',
      description:
          'Assegura leitura imediata da aba ativa em temas claro e escuro.',
      code: '''
TrTabsStyle.inherit(ds).copyWith(
  indicatorColor: ds.colors.primary,
  selectedLabelStyle: ds.typography.labelMedium.copyWith(color: ds.colors.onPrimary),
)''',
    ),
    DocumentationDoAndDont<TrTabs>(
      type: DoAndDontType.dont_,
      title: 'Não use apenas cor sem peso ou contraste para distinguir a aba ativa',
      description: 'Manter indicador de fundo + peso w600 ajuda usuários com daltonismo.',
      code: '''
// Preserve indicatorColor e FontWeight.w600 na aba selecionada.''',
    ),
    DocumentationDoAndDont<TrTabs>(
      type: DoAndDontType.dont_,
      title: 'Não omita semanticsLabel em abas compostas somente por ícones',
      description:
          'Sem texto ou semanticsLabel, o botão fica sem nome acessível.',
      code: '''
// Sempre informe semanticsLabel quando label for apenas um TrIcon.''',
    ),
  ];
}

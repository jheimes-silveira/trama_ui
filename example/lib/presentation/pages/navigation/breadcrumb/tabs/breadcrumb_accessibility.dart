import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrBreadcrumb`.
final class BreadcrumbAccessibility
    extends ComponentAccessibilityTab<TrBreadcrumb> {
  /// Cria uma [BreadcrumbAccessibility].
  const BreadcrumbAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '1.3.1',
      title: 'Informações e Relações',
      description:
          'Separadores decorativos são envolvidos em ExcludeSemantics para não '
          'poluir a leitura da trilha por leitores de tela.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Itens clicáveis expõem Semantics(button: true), o item atual expõe '
          'selected: true e o item recolhido anuncia "Mais itens de navegação".',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrBreadcrumb>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrBreadcrumb>(
      type: DoAndDontType.do_,
      title: 'Forneça semanticsLabel quando usar ícones em TrBreadcrumbItem',
      description:
          'Se o primeiro item for um ícone de casa (TrIcons.home), informe '
          'semanticsLabel: "Início" para leitores de tela.',
      example: DocumentationExample<TrBreadcrumb>(
        title: 'Ícone com rótulo semântico',
        description: 'Primeiro item com ícone e semanticsLabel explícito.',
        componentBuilder: (_) => TrBreadcrumb(
          children: [
            TrBreadcrumbItem(
              child: const TrIcon(TrIcons.home, size: 16),
              semanticsLabel: 'Início',
              onPress: () {},
            ),
            const TrBreadcrumbItem(child: Text('Relatórios'), current: true),
          ],
        ),
        contextBuilder: (_, component) => component,
      ),
    ),
    DocumentationDoAndDont<TrBreadcrumb>(
      type: DoAndDontType.do_,
      title: 'Personalize semanticsLabel em TrBreadcrumbItem.collapsed se necessário',
      description:
          'O padrão já anuncia "Mais itens de navegação", mas pode ser '
          'especializado conforme o contexto.',
      code: '''
TrBreadcrumbItem.collapsed(
  semanticsLabel: 'Mostrar 2 níveis intermediários',
  items: hiddenItems,
)''',
    ),
    DocumentationDoAndDont<TrBreadcrumb>(
      type: DoAndDontType.dont_,
      title: 'Não use ícones sem semanticsLabel como filho de TrBreadcrumbItem',
      description:
          'Sem texto ou semanticsLabel, o leitor de tela não consegue anunciar '
          'o destino do link.',
      code: '''
// Incorreto: ícone sem semanticsLabel
TrBreadcrumbItem(child: const TrIcon(TrIcons.home), onPress: _goHome)''',
    ),
    DocumentationDoAndDont<TrBreadcrumb>(
      type: DoAndDontType.dont_,
      title: 'Não remova a distinção visual do item atual',
      description:
          'Manter currentItemTextStyle distinto ajuda usuários com baixa visão '
          'a identificar onde estão.',
      code: '''
// Preserve o contraste e peso entre itemTextStyle e currentItemTextStyle.''',
    ),
  ];
}

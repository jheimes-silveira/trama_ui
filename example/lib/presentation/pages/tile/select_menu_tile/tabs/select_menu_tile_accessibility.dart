import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrSelectMenuTile`.
final class SelectMenuTileAccessibility
    extends ComponentAccessibilityTab<TrSelectMenuTile<String>> {
  /// Cria uma [SelectMenuTileAccessibility].
  const SelectMenuTileAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '2.1.1',
      title: 'Teclado',
      description:
          'O tile gatilho (TrTile) e as opções do menu (TrItem) são navegáveis '
          'por teclado e acionáveis com Enter ou Space.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Encaminha semanticsLabel para o tile gatilho e para cada opção do '
          'menu, além de sinalizar selected na opção ativa.',
    ),
    DocumentationWcagRule(
      criterion: '1.4.1',
      title: 'Uso de Cor',
      description:
          'A opção ativa no menu é marcada com TrIcons.check além do destaque '
          'cromático.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrSelectMenuTile<String>>>
  get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrSelectMenuTile<String>>(
      type: DoAndDontType.do_,
      title: 'Informe semanticsLabel incluindo o contexto da seleção',
      description:
          'Ajuda leitores de tela a anunciar claramente o campo e o valor '
          'atual antes de abrir o popover.',
      example: DocumentationExample<TrSelectMenuTile<String>>(
        title: 'Tile com rótulo semântico claro',
        description: 'Identifica a configuração e o valor ativo.',
        componentBuilder: (context) => const TrSelectMenuTile<String>(
          title: Text('Idioma'),
          initialValue: 'pt-BR',
          semanticsLabel: 'Idioma da interface, selecionado Português Brasil',
          options: [
            TrSelectMenuTileOption(
              value: 'pt-BR',
              title: Text('Português (BR)'),
            ),
            TrSelectMenuTileOption(value: 'en-US', title: Text('English (US)')),
          ],
        ),
      ),
    ),
    DocumentationDoAndDont<TrSelectMenuTile<String>>(
      type: DoAndDontType.do_,
      title: 'Mantenha o chevron padrão ou um ícone inequívoco de menu',
      description:
          'Sinaliza visualmente que tocar na linha abre uma lista suspensa de '
          'opções.',
      code: '''
// O padrão já renderiza TrIcons.chevronDown em suffix.''',
    ),
    DocumentationDoAndDont<TrSelectMenuTile<String>>(
      type: DoAndDontType.dont_,
      title: 'Não use opções com rótulos ambíguos no popover',
      description:
          'Cada TrSelectMenuTileOption deve ser autoexplicativa para quem '
          'navega apenas por leitor de tela.',
      code: '''
// Prefira "Diário (8h)" em vez de apenas "1".''',
    ),
    DocumentationDoAndDont<TrSelectMenuTile<String>>(
      type: DoAndDontType.dont_,
      title: 'Não remova o contraste do checkIconColor no menu',
      description:
          'Usuários com baixa visão precisam identificar rapidamente qual '
          'opção está marcada ao abrir o popover.',
      code: '''
// Mantenha checkIconColor com contraste adequado (padrão: colors.primary).''',
    ),
  ];
}

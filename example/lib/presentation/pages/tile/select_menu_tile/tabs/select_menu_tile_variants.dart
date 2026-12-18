import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrSelectMenuTile`.
final class SelectMenuTileVariants
    extends ComponentVariantsTab<TrSelectMenuTile<String>> {
  /// Cria uma [SelectMenuTileVariants].
  const SelectMenuTileVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrSelectMenuTile<String>>> get variants => [
    DocumentationVariant<TrSelectMenuTile<String>>(
      name: 'Padrão (Não Controlado com initialValue)',
      description:
          'Gerencia o valor selecionado internamente e exibe o título da opção '
          'em details.',
      example: DocumentationExample<TrSelectMenuTile<String>>(
        title: 'Menu padrão',
        description: 'Abre o TrPopoverMenu ao tocar.',
        componentBuilder: (context) => const TrSelectMenuTile<String>(
          prefix: TrIcon(TrIcons.tune),
          title: Text('Moeda'),
          initialValue: 'BRL',
          options: [
            TrSelectMenuTileOption(value: 'BRL', title: Text('BRL (R\$)')),
            TrSelectMenuTileOption(value: 'USD', title: Text('USD (US\$)')),
            TrSelectMenuTileOption(value: 'EUR', title: Text('EUR (€)')),
          ],
        ),
      ),
    ),
    DocumentationVariant<TrSelectMenuTile<String>>(
      name: 'Com detailsBuilder Customizado',
      description:
          'Personaliza a representação do valor escolhido no slot details.',
      example: DocumentationExample<TrSelectMenuTile<String>>(
        title: 'Resumo abreviado',
        description: 'Exibe código curto em vez do título completo.',
        componentBuilder: (context) => TrSelectMenuTile<String>(
          title: const Text('Qualidade de vídeo'),
          initialValue: '1080p',
          detailsBuilder: (context, value) => Text('HD • ${value ?? 'Auto'}'),
          options: const [
            TrSelectMenuTileOption(value: '4k', title: Text('Ultra HD (4K)')),
            TrSelectMenuTileOption(
              value: '1080p',
              title: Text('Full HD (1080p)'),
            ),
            TrSelectMenuTileOption(value: '720p', title: Text('HD (720p)')),
          ],
        ),
      ),
    ),
    DocumentationVariant<TrSelectMenuTile<String>>(
      name: 'Desabilitado (enabled: false)',
      description:
          'Impede a abertura do popover e aplica disabledChevronColor.',
      example: DocumentationExample<TrSelectMenuTile<String>>(
        title: 'Tile bloqueado',
        description: 'Mantém valor visível sem permitir edição.',
        componentBuilder: (context) => const TrSelectMenuTile<String>(
          title: Text('Plano atual'),
          initialValue: 'enterprise',
          enabled: false,
          options: [
            TrSelectMenuTileOption(value: 'pro', title: Text('Pro')),
            TrSelectMenuTileOption(
              value: 'enterprise',
              title: Text('Enterprise'),
            ),
          ],
        ),
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Fechado',
      description:
          'Exibe o TrTile gatilho com o valor selecionado em details e '
          'chevronDown em suffix.',
    ),
    StateItem(
      name: 'Menu Aberto',
      description:
          'Ancora o TrPopoverMenu exibindo cada opção como TrItem com check '
          'na opção ativa.',
    ),
    StateItem(
      name: 'Desabilitado',
      description:
          'Ignora toques, mantém o menu fechado e aplica cores desabilitadas.',
    ),
  ];
}

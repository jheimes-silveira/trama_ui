import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _surfaceBox(BuildContext context, String label) {
  final ds = TrTheme.of(context);
  return Container(
    width: double.infinity,
    padding: EdgeInsets.all(ds.spacing.md),
    decoration: BoxDecoration(
      color: ds.colors.surface,
      border: Border.all(color: ds.colors.outlineVariant),
      borderRadius: ds.borderRadius.md,
    ),
    child: Text(
      label,
      style: ds.typography.bodyMedium.copyWith(color: ds.colors.onSurface),
    ),
  );
}

/// Aba Variantes da documentação de `TrContextMenu`.
final class ContextMenuVariants extends ComponentVariantsTab<TrContextMenu> {
  /// Cria uma [ContextMenuVariants].
  const ContextMenuVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrContextMenu>> get variants => [
    DocumentationVariant<TrContextMenu>(
      name: 'Padrão (Clique secundário + Toque longo)',
      description: 'Responde a clique direito em desktop/web e toque longo em telas touch.',
      example: DocumentationExample<TrContextMenu>(
        title: 'Menu de contexto padrão',
        description: 'Dois grupos separados por groupSpacing.',
        componentBuilder: (context) => TrContextMenu(
          menu: [
            TrItemGroup(
              children: [
                TrItem(title: const Text('Abrir'), onPress: () {}),
                TrItem(title: const Text('Renomear'), onPress: () {}),
              ],
            ),
            TrItemGroup(
              children: [TrItem(title: const Text('Excluir'), onPress: () {})],
            ),
          ],
          child: _surfaceBox(
            context,
            'Clique direito ou toque longo para abrir',
          ),
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
    DocumentationVariant<TrContextMenu>(
      name: 'Somente Clique Secundário (enableLongPress: false)',
      description:
          'Desativa o toque longo quando o gesto já é reservado para arrastar '
          'ou selecionar múltiplos itens.',
      example: DocumentationExample<TrContextMenu>(
        title: 'Apenas botão direito',
        description: 'Útil em listas reordenáveis por toque longo.',
        componentBuilder: (context) => TrContextMenu(
          enableLongPress: false,
          menu: [
            TrItemGroup(
              children: [
                TrItem(title: const Text('Copiar'), onPress: () {}),
                TrItem(title: const Text('Colar'), onPress: () {}),
              ],
            ),
          ],
          child: _surfaceBox(context, 'Apenas clique secundário habilitado'),
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
    DocumentationVariant<TrContextMenu>(
      name: 'Estilo Customizado (TrContextMenuStyle)',
      description:
          'Ajusta largura mínima/máxima, altura máxima rolável e espaçamento '
          'entre grupos via TrContextMenuStyle.inherit(theme).copyWith(...).',
      example: DocumentationExample<TrContextMenu>(
        title: 'Menu compacto com maxHeight',
        description: 'Largura controlada entre 220px e 260px.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrContextMenu(
            style: TrContextMenuStyle.inherit(ds)
                .copyWith(minWidth: 220, maxWidth: 260, maxHeight: 240),
            menu: [
              TrItemGroup(
                children: [
                  TrItem(title: const Text('Exportar CSV'), onPress: () {}),
                  TrItem(title: const Text('Exportar PDF'), onPress: () {}),
                  TrItem(title: const Text('Imprimir'), onPress: () {}),
                ],
              ),
            ],
            child: _surfaceBox(context, 'Menu com estilo customizado'),
          );
        },
        contextBuilder: (context, component) => component,
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Fechado',
      description: 'Renderiza apenas child enquanto escuta clique secundário e toque longo.',
    ),
    StateItem(
      name: 'Aberto',
      description: 'Exibe a superfície do menu ancorada na posição do ponteiro via TrPortal.',
    ),
  ];
}

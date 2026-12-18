import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrPopover`.
final class PopoverVariants extends ComponentVariantsTab<TrPopover> {
  /// Cria uma [PopoverVariants].
  const PopoverVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrPopover>> get variants => [
    DocumentationVariant<TrPopover>(
      name: 'Inferior Alinhado ao Início (Padrão)',
      description:
          'Ancora abaixo do gatilho com targetAnchor: bottomStart e '
          'followerAnchor: topStart.',
      example: DocumentationExample<TrPopover>(
        title: 'Ancoragem inferior padrão',
        description: 'Reposiciona automaticamente se tocar a borda.',
        componentBuilder: (context) => TrPopover(
          popoverBuilder: (ctx, ctrl) => const Text('Conteúdo abaixo do alvo.'),
          builder: (ctx, ctrl, _) => TrButton(
            variant: TrButtonVariant.outline,
            onPressed: ctrl.toggle,
            child: const Text('Abrir abaixo'),
          ),
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
    DocumentationVariant<TrPopover>(
      name: 'Superior (topCenter / bottomCenter)',
      description:
          'Abre acima do gatilho — útil em barras inferiores ou rodapés.',
      example: DocumentationExample<TrPopover>(
        title: 'Ancoragem superior',
        description: 'Deslocamento vertical invertido com offset.',
        componentBuilder: (context) => TrPopover(
          targetAnchor: Alignment.topCenter,
          followerAnchor: Alignment.bottomCenter,
          offset: const Offset(0, -6),
          popoverBuilder: (ctx, ctrl) => const Text('Conteúdo acima do alvo.'),
          builder: (ctx, ctrl, _) => TrButton(
            variant: TrButtonVariant.outline,
            onPressed: ctrl.toggle,
            child: const Text('Abrir acima'),
          ),
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
    DocumentationVariant<TrPopover>(
      name: 'Estilo Customizado (TrPopoverStyle)',
      description:
          'Personaliza largura máxima, padding interno e bordas via '
          'TrPopoverStyle.inherit(theme).copyWith(...).',
      example: DocumentationExample<TrPopover>(
        title: 'Popover compacto',
        description: 'Padding reduzido e largura máxima de 220px.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrPopover(
            style: TrPopoverStyle.inherit(
              ds,
            ).copyWith(maxWidth: 220, padding: EdgeInsets.all(ds.spacing.sm)),
            popoverBuilder: (ctx, ctrl) =>
                const Text('Superfície compacta com maxWidth: 220.'),
            builder: (ctx, ctrl, _) => TrButton(
              variant: TrButtonVariant.outline,
              onPressed: ctrl.toggle,
              child: const Text('Popover compacto'),
            ),
          );
        },
        contextBuilder: (context, component) => component,
      ),
    ),
  ];
}

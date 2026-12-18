import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrPopoverMenu`.
final class PopoverMenuVariants extends ComponentVariantsTab<TrPopoverMenu> {
  /// Cria uma [PopoverMenuVariants].
  const PopoverMenuVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrPopoverMenu>> get variants => [
    DocumentationVariant<TrPopoverMenu>(
      name: 'Padrão (closeOnSelect: true)',
      description:
          'Fecha automaticamente ao clicar em qualquer TrItem da lista.',
      example: DocumentationExample<TrPopoverMenu>(
        title: 'Menu padrão',
        description: 'Ações agrupadas com fechamento automático.',
        componentBuilder: (context) => TrPopoverMenu(
          menu: [
            TrItemGroup(
              children: [
                TrItem(title: const Text('Editar'), onPress: () {}),
                TrItem(title: const Text('Duplicar'), onPress: () {}),
              ],
            ),
          ],
          builder: (ctx, ctrl, _) => TrButton(
            variant: TrButtonVariant.outline,
            onPressed: ctrl.toggle,
            child: const Text('Ações'),
          ),
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
    DocumentationVariant<TrPopoverMenu>(
      name: 'Alinhado à Direita (bottomEnd / topEnd)',
      description:
          'Alinha a borda direita do menu com a borda direita do gatilho.',
      example: DocumentationExample<TrPopoverMenu>(
        title: 'Alinhamento à direita',
        description: 'Ideal para menus no canto superior direito.',
        componentBuilder: (context) => TrPopoverMenu(
          targetAnchor: AlignmentDirectional.bottomEnd,
          followerAnchor: AlignmentDirectional.topEnd,
          menu: [
            TrItemGroup(
              children: [
                TrItem(title: const Text('Perfil'), onPress: () {}),
                TrItem(title: const Text('Sair'), onPress: () {}),
              ],
            ),
          ],
          builder: (ctx, ctrl, _) => TrButton(
            variant: TrButtonVariant.outline,
            onPressed: ctrl.toggle,
            child: const Text('Conta'),
          ),
        ),
        contextBuilder: (context, component) =>
            Align(alignment: Alignment.centerRight, child: component),
      ),
    ),
    DocumentationVariant<TrPopoverMenu>(
      name: 'Rolável com maxHeight (TrPopoverMenuStyle)',
      description:
          'Limita a altura da superfície do menu habilitando rolagem vertical.',
      example: DocumentationExample<TrPopoverMenu>(
        title: 'Menu com altura limitada',
        description: 'maxHeight: 160 para listas maiores.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrPopoverMenu(
            style: TrPopoverMenuStyle.inherit(ds).copyWith(maxHeight: 160),
            menu: [
              TrItemGroup(
                children: [
                  for (var i = 1; i <= 6; i++)
                    TrItem(title: Text('Opção $i'), onPress: () {}),
                ],
              ),
            ],
            builder: (ctx, ctrl, _) => TrButton(
              variant: TrButtonVariant.outline,
              onPressed: ctrl.toggle,
              child: const Text('Lista rolável'),
            ),
          );
        },
        contextBuilder: (context, component) => component,
      ),
    ),
  ];
}

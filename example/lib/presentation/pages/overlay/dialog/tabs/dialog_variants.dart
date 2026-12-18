import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrDialog`.
final class DialogVariants extends ComponentVariantsTab<TrDialog> {
  /// Cria uma [DialogVariants].
  const DialogVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrDialog>> get variants => [
    DocumentationVariant<TrDialog>(
      name: 'Horizontal (TrDialog.horizontal)',
      description:
          'Dispõe os botões de ação lado a lado na base do diálogo — padrão '
          'para desktop e confirmações curtas.',
      example: DocumentationExample<TrDialog>(
        title: 'Ações horizontais',
        description: 'Botões alinhados em linha.',
        componentBuilder: (context) => TrDialog.horizontal(
          title: const Text('Salvar rascunho?'),
          body: const Text('Você pode retomar a edição depois.'),
          actions: [
            TrButton(
              variant: TrButtonVariant.outline,
              onPressed: () {},
              child: const Text('Descartar'),
            ),
            TrButton(
              variant: TrButtonVariant.primary,
              onPressed: () {},
              child: const Text('Salvar'),
            ),
          ],
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
    DocumentationVariant<TrDialog>(
      name: 'Vertical (TrDialog.vertical)',
      description: 'Empilha as ações em largura total para rótulos longos ou telas mobile.',
      example: DocumentationExample<TrDialog>(
        title: 'Ações empilhadas',
        description: 'Cada botão ocupa toda a largura útil do diálogo.',
        componentBuilder: (context) => TrDialog.vertical(
          title: const Text('Exportar relatório'),
          body: const Text('Escolha o formato de saída desejado.'),
          actions: [
            TrButton(
              variant: TrButtonVariant.primary,
              onPressed: () {},
              child: const Text('Baixar PDF completo'),
            ),
            TrButton(
              variant: TrButtonVariant.outline,
              onPressed: () {},
              child: const Text('Baixar CSV'),
            ),
          ],
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
    DocumentationVariant<TrDialog>(
      name: 'Adaptativo (TrDialog.adaptive)',
      description:
          'Alterna automaticamente entre horizontal e vertical conforme a '
          'largura disponível na viewport.',
      example: DocumentationExample<TrDialog>(
        title: 'Layout responsivo de ações',
        description: 'Adapta-se a mobile e desktop sem duplicar código.',
        componentBuilder: (context) => TrDialog.adaptive(
          title: const Text('Revogar sessão?'),
          body: const Text('O dispositivo precisará autenticar novamente.'),
          actions: [
            TrButton(
              variant: TrButtonVariant.outline,
              onPressed: () {},
              child: const Text('Cancelar'),
            ),
            TrButton(
              variant: TrButtonVariant.destructive,
              onPressed: () {},
              child: const Text('Revogar'),
            ),
          ],
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
    DocumentationVariant<TrDialog>(
      name: 'Livre (TrDialog.raw)',
      description:
          'Renderiza um child arbitrário mantendo superfície, borda e sombra '
          'do TrDialogStyle.',
      example: DocumentationExample<TrDialog>(
        title: 'Superfície livre',
        description: 'Sem slots padrão de título/corpo/ações.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrDialog.raw(
            child: Row(
              children: [
                TrIcon(TrIcons.info, color: ds.colors.primary),
                SizedBox(width: ds.spacing.sm),
                Expanded(
                  child: Text(
                    'Conteúdo customizado dentro da superfície modal.',
                    style: ds.typography.bodyMedium.copyWith(
                      color: ds.colors.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
        contextBuilder: (context, component) => component,
      ),
    ),
  ];
}

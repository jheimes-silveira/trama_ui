import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrDialog].
class DialogVariantsPage extends StatelessWidget {
  /// Creates a [DialogVariantsPage].
  const DialogVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrDialog â€” Variantes',
      description:
          'Construtores para disposiÃ§Ã£o horizontal, vertical, adaptativa e conteÃºdo livre (raw).',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'DisposiÃ§Ã£o Horizontal',
            description:
                'Alinha aÃ§Ãµes Ã  direita em linha e quebra automaticamente em coluna se faltar espaÃ§o.',
            child: TrDialog.horizontal(
              title: const Text('Descartar rascunho?'),
              body: const Text('As alteraÃ§Ãµes nÃ£o salvas serÃ£o perdidas.'),
              actions: <Widget>[
                TrButton(
                  label: 'Voltar',
                  variant: TrButtonVariant.outline,
                  onPressed: () {},
                ),
                TrButton(label: 'Descartar', onPressed: () {}),
              ],
            ),
          ),
          ComponentSection(
            title: 'DisposiÃ§Ã£o Vertical',
            description:
                'Empilha aÃ§Ãµes em largura total para fluxos de confirmaÃ§Ã£o mobile.',
            child: TrDialog.vertical(
              title: const Text('Atualizar aplicativo'),
              body: const Text(
                'Uma nova versÃ£o estÃ¡ disponÃ­vel com melhorias de desempenho.',
              ),
              actions: <Widget>[
                TrButton(label: 'Atualizar agora', onPressed: () {}),
                TrButton(
                  label: 'Mais tarde',
                  variant: TrButtonVariant.outline,
                  onPressed: () {},
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'ConteÃºdo Livre (TrDialog.raw)',
            description: 'SuperfÃ­cie estilizada para composiÃ§Ãµes customizadas.',
            child: TrDialog.raw(
              child: Row(
                children: <Widget>[
                  const TrProgress.circular(size: 24),
                  SizedBox(width: ds.spacing.md),
                  const Expanded(
                    child: Text('Processando envio de arquivos...'),
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'CatÃ¡logo de Construtores',
            description: 'Modos suportados por TrDialog.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'TrDialog / horizontal',
                  description: 'AÃ§Ãµes lado a lado alinhadas ao fim.',
                ),
                VariantItem(
                  name: 'TrDialog.vertical',
                  description: 'AÃ§Ãµes empilhadas com largura total.',
                ),
                VariantItem(
                  name: 'TrDialog.adaptive',
                  description: 'Vertical em <480px, horizontal em telas maiores.',
                ),
                VariantItem(
                  name: 'TrDialog.raw',
                  description: 'Renderiza qualquer child sem slots padrÃ£o.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

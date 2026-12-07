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
      title: 'TrDialog — Variantes',
      description:
          'Construtores para disposição horizontal, vertical, adaptativa e conteúdo livre (raw).',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Disposição Horizontal',
            description:
                'Alinha ações à direita em linha e quebra automaticamente em coluna se faltar espaço.',
            child: TrDialog.horizontal(
              title: const Text('Descartar rascunho?'),
              body: const Text('As alterações não salvas serão perdidas.'),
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
            title: 'Disposição Vertical',
            description:
                'Empilha ações em largura total para fluxos de confirmação mobile.',
            child: TrDialog.vertical(
              title: const Text('Atualizar aplicativo'),
              body: const Text(
                'Uma nova versão está disponível com melhorias de desempenho.',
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
            title: 'Conteúdo Livre (TrDialog.raw)',
            description: 'Superfície estilizada para composições customizadas.',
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
            title: 'Catálogo de Construtores',
            description: 'Modos suportados por TrDialog.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'TrDialog / horizontal',
                  description: 'Ações lado a lado alinhadas ao fim.',
                ),
                VariantItem(
                  name: 'TrDialog.vertical',
                  description: 'Ações empilhadas com largura total.',
                ),
                VariantItem(
                  name: 'TrDialog.adaptive',
                  description: 'Vertical em <480px, horizontal em telas maiores.',
                ),
                VariantItem(
                  name: 'TrDialog.raw',
                  description: 'Renderiza qualquer child sem slots padrão.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

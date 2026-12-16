import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guidance for [TrJsonView].
class TrJsonViewAccessibilityPage extends StatelessWidget {
  /// Creates a [TrJsonViewAccessibilityPage].
  const TrJsonViewAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrJsonView — Acessibilidade',
      description:
          'A árvore e a barra de ferramentas expõem alvos semânticos nomeados, os erros são '
          'comunicados por texto (nunca só por cor) e há atalhos de teclado para busca e navegação. '
          'Todas as cores derivam dos tokens do tema (claro/escuro com contraste AA).',
      componentPath: 'lib/src/components/json_view/tr_json_view.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Conformidade por recurso do componente.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const UsageRule(
                  rule: '1.3.1 Informações e Relações',
                  description:
                      'O contêiner é anunciado pelo semanticsLabel e cada nó da árvore como '
                      'botão nomeado ("usuario: objeto • 2 itens"), preservando a relação '
                      'chave↔valor para leitores de tela.',
                ),
                const UsageRule(
                  rule: '4.1.2 Nome, Papel, Valor',
                  description:
                      'Botões da toolbar/busca têm tooltip + Semantics com nome e estado '
                      '(selecionado no modo ativo); o nó selecionado usa fundo + estado selected.',
                ),
                const UsageRule(
                  rule: '1.4.1 Uso de Cor',
                  description:
                      'Erros nunca são só cor: a status bar mostra ícone + texto com linha, '
                      'coluna e mensagem, e a calha marca a linha com ícone de erro. '
                      'Tipos têm badge textual além da cor de sintaxe.',
                ),
                const UsageRule(
                  rule: '1.4.3 Contraste Mínimo',
                  description:
                      'Textos e cores de sintaxe derivam de onSurface/primary/success/error do '
                      'TrTheme sobre surface — legíveis nos temas claro e escuro sem cores fixas.',
                ),
                const UsageRule(
                  rule: '2.1.1 Teclado',
                  description:
                      'Ctrl/⌘+F abre a busca, F3/Shift+F3 navegam entre ocorrências e Esc fecha '
                      'a busca; linhas do texto são editáveis por teclado com caret visível.',
                ),
                const UsageRule(
                  rule: '2.5.8 Tamanho Mínimo do Alvo',
                  description:
                      'Ações da toolbar têm alvo mínimo de 36px e as linhas da árvore 34px; '
                      'a barra rola horizontalmente em telas estreitas sem truncar controles.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Acessibilidade específica do editor JSON.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Nomeie o contêiner quando houver contexto',
                  description:
                      'Em telas com mais de um editor ou com título distante, nomeie o contêiner '
                      '(ex.: "Editor de configurações da loja").',
                  code:
                      "TrJsonView(\n"
                      "  semanticsLabel: 'Configurações da loja',\n"
                      '  ...\n'
                      ')',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Ofereça caminho por teclado para os erros',
                  description:
                      'Toque na status bar (ou controller.goToDiagnostic(0)) para ir ao primeiro '
                      'erro na vista de texto — não dependa de leitura visual das marcas.',
                  code:
                      'onErrorsChanged: (erros) {\n'
                      '  if (erros.isNotEmpty) controller.goToDiagnostic(0);\n'
                      '}',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Mantenha a status bar em editores livres',
                  description:
                      'É nela que erro, linha e coluna são anunciados. Esconda apenas em '
                      'fluxos onde outro componente já comunica validade.',
                  example: Container(
                    padding: EdgeInsets.all(ds.spacing.sm),
                    decoration: BoxDecoration(
                      color: ds.colors.errorContainer,
                      borderRadius: ds.borderRadius.sm,
                    ),
                    child: Text(
                      'Inválido — Linha 3, coluna 14: Delimitador nunca foi fechado',
                      style: ds.typography.labelMedium.copyWith(
                        color: ds.colors.onErrorContainer,
                      ),
                    ),
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não comunique validade só pela cor de sintaxe',
                  description:
                      'Cores de chave/texto/número ajudam, mas o estado válido/inválido precisa '
                      'do texto da status bar e do onErrorsChanged.',
                  code:
                      '// Evite:\n'
                      '// "se ficar vermelho, está inválido"\n'
                      'onErrorsChanged: (e) => mostrarBarraDeErro(e)',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não trave tudo com readOnly sem alternativa',
                  description:
                      'readOnly mantém busca, expansão e cópia — útil para inspeção. '
                      'Não use para simular "desabilitado" escondendo a árvore inteira.',
                  code:
                      '// Prefira inspeção acessível:\n'
                      'TrJsonView(json: payload, readOnly: true)',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

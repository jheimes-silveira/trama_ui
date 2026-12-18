import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

const String _sampleJson =
    '{\n'
    '  "usuario": { "nome": "Ana", "papel": "admin" },\n'
    '  "preferencias": { "tema": "escuro", "notificacoes": true },\n'
    '  "historico": [1, 2, 3]\n'
    '}';

/// Variants showcase for [TrJsonView].
class TrJsonViewVariantsPage extends StatefulWidget {
  /// Creates a [TrJsonViewVariantsPage].
  const TrJsonViewVariantsPage({super.key});

  @override
  State<TrJsonViewVariantsPage> createState() => _TrJsonViewVariantsPageState();
}

class _TrJsonViewVariantsPageState extends State<TrJsonViewVariantsPage> {
  late final TrJsonViewController _textController = TrJsonViewController(
    text: _sampleJson,
    mode: TrJsonViewMode.text,
  );
  late final TrJsonViewController _brokenController = TrJsonViewController(
    text: '{\n  "usuario": { "nome": "Ana",\n  "historico": [1, 2, 3}\n}',
    mode: TrJsonViewMode.text,
  );

  @override
  void dispose() {
    _textController.dispose();
    _brokenController.dispose();
    super.dispose();
  }

  Widget _demo(
    BuildContext context,
    String title,
    String subtitle,
    Widget child,
  ) {
    final ds = TrTheme.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: ds.spacing.lg),
      child: TrCard(
        title: Text(title),
        subtitle: Text(subtitle),
        child: SizedBox(height: 360, child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final compactStyle = trJsonViewStyleFromTrTheme(TrTheme.of(context))
        .copyWith(rowHeight: 28, fontSize: 12);

    return DocumentationPage(
      title: 'TrJsonView â€” Variantes',
      description:
          'Vista em Ã¡rvore, vista de texto, somente leitura, sem barra de ferramentas '
          'ou de status, documento invÃ¡lido com marcas de erro e estilo compacto.',
      componentPath:
          'lib/src/components/json_view/tr_json_view_controller.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Vista em Ã¡rvore',
            description: 'Expandir/recolher, editar valores e aÃ§Ãµes por nÃ³ (adicionar, duplicar, remover).',
            child: _demo(
              context,
              'Ãrvore',
              'mode: TrJsonViewMode.tree (padrÃ£o)',
              TrJsonView(json: _sampleJson, initialExpandDepth: 2),
            ),
          ),
          ComponentSection(
            title: 'Vista de texto',
            description: 'Editor de texto com nÃºmeros de linha e marcas de erro na calha.',
            child: _demo(
              context,
              'Texto',
              'controller com mode: TrJsonViewMode.text',
              TrJsonView(controller: _textController),
            ),
          ),
          ComponentSection(
            title: 'Somente leitura',
            description: 'Busca e navegaÃ§Ã£o liberadas; ediÃ§Ã£o e formataÃ§Ã£o travadas.',
            child: _demo(
              context,
              'Somente leitura',
              'readOnly: true',
              TrJsonView(
                json: _sampleJson,
                readOnly: true,
                initialExpandDepth: 2,
              ),
            ),
          ),
          ComponentSection(
            title: 'Sem barra de ferramentas / sem status',
            description:
                'Para incorporar o editor em fluxos com controles prÃ³prios.',
            child: _demo(
              context,
              'Embutido',
              'showToolbar: false, showStatusBar: false',
              const TrJsonView(
                json: _sampleJson,
                showToolbar: false,
                showStatusBar: false,
              ),
            ),
          ),
          ComponentSection(
            title: 'Documento invÃ¡lido',
            description: 'Delimitadores quebrados sÃ£o reportados com linha/coluna; toque na status bar para ir ao primeiro erro.',
            child: _demo(
              context,
              'InvÃ¡lido',
              'TrJsonViewController(text: quebrado, mode: text)',
              TrJsonView(controller: _brokenController),
            ),
          ),
          ComponentSection(
            title: 'Estilo compacto',
            description: 'trJsonViewStyleFromTrTheme(theme).copyWith(rowHeight: 28, fontSize: 12).',
            child: _demo(
              context,
              'Compacto',
              'style: trJsonViewStyleFromTrTheme(theme).copyWith(...)',
              TrJsonView(json: _sampleJson, style: compactStyle),
            ),
          ),
          ComponentSection(
            title: 'ObservaÃ§Ãµes',
            description: 'Quando preferir cada variante.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title:
                      'Ãrvore para ediÃ§Ã£o guiada; texto para colar/formatar',
                  description:
                      'UsuÃ¡rios leigos editam melhor pela Ã¡rvore (tipos rotulados); texto '
                      'bruto vence para colar payloads e comparar estrutura.',
                  code:
                      "controller.setMode(TrJsonViewMode.text);\n"
                      '// colar -> formatar -> voltar para a Ã¡rvore',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'NÃ£o esconda a status bar se erros sÃ£o provÃ¡veis',
                  description:
                      'Sem status bar o usuÃ¡rio nÃ£o descobre onde o JSON quebrou. '
                      'Em formulÃ¡rios de ediÃ§Ã£o, mantenha showStatusBar: true.',
                  code:
                      '// Evite em editores livres:\n'
                      'TrJsonView(showStatusBar: false)',
                ),
              ],
            ),
          ),
          SizedBox(height: ds.spacing.xs),
        ],
      ),
    );
  }
}

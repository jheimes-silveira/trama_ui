import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code snippets and API reference for [TrJsonView].
class TrJsonViewCodePage extends StatelessWidget {
  /// Creates a [TrJsonViewCodePage].
  const TrJsonViewCodePage({super.key});

  Widget _snippet(BuildContext context, String code) {
    final ds = TrTheme.of(context);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: SelectableText(
                  code,
                  style: ds.typography.bodySmall.copyWith(
                    fontFamily: 'monospace',
                    color: ds.colors.onSurface,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.copy, size: 18),
                tooltip: 'Copiar cÃ³digo',
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: code));
                  ScaffoldMessenger.maybeOf(context)?.showSnackBar(
                    const SnackBar(content: Text('CÃ³digo copiado.')),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrJsonView â€” CÃ³digo',
      description:
          'Copie e adapte: modelo mÃ­nimo, uso com controller e toolbar externa '
          '(salvar sÃ³ quando vÃ¡lido) e personalizaÃ§Ã£o via TrJsonViewTheme/TrJsonViewStyle.',
      componentPath: 'lib/src/components/json_view/tr_json_view.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso bÃ¡sico',
            description: 'Widget com altura limitada e callbacks de validade.',
            child: _snippet(
              context,
              "import 'package:trama_ui/trama_ui.dart';\n\n"
              'SizedBox(\n'
              '  height: 520,\n'
              '  child: TrJsonView(\n'
              "    json: '{\"tema\": \"escuro\", \"limite\": 250}',\n"
              '    onChanged: (value) => salvarConfiguracao(value),\n'
              '    onTextChanged: (text) => rascunho = text,\n'
              '    onErrorsChanged: (errors) => temErros = errors.isNotEmpty,\n'
              '  ),\n'
              ')\n',
            ),
          ),
          ComponentSection(
            title: 'Uso em situaÃ§Ã£o real â€” controller + toolbar externa',
            description:
                'Controller fora do widget: Formatar/Minificar/Salvar (sÃ³ quando vÃ¡lido) '
                'e ir ao primeiro diagnÃ³stico.',
            child: _snippet(
              context,
              'final controller = TrJsonViewController(\n'
              "  text: '{\"b\":1,\"a\":2}',\n"
              ');\n\n'
              'Column(children: [\n'
              '  Row(children: [\n'
              "    TextButton(onPressed: controller.format, child: const Text('Formatar')),\n"
              "    TextButton(onPressed: controller.minify, child: const Text('Minificar')),\n"
              '    FilledButton(\n'
              '      onPressed: controller.isValid ? () => salvar(controller.value) : null,\n'
              "      child: const Text('Salvar'),\n"
              '    ),\n'
              '  ]),\n'
              '  Expanded(child: TrJsonView(controller: controller)),\n'
              '])\n',
            ),
          ),
          ComponentSection(
            title: 'Uso avanÃ§ado â€” tema, labels e ediÃ§Ãµes por caminho',
            description:
                'Tema registrado no TrTheme principal, textos em pt-BR substituÃ­veis e '
                'ediÃ§Ãµes programÃ¡ticas via TrJsonPath.',
            child: _snippet(
              context,
              '// main.dart â€” tema principal com editor customizado\n'
              'MaterialApp(\n'
              '  theme: TrTheme.light(\n'
              '    jsonViewTheme: trJsonViewThemeFromTrTheme(theme).copyWith(\n'
              '      style: trJsonViewStyleFromTrTheme(theme)\n'
              '          .copyWith(fontSize: 14, rowHeight: 36),\n'
              '    ),\n'
              '  ),\n'
              ')\n\n'
              '// Na tela â€” labels e acessibilidade\n'
              'TrJsonView(\n'
              '  controller: controller,\n'
              '  labels: const TrJsonViewLabels.ptBR().copyWith(format: \'Pretty\'),\n'
              "  semanticsLabel: 'Editor de configuraÃ§Ãµes',\n"
              ')\n\n'
              '// EdiÃ§Ãµes programÃ¡ticas\n'
              "controller.updateValue(TrJsonPath.parse('\$.tema'), 'claro');\n"
              "controller.renameKey(TrJsonPath.parse('\$.tema'), 'aparencia');\n"
              "controller.addChild(TrJsonPath.root, keyHint: 'recursoNovo');\n",
            ),
          ),
          ComponentSection(
            title: 'ParÃ¢metros de TrJsonView',
            description: 'API pÃºblica do widget principal.',
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                ParamRow(
                  param: 'json',
                  type: 'Object?',
                  description: 'Documento inicial: String (texto JSON) ou valor jÃ¡ decodificado. Nunca junto com controller.',
                ),
                ParamRow(
                  param: 'controller',
                  type: 'TrJsonViewController?',
                  description: 'Controla texto, valor vÃ¡lido, modo, busca e histÃ³rico de fora.',
                ),
                ParamRow(
                  param: 'onChanged',
                  type: 'ValueChanged<Object?>?',
                  description: 'Dispara somente com documento vÃ¡lido, jÃ¡ decodificado.',
                ),
                ParamRow(
                  param: 'onTextChanged',
                  type: 'ValueChanged<String>?',
                  description: 'Dispara a cada mudanÃ§a do texto bruto.',
                ),
                ParamRow(
                  param: 'onErrorsChanged',
                  type: 'ValueChanged<List<TrJsonDiagnostic>>?',
                  description:
                      'Lista de diagnÃ³sticos (vazia = vÃ¡lido) quando muda.',
                ),
                ParamRow(
                  param: 'mode',
                  type: 'TrJsonViewMode?',
                  description:
                      'Modo inicial sem controller (Ã¡rvore por padrÃ£o).',
                ),
                ParamRow(
                  param: 'readOnly',
                  type: 'bool',
                  defaultValue: 'false',
                  description: 'Trava ediÃ§Ã£o/formataÃ§Ã£o; busca e navegaÃ§Ã£o continuam.',
                ),
                ParamRow(
                  param: 'showToolbar / showStatusBar',
                  type: 'bool',
                  defaultValue: 'true',
                  description:
                      'Exibe barra de ferramentas e barra de status/erros.',
                ),
                ParamRow(
                  param: 'showLineNumbers / wordWrap',
                  type: 'bool',
                  defaultValue: 'true / false',
                  description: 'NÃºmeros de linha na vista de texto e preferÃªncia de quebra.',
                ),
                ParamRow(
                  param: 'indent / initialExpandDepth',
                  type: 'int',
                  defaultValue: '2 / 1',
                  description: 'IndentaÃ§Ã£o ao formatar e profundidade inicial da Ã¡rvore.',
                ),
                ParamRow(
                  param: 'theme / style',
                  type: 'TrJsonViewTheme? / TrJsonViewStyle?',
                  description: 'Tema/estilo pontuais (prioridade sobre a extensÃ£o do ThemeData).',
                ),
                ParamRow(
                  param: 'labels',
                  type: 'TrJsonViewLabels',
                  defaultValue: 'ptBR()',
                  description: 'Todos os textos da UI (pt-BR padrÃ£o; english() disponÃ­vel).',
                ),
                ParamRow(
                  param: 'toolbarActions / borderRadius / semanticsLabel',
                  type: 'List<Widget>? / BorderRadiusGeometry? / String?',
                  description: 'AÃ§Ãµes extras, raio e rÃ³tulo acessÃ­vel do contÃªiner.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Propriedades de TrJsonViewStyle',
            description: 'Tokens customizÃ¡veis via trJsonViewStyleFromTrTheme(theme).copyWith(...).',
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                ParamRow(
                  param: 'backgroundColor / surfaceColor / toolbarColor',
                  type: 'Color',
                  description: 'Fundos do editor, superfÃ­cies e barra (surface/surfaceVariant).',
                ),
                ParamRow(
                  param: 'keyColor / stringColor / numberColor',
                  type: 'Color',
                  description: 'Cores de sintaxe: chaves (primary), textos (success), nÃºmeros (secondary).',
                ),
                ParamRow(
                  param: 'booleanColor / nullColor / bracketColor',
                  type: 'Color',
                  description: 'Booleanos (tertiary), nulos (disabled) e delimitadores (onSurfaceVariant).',
                ),
                ParamRow(
                  param: 'errorColor / matchColor / activeMatchColor',
                  type: 'Color',
                  description: 'Erros, destaque de busca (warningContainer) e foco (warning).',
                ),
                ParamRow(
                  param: 'radius',
                  type: 'BorderRadiusGeometry',
                  description:
                      'Raio do contÃªiner do editor (borderRadius.md do tema).',
                ),
                ParamRow(
                  param: 'fontSize / rowHeight / indentWidth',
                  type: 'double',
                  defaultValue: '13 / 34 / 20',
                  description: 'Fonte monospace, altura das linhas da Ã¡rvore e indentaÃ§Ã£o.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

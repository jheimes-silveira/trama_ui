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
                tooltip: 'Copiar código',
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: code));
                  ScaffoldMessenger.maybeOf(context)?.showSnackBar(
                    const SnackBar(content: Text('Código copiado.')),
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
      title: 'TrJsonView — Código',
      description:
          'Copie e adapte: modelo mínimo, uso com controller e toolbar externa '
          '(salvar só quando válido) e personalização via TrJsonViewTheme/TrJsonViewStyle.',
      componentPath: 'lib/src/components/json_view/tr_json_view.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso básico',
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
            title: 'Uso em situação real — controller + toolbar externa',
            description:
                'Controller fora do widget: Formatar/Minificar/Salvar (só quando válido) '
                'e ir ao primeiro diagnóstico.',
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
            title: 'Uso avançado — tema, labels e edições por caminho',
            description:
                'Tema registrado no TrTheme principal, textos em pt-BR substituíveis e '
                'edições programáticas via TrJsonPath.',
            child: _snippet(
              context,
              '// main.dart — tema principal com editor customizado\n'
              'MaterialApp(\n'
              '  theme: TrTheme.light(\n'
              '    jsonViewTheme: TrJsonViewTheme.fromTrTheme(theme).copyWith(\n'
              '      style: TrJsonViewStyle.inherit(theme)\n'
              '          .copyWith(fontSize: 14, rowHeight: 36),\n'
              '    ),\n'
              '  ),\n'
              ')\n\n'
              '// Na tela — labels e acessibilidade\n'
              'TrJsonView(\n'
              '  controller: controller,\n'
              '  labels: const TrJsonViewLabels.ptBR().copyWith(format: \'Pretty\'),\n'
              "  semanticsLabel: 'Editor de configurações',\n"
              ')\n\n'
              '// Edições programáticas\n'
              "controller.updateValue(TrJsonPath.parse('\$.tema'), 'claro');\n"
              "controller.renameKey(TrJsonPath.parse('\$.tema'), 'aparencia');\n"
              "controller.addChild(TrJsonPath.root, keyHint: 'recursoNovo');\n",
            ),
          ),
          ComponentSection(
            title: 'Parâmetros de TrJsonView',
            description: 'API pública do widget principal.',
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                ParamRow(
                  param: 'json',
                  type: 'Object?',
                  description: 'Documento inicial: String (texto JSON) ou valor já decodificado. Nunca junto com controller.',
                ),
                ParamRow(
                  param: 'controller',
                  type: 'TrJsonViewController?',
                  description: 'Controla texto, valor válido, modo, busca e histórico de fora.',
                ),
                ParamRow(
                  param: 'onChanged',
                  type: 'ValueChanged<Object?>?',
                  description:
                      'Dispara somente com documento válido, já decodificado.',
                ),
                ParamRow(
                  param: 'onTextChanged',
                  type: 'ValueChanged<String>?',
                  description: 'Dispara a cada mudança do texto bruto.',
                ),
                ParamRow(
                  param: 'onErrorsChanged',
                  type: 'ValueChanged<List<TrJsonDiagnostic>>?',
                  description:
                      'Lista de diagnósticos (vazia = válido) quando muda.',
                ),
                ParamRow(
                  param: 'mode',
                  type: 'TrJsonViewMode?',
                  description:
                      'Modo inicial sem controller (árvore por padrão).',
                ),
                ParamRow(
                  param: 'readOnly',
                  type: 'bool',
                  defaultValue: 'false',
                  description:
                      'Trava edição/formatação; busca e navegação continuam.',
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
                  description: 'Números de linha na vista de texto e preferência de quebra.',
                ),
                ParamRow(
                  param: 'indent / initialExpandDepth',
                  type: 'int',
                  defaultValue: '2 / 1',
                  description: 'Indentação ao formatar e profundidade inicial da árvore.',
                ),
                ParamRow(
                  param: 'theme / style',
                  type: 'TrJsonViewTheme? / TrJsonViewStyle?',
                  description: 'Tema/estilo pontuais (prioridade sobre a extensão do ThemeData).',
                ),
                ParamRow(
                  param: 'labels',
                  type: 'TrJsonViewLabels',
                  defaultValue: 'ptBR()',
                  description: 'Todos os textos da UI (pt-BR padrão; english() disponível).',
                ),
                ParamRow(
                  param: 'toolbarActions / borderRadius / semanticsLabel',
                  type: 'List<Widget>? / BorderRadiusGeometry? / String?',
                  description:
                      'Ações extras, raio e rótulo acessível do contêiner.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Propriedades de TrJsonViewStyle',
            description: 'Tokens customizáveis via TrJsonViewStyle.inherit(theme).copyWith(...).',
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                ParamRow(
                  param: 'backgroundColor / surfaceColor / toolbarColor',
                  type: 'Color',
                  description: 'Fundos do editor, superfícies e barra (surface/surfaceVariant).',
                ),
                ParamRow(
                  param: 'keyColor / stringColor / numberColor',
                  type: 'Color',
                  description: 'Cores de sintaxe: chaves (primary), textos (success), números (secondary).',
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
                      'Raio do contêiner do editor (borderRadius.md do tema).',
                ),
                ParamRow(
                  param: 'fontSize / rowHeight / indentWidth',
                  type: 'double',
                  defaultValue: '13 / 34 / 20',
                  description: 'Fonte monospace, altura das linhas da árvore e indentação.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

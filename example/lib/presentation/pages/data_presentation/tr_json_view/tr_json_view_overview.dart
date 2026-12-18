import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

const String _backofficeJson =
    '{\n'
    '  "tema": "escuro",\n'
    '  "idioma": "pt-BR",\n'
    '  "recursos": {\n'
    '    "exportacao": true,\n'
    '    "limiteItens": 250\n'
    '  },\n'
    '  "tags": ["admin", "suporte"]\n'
    '}';

const String _apiPayloadJson =
    '{\n'
    '  "id": "ped_1042",\n'
    '  "status": "confirmado",\n'
    '  "cliente": { "nome": "Maria Silva", "vipina": false },\n'
    '  "itens": [\n'
    '    { "sku": "CAM-01", "qtd": 2 },\n'
    '    { "sku": "LEN-09", "qtd": 1 }\n'
    '  ],\n'
    '  "total": 349.9,\n'
    '  "cupom": null\n'
    '}';

const String _settingsJson =
    '{\n'
    '  "nomeLoja": "Trama Store",\n'
    '  "notificacoes": { "email": true, "push": false },\n'
    '  "horarioFuncionamento": { "abre": "08:00", "fecha": "18:00" }\n'
    '}';

/// Overview and interactive playground for [TrJsonView].
class TrJsonViewOverviewPage extends StatefulWidget {
  /// Creates a [TrJsonViewOverviewPage].
  const TrJsonViewOverviewPage({super.key});

  @override
  State<TrJsonViewOverviewPage> createState() => _TrJsonViewOverviewPageState();
}

class _TrJsonViewOverviewPageState extends State<TrJsonViewOverviewPage> {
  late final TrJsonViewController _controller = TrJsonViewController(
    text: _backofficeJson,
    initialExpandDepth: 2,
  );

  String? _savedMessage;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onChanged);
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _controller.removeListener(_onChanged);
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    setState(() {
      if (_controller.isValid) {
        _savedMessage =
            'ConfiguraÃ§Ã£o salva: ${_controller.text.length} caracteres.';
        _errorMessage = null;
      } else {
        _savedMessage = null;
        _errorMessage = 'Corrija os erros antes de salvar.';
      }
    });
  }

  Widget _chip(TrTheme ds, String label, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: ds.spacing.sm,
          vertical: ds.spacing.xxs,
        ),
        decoration: BoxDecoration(
          color: active ? ds.colors.primaryContainer : ds.colors.surface,
          borderRadius: ds.borderRadius.sm,
          border: Border.all(
            color: active ? ds.colors.primary : ds.colors.outlineVariant,
          ),
        ),
        child: Text(
          label,
          style: ds.typography.labelSmall.copyWith(
            color: active
                ? ds.colors.onPrimaryContainer
                : ds.colors.onSurfaceVariant,
            fontWeight: active ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final mode = _controller.mode;

    return DocumentationPage(
      title: 'TrJsonView',
      description:
          'Editor JSON com vista em Ã¡rvore e vista de texto: busca, expansÃ£o, ediÃ§Ã£o '
          'inline, marcas precisas de erro de delimitadores e callbacks de validade. '
          'Toda a aparÃªncia deriva dos tokens do tema (TrJsonViewTheme), sem dependÃªncias externas.',
      componentPath: 'lib/src/components/json_view/tr_json_view.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Alterne entre Ãrvore e Texto, busque com Ctrl+F, edite um valor na Ã¡rvore '
                '(clique) e use Formatar/Minificar. Salvar sÃ³ Ã© permitido com o documento vÃ¡lido.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.xs,
                    runSpacing: ds.spacing.xs,
                    children: <Widget>[
                      _chip(
                        ds,
                        'Ãrvore',
                        mode == TrJsonViewMode.tree,
                        () => _controller.setMode(TrJsonViewMode.tree),
                      ),
                      _chip(
                        ds,
                        'Texto',
                        mode == TrJsonViewMode.text,
                        () => _controller.setMode(TrJsonViewMode.text),
                      ),
                      _chip(ds, 'Formatar', false, _controller.format),
                      _chip(ds, 'Minificar', false, _controller.minify),
                      _chip(ds, 'Salvar', false, _save),
                    ],
                  ),
                  SizedBox(height: ds.spacing.sm),
                  if (_savedMessage != null)
                    Padding(
                      padding: EdgeInsets.only(bottom: ds.spacing.xs),
                      child: Text(
                        _savedMessage!,
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.success,
                        ),
                      ),
                    ),
                  if (_errorMessage != null)
                    Padding(
                      padding: EdgeInsets.only(bottom: ds.spacing.xs),
                      child: Text(
                        _errorMessage!,
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.error,
                        ),
                      ),
                    ),
                  SizedBox(
                    height: 520,
                    child: TrJsonView(
                      controller: _controller,
                      semanticsLabel: 'Editor de configuraÃ§Ã£o JSON',
                    ),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Onde usar e onde nÃ£o usar',
            description: 'Diretrizes prÃ¡ticas de aplicaÃ§Ã£o do TrJsonView.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title:
                      'Use para editar configuraÃ§Ãµes JSON (backoffice/admin)',
                  description:
                      'A Ã¡rvore facilita localizar chaves aninhadas e a vista de texto '
                      'mantÃ©m o documento bruto sempre disponÃ­vel, com erros precisos.',
                  code:
                      'TrJsonView(\n'
                      "  json: '{\"tema\": \"escuro\"}',\n"
                      '  onChanged: (value) => salvar(value),\n'
                      ')',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Controle pelo TrJsonViewController',
                  description:
                      'Formate, minifique, ordene chaves e navegue por diagnÃ³sticos de fora '
                      'com um controller â€” ideal para toolbars prÃ³prias (Salvar sÃ³ quando vÃ¡lido).',
                  code:
                      'final controller = TrJsonViewController(json: raw);\n'
                      'controller.format();\n'
                      'controller.goToDiagnostic(0);',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Personalize pelo tema principal',
                  description:
                      'Ajuste TrJsonViewTheme em TrTheme.light(jsonViewTheme: ...) ou '
                      'trJsonViewStyleFromTrTheme(theme).copyWith(...) para herdar claro/escuro.',
                  code:
                      'theme: TrTheme.light(\n'
                      '  jsonViewTheme: trJsonViewThemeFromTrTheme(theme)\n'
                      '      .copyWith(fontSize: 14),\n'
                      ')',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'NÃ£o use para exibir JSON estÃ¡tico sem ediÃ§Ã£o',
                  description:
                      'Se o usuÃ¡rio sÃ³ lÃª, prefira um viewer leve (texto/selectable). '
                      'Use readOnly no TrJsonView apenas quando busca/Ã¡rvore ajudam a inspecionar.',
                  code:
                      '// Somente leitura para inspeÃ§Ã£o:\n'
                      'TrJsonView(json: payload, readOnly: true)',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'NÃ£o persista texto invÃ¡lido achando que onChanged dispara',
                  description:
                      'onChanged sÃ³ dispara com documento vÃ¡lido. Texto quebrado vai para '
                      'onErrorsChanged e a Ã¡rvore mantÃ©m a Ãºltima versÃ£o vÃ¡lida.',
                  code:
                      'TrJsonView(\n'
                      '  onChanged: salvar, // sÃ³ vÃ¡lido\n'
                      '  onErrorsChanged: (erros) => mostrar(erros),\n'
                      ')',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em SituaÃ§Ãµes Reais',
            description:
                'O mesmo componente em trÃªs contextos: configuraÃ§Ã£o de backoffice editÃ¡vel, '
                'inspeÃ§Ã£o de payload de API somente-leitura e editor de configuraÃ§Ãµes da loja.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                TrCard(
                  title: const Text('ConfiguraÃ§Ã£o de backoffice'),
                  subtitle: const Text(
                    'Edite recursos e limites; a busca destaca as chaves.',
                  ),
                  child: SizedBox(
                    height: 340,
                    child: TrJsonView(
                      json: _backofficeJson,
                      initialExpandDepth: 2,
                      semanticsLabel: 'ConfiguraÃ§Ã£o de backoffice',
                    ),
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                TrCard(
                  title: const Text('Payload de API â€” somente leitura'),
                  subtitle: const Text(
                    'Inspecione a resposta sem risco de ediÃ§Ã£o acidental.',
                  ),
                  child: SizedBox(
                    height: 340,
                    child: TrJsonView(
                      json: _apiPayloadJson,
                      readOnly: true,
                      initialExpandDepth: 2,
                      semanticsLabel: 'Payload da API',
                    ),
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                TrCard(
                  title: const Text('ConfiguraÃ§Ãµes da loja'),
                  subtitle: const Text(
                    'Edite notificaÃ§Ãµes e horÃ¡rios na Ã¡rvore ou no texto.',
                  ),
                  child: SizedBox(
                    height: 340,
                    child: TrJsonView(
                      json: _settingsJson,
                      initialExpandDepth: 2,
                      semanticsLabel: 'ConfiguraÃ§Ãµes da loja',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

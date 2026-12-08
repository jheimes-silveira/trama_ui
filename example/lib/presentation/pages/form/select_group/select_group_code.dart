import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrSelectGroup].
class SelectGroupCodePage extends StatelessWidget {
  /// Creates a [SelectGroupCodePage].
  const SelectGroupCodePage({super.key});

  static const String _basicSnippet = '''
TrSelectGroup<String>.radio(
  initialValue: 'mensal',
  label: const Text('Plano de assinatura'),
  items: const <TrSelectGroupItem<String>>[
    TrSelectGroupItem<String>(
      value: 'mensal',
      label: Text('Mensal'),
    ),
    TrSelectGroupItem<String>(
      value: 'anual',
      label: Text('Anual'),
    ),
  ],
);''';

  static const String _realSnippet = '''
// Checkbox com validação dentro de um Form
TrSelectGroup<String>.checkbox(
  controller: channelsController,
  label: const Text('Canais de notificação'),
  description: const Text('Escolha como deseja receber alertas.'),
  validator: (value) {
    if (value == null || value.isEmpty) {
      return 'Selecione ao menos uma opção';
    }
    return null;
  },
  items: const <TrSelectGroupItem<String>>[
    TrSelectGroupItem<String>(
      value: 'Email',
      label: Text('E-mail'),
      description: Text('Resumo diário no seu inbox.'),
    ),
    TrSelectGroupItem<String>(
      value: 'Push',
      label: Text('Push'),
      description: Text('Alertas instantâneos no app.'),
    ),
  ],
);''';

  static const String _advancedSnippet = '''
// Controlador explícito + estilo customizado + semântica
final controller = TrSelectGroupController<String>.radio(value: 'pro');

TrSelectGroup<String>.radio(
  controller: controller,
  semanticsLabel: 'Seleção do plano atual',
  style: TrSelectGroupStyle.inherit(TrTheme.of(context)).copyWith(
    itemSpacing: TrTheme.of(context).spacing.lg,
    radioStyle: TrRadioStyle.inherit(TrTheme.of(context)).copyWith(
      selectedBorderColor: TrTheme.of(context).colors.secondary,
      dotColor: TrTheme.of(context).colors.secondary,
    ),
  ),
  items: const <TrSelectGroupItem<String>>[
    TrSelectGroupItem<String>(value: 'pro', label: Text('Pro')),
    TrSelectGroupItem<String>(
      value: 'enterprise',
      label: Text('Enterprise'),
      enabled: false,
    ),
  ],
);''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSelectGroup — Código',
      description:
          'Exemplos copiáveis e referência completa de parâmetros do componente e de TrSelectGroupStyle.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico (rádio)',
            description:
                'Grupo de seleção exclusiva com uma opção pré-selecionada.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Uso em Situação Real (checkbox + validação)',
            description:
                'Combinação de descrições auxiliares, seleção múltipla e validator integrado ao Form.',
            child: _CopyableSnippet(code: _realSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Avançado: Controlador, Estilo e Semântica',
            description:
                'Use um TrSelectGroupController para ler/controlar a seleção, personalize o estilo via copyWith e informe semanticsLabel em contextos ambíguos.',
            child: _CopyableSnippet(code: _advancedSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros de TrSelectGroup',
            description: 'Contrato público do construtor padrão e factories.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'items',
                  type: 'List<TrSelectGroupItem<T>>',
                  defaultValue: 'obrigatório',
                  isRequired: true,
                  description:
                      'Lista de opções exibidas; cada item possui value, label, description e enabled.',
                ),
                ParamRow(
                  param: 'controller',
                  type: 'TrSelectGroupController<T>?',
                  description:
                      'Controlador externo da seleção. Mutuamente exclusivo com initialValue.',
                ),
                ParamRow(
                  param: 'initialValue',
                  type: 'Set<T>?',
                  defaultValue: '{}',
                  description:
                      'Seleção inicial quando não há controller. Em .radio recebe um T único.',
                ),
                ParamRow(
                  param: 'mode',
                  type: 'TrSelectGroupMode?',
                  defaultValue: 'checkbox',
                  description:
                      'Modo de seleção (radio ou checkbox). Inferido do controller quando presente.',
                ),
                ParamRow(
                  param: 'onChanged',
                  type: 'ValueChanged<Set<T>>?',
                  description:
                      'Callback chamado a cada alteração na seleção.',
                ),
                ParamRow(
                  param: 'label',
                  type: 'Widget?',
                  description: 'Rótulo do grupo, exibido acima das opções.',
                ),
                ParamRow(
                  param: 'description',
                  type: 'Widget?',
                  description: 'Texto auxiliar exibido abaixo do label.',
                ),
                ParamRow(
                  param: 'error',
                  type: 'Widget?',
                  description:
                      'Mensagem de erro customizada. Sobrepõe o errorText do FormField.',
                ),
                ParamRow(
                  param: 'style',
                  type: 'TrSelectGroupStyle?',
                  defaultValue: 'inherit(TrTheme)',
                  description:
                      'Espaçamento entre itens e estilos de label, radio e checkbox.',
                ),
                ParamRow(
                  param: 'semanticsLabel',
                  type: 'String?',
                  description:
                      'Rótulo acessível anunciado para o grupo inteiro, útil quando o label visual é insuficiente.',
                ),
                ParamRow(
                  param: 'enabled',
                  type: 'bool',
                  defaultValue: 'true',
                  description:
                      'Habilita ou desabilita todo o grupo (itens ficam não interativos).',
                ),
                ParamRow(
                  param: 'validator',
                  type: 'FormFieldValidator<Set<T>>?',
                  description:
                      'Validação integrada ao Form do Flutter.',
                ),
                ParamRow(
                  param: 'onSaved',
                  type: 'FormFieldSetter<Set<T>>?',
                  description: 'Callback disparado ao salvar o Form.',
                ),
                ParamRow(
                  param: 'autovalidateMode',
                  type: 'AutovalidateMode?',
                  description:
                      'Controla quando a validação automática é executada.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'TrSelectGroupItem',
            description: 'Contrato de cada opção do grupo.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'value',
                  type: 'T',
                  defaultValue: 'obrigatório',
                  isRequired: true,
                  description: 'Valor de domínio associado à opção.',
                ),
                ParamRow(
                  param: 'label',
                  type: 'Widget',
                  defaultValue: 'obrigatório',
                  isRequired: true,
                  description: 'Rótulo principal exibido ao lado do controle.',
                ),
                ParamRow(
                  param: 'description',
                  type: 'Widget?',
                  description: 'Texto auxiliar secundário abaixo do label.',
                ),
                ParamRow(
                  param: 'enabled',
                  type: 'bool',
                  defaultValue: 'true',
                  description:
                      'Define se apenas esta opção é interativa.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'TrSelectGroupController',
            description:
                'Gerencia os valores selecionados respeitando modo, mínimo e máximo.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: '.radio({value})',
                  type: 'factory',
                  description:
                      'Cria um controlador de seleção única (max = 1).',
                ),
                ParamRow(
                  param: '.checkbox({value, min, max})',
                  type: 'factory',
                  defaultValue: 'min: 0',
                  description:
                      'Cria um controlador de múltipla escolha com limites opcionais.',
                ),
                ParamRow(
                  param: 'select(item)',
                  type: 'void',
                  description: 'Seleciona um item respeitando o modo e max.',
                ),
                ParamRow(
                  param: 'deselect(item)',
                  type: 'void',
                  description: 'Desmarca um item respeitando o min.',
                ),
                ParamRow(
                  param: 'toggle(item)',
                  type: 'void',
                  description: 'Alterna a seleção respeitando modo, min e max.',
                ),
                ParamRow(
                  param: 'clear()',
                  type: 'void',
                  description: 'Limpa a seleção quando min é 0.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Propriedades de TrSelectGroupStyle',
            description:
                'Tokens customizáveis via TrSelectGroupStyle.inherit(theme).copyWith(...).',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'itemSpacing',
                  type: 'double',
                  defaultValue: 'spacing.sm',
                  description: 'Espaçamento vertical entre as opções.',
                ),
                ParamRow(
                  param: 'labelStyle',
                  type: 'TrLabelStyle',
                  description:
                      'Estilo do rótulo/descrição/erro encaminhado ao TrLabel.',
                ),
                ParamRow(
                  param: 'radioStyle',
                  type: 'TrRadioStyle',
                  description:
                      'Estilo dos itens em modo rádio (borda, ponto, tamanho).',
                ),
                ParamRow(
                  param: 'checkboxStyle',
                  type: 'TrCheckboxStyle',
                  description:
                      'Estilo dos itens em modo checkbox (fundo, borda, check).',
                ),
                ParamRow(
                  param: 'errorTextStyle',
                  type: 'TextStyle',
                  description:
                      'Estilo do texto de erro exibido quando a validação falha.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CopyableSnippet extends StatelessWidget {
  const _CopyableSnippet({required this.code, required this.ds});

  final String code;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Align(
            alignment: Alignment.centerRight,
            child: TrIconButton(
              icon: TrIcons.copy,
              tooltip: 'Copiar snippet',
              size: 18,
              onPressed: () {
                Clipboard.setData(ClipboardData(text: code));
                ScaffoldMessenger.maybeOf(context)?.showSnackBar(
                  const SnackBar(content: Text('Código copiado!')),
                );
              },
            ),
          ),
          SelectableText(
            code,
            style: ds.typography.bodySmall.copyWith(
              fontFamily: 'monospace',
              color: ds.colors.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

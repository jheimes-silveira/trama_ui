import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrFixedBottomBar`.
final class FixedBottomBarCode extends ComponentCodeTab<TrFixedBottomBar> {
  /// Cria uma [FixedBottomBarCode].
  const FixedBottomBarCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrFixedBottomBar(
  style: TrFixedBottomBarStyle.row,
  textNegative: 'Cancelar',
  onPressedNegative: () => Navigator.pop(context),
  textPositive: 'Salvar',
  onPressedPositive: _onSave,
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Integrado ao TrScaffold com loading',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrScaffold(
  fixedBottomBar: TrFixedBottomBar(
    style: TrFixedBottomBarStyle.row,
    text: 'Revise os campos obrigatórios antes de enviar.',
    textNegative: 'Voltar',
    onPressedNegative: () => Navigator.pop(context),
    textPositive: 'Salvar alterações',
    onPressedPositive: _isValid ? _save : null,
    isLoadingPositive: _isSaving,
  ),
  body: const CustomerFormBody(),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrFixedBottomBar({textPositive, onPressedPositive, ...})',
      whenToUse: 'Barra de ações fixa no rodapé de formulários e detalhes.',
      requiredParameters: [],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'textPositive',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo do botão de ação positiva (primário).',
    ),
    DocumentationParameter(
      name: 'onPressedPositive',
      type: 'VoidCallback?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Callback invocado ao pressionar o botão positivo.',
    ),
    DocumentationParameter(
      name: 'textNegative',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo do botão de ação negativa (secundário).',
    ),
    DocumentationParameter(
      name: 'onPressedNegative',
      type: 'VoidCallback?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Callback invocado ao pressionar o botão negativo.',
    ),
    DocumentationParameter(
      name: 'center',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Widget opcional posicionado entre ou acima dos botões.',
    ),
    DocumentationParameter(
      name: 'text',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Legenda informativa opcional exibida acima dos botões.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrFixedBottomBarStyle',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'TrFixedBottomBarStyle.column',
      description: 'Disposição de layout das ações (row ou column).',
    ),
    DocumentationParameter(
      name: 'isLoadingPositive',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Exibe loading no botão positivo e bloqueia toques.',
    ),
    DocumentationParameter(
      name: 'isLoadingNegative',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Exibe loading no botão negativo e bloqueia toques.',
    ),
  ];

  @override
  List<DocumentationEnumReference> get enums => [
    DocumentationEnumReference(
      name: 'TrFixedBottomBarStyle',
      values: const [
        DocumentationEnumValue(
          name: 'TrFixedBottomBarStyle.row',
          description: 'Ações posicionadas lado a lado em linha.',
        ),
        DocumentationEnumValue(
          name: 'TrFixedBottomBarStyle.column',
          description: 'Ações empilhadas verticalmente em coluna.',
        ),
      ],
    ),
  ];
}

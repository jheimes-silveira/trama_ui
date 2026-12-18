import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrTopSnackbar` (guia de migração para `TrToast`).
final class TopSnackbarCode extends ComponentCodeTab<TrToast> {
  /// Cria uma [TopSnackbarCode].
  const TopSnackbarCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso recomendado (TrToast)',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

const TrToast.success(
  title: Text('Operação concluída'),
  description: Text('Os dados foram salvos com sucesso.'),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Migrando de TrTopSnackbar para showTrToast',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
// Antes (depreciado):
// TrTopSnackbar.showSuccess(context, 'Pedido salvo com sucesso');

// Depois (recomendado):
showTrToast(
  context: context,
  title: const Text('Pedido salvo com sucesso'),
  variant: TrToastVariant.success,
);''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature:
          'showTopSnackBar(OverlayState overlayState, Widget child, {...})',
      whenToUse: 'API imperativa legada de overlay (prefira TrToast / showTrToast em código novo).',
      requiredParameters: ['overlayState', 'child'],
      differencesFromDefault:
          'TrTopSnackbar é uma classe estática depreciada; use TrToast.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'overlayState',
      type: 'OverlayState',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Overlay onde a notificação será inserida.',
    ),
    DocumentationParameter(
      name: 'child',
      type: 'Widget',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Widget exibido dentro do banner animado.',
    ),
    DocumentationParameter(
      name: 'displayDuration',
      type: 'Duration',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'Duration(milliseconds: 3000)',
      description: 'Tempo de permanência visível antes da dispensa automática.',
    ),
    DocumentationParameter(
      name: 'dismissType',
      type: 'DismissType',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'DismissType.onTap',
      description: 'Gesto que dispensa o snackbar (onTap, onSwipe ou none).',
    ),
    DocumentationParameter(
      name: 'snackBarPosition',
      type: 'SnackBarPosition',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'SnackBarPosition.top',
      description: 'Posição vertical no overlay (top ou bottom).',
    ),
    DocumentationParameter(
      name: 'persistent',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Quando true, desativa o fechamento automático por timer.',
    ),
  ];

  @override
  List<DocumentationEnumReference> get enums => [
    DocumentationEnumReference(
      name: 'DismissType',
      values: const [
        DocumentationEnumValue(
          name: 'DismissType.onTap',
          description: 'Dispensa a notificação ao tocar no cartão.',
        ),
        DocumentationEnumValue(
          name: 'DismissType.onSwipe',
          description: 'Permite dispensar arrastando para fora da tela.',
        ),
        DocumentationEnumValue(
          name: 'DismissType.none',
          description: 'Desativa dispensa manual por gesto.',
        ),
      ],
    ),
    DocumentationEnumReference(
      name: 'SnackBarPosition',
      values: const [
        DocumentationEnumValue(
          name: 'SnackBarPosition.top',
          description: 'Exibe o snackbar ancorado no topo da tela.',
        ),
        DocumentationEnumValue(
          name: 'SnackBarPosition.bottom',
          description: 'Exibe o snackbar ancorado na base da tela.',
        ),
      ],
    ),
  ];
}

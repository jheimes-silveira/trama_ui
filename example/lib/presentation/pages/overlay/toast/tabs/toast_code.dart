import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrToast`.
final class ToastCode extends ComponentCodeTab<TrToast> {
  /// Cria uma [ToastCode].
  const ToastCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

const TrToast(
  title: Text('Link copiado'),
  description: Text('Pronto para compartilhar.'),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Exibição imperativa com showTrToast',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
showTrToast(
  context: context,
  variant: TrToastVariant.success,
  title: const Text('Alterações salvas'),
  description: const Text('As configurações do projeto foram atualizadas.'),
  showCloseButton: true,
);''',
    ),
    DocumentationCodeSnippet(
      title: 'TrToast.success',
      constructorName: 'TrToast.success',
      kind: DocumentationSnippetKind.namedConstructor,
      code: '''
const TrToast.success(
  title: Text('Deploy concluído'),
  description: Text('Versão 2.4 ativa em produção.'),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'TrToast.warning',
      constructorName: 'TrToast.warning',
      kind: DocumentationSnippetKind.namedConstructor,
      code: '''
const TrToast.warning(
  title: Text('Sessão expirando'),
  description: Text('Salve seu trabalho nos próximos minutos.'),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'TrToast.destructive',
      constructorName: 'TrToast.destructive',
      kind: DocumentationSnippetKind.namedConstructor,
      code: '''
TrToast.destructive(
  title: const Text('Erro ao enviar arquivo'),
  description: const Text('O tamanho máximo permitido é 10 MB.'),
  showCloseButton: true,
  onDismiss: _dismiss,
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrToast({required title, variant, ...})',
      whenToUse: 'Notificação neutra ou com variante dinâmica.',
      requiredParameters: ['title'],
      differencesFromDefault:
          'Construtor padrão (variant = TrToastVariant.default_).',
    ),
    DocumentationConstructor(
      name: 'TrToast.success',
      signature: 'TrToast.success({required title, ...})',
      whenToUse: 'Confirmação positiva de ação concluída.',
      requiredParameters: ['title'],
      differencesFromDefault: 'Fixa variant = TrToastVariant.success.',
    ),
    DocumentationConstructor(
      name: 'TrToast.warning',
      signature: 'TrToast.warning({required title, ...})',
      whenToUse: 'Alertas preventivos não bloqueantes.',
      requiredParameters: ['title'],
      differencesFromDefault: 'Fixa variant = TrToastVariant.warning.',
    ),
    DocumentationConstructor(
      name: 'TrToast.destructive',
      signature: 'TrToast.destructive({required title, ...})',
      whenToUse: 'Feedback de erro ou falha de operação.',
      requiredParameters: ['title'],
      differencesFromDefault: 'Fixa variant = TrToastVariant.destructive.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'title',
      type: 'Widget',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Widget de título principal do toast.',
    ),
    DocumentationParameter(
      name: 'description',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Texto complementar exibido abaixo do título.',
    ),
    DocumentationParameter(
      name: 'icon',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (ícone semântico da variante)',
      description: 'Ícone inicial customizado que substitui o padrão.',
    ),
    DocumentationParameter(
      name: 'suffix',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Widget de ação opcional (ex.: botão Desfazer).',
    ),
    DocumentationParameter(
      name: 'variant',
      type: 'TrToastVariant',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'TrToastVariant.default_',
      description: 'Variante semântica do toast.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrToastStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrToastStyle.inherit(theme, variant: variant)',
      description: 'Tokens visuais, de alinhamento e temporização.',
    ),
    DocumentationParameter(
      name: 'onDismiss',
      type: 'VoidCallback?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Callback invocado ao acionar o botão de fechar.',
    ),
    DocumentationParameter(
      name: 'showCloseButton',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description:
          'Exibe botão de fechar acessível quando onDismiss é fornecido.',
    ),
    DocumentationParameter(
      name: 'semanticsLabel',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo explícito opcional para o anúncio liveRegion.',
    ),
  ];

  @override
  String get styleName => 'TrToastStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'backgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surface (varia por variant)',
      description: 'Cor de fundo do cartão de toast.',
    ),
    DocumentationParameter(
      name: 'borderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.outline (varia por variant)',
      description: 'Cor da borda do toast.',
    ),
    DocumentationParameter(
      name: 'maxWidth',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '380.0',
      description: 'Largura máxima do cartão de toast.',
    ),
    DocumentationParameter(
      name: 'alignment',
      type: 'AlignmentGeometry',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'AlignmentDirectional.bottomEnd',
      description: 'Posição da pilha de toasts no TrToaster.',
    ),
    DocumentationParameter(
      name: 'defaultDuration',
      type: 'Duration',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'Duration(seconds: 4)',
      description: 'Tempo padrão de exibição antes do fechamento automático.',
    ),
  ];

  @override
  List<DocumentationEnumReference> get enums => [
    DocumentationEnumReference(
      name: 'TrToastVariant',
      values: const [
        DocumentationEnumValue(
          name: 'TrToastVariant.default_',
          description: 'Superfície neutra para mensagens informativas.',
        ),
        DocumentationEnumValue(
          name: 'TrToastVariant.success',
          description: 'Confirmação positiva.',
        ),
        DocumentationEnumValue(
          name: 'TrToastVariant.warning',
          description: 'Aviso preventivo.',
        ),
        DocumentationEnumValue(
          name: 'TrToastVariant.destructive',
          description: 'Erro ou falha crítica.',
        ),
      ],
    ),
  ];
}

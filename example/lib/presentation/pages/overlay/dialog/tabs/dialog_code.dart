import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrDialog`.
final class DialogCode extends ComponentCodeTab<TrDialog> {
  /// Cria uma [DialogCode].
  const DialogCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

await showTrDialog<bool>(
  context: context,
  builder: (ctx) => TrDialog(
    title: const Text('Confirmar ação'),
    body: const Text('Deseja prosseguir com esta operação?'),
    actions: [
      TrButton(variant: TrButtonVariant.outline, 
        onPressed: () => Navigator.of(ctx).pop(false),
        child: const Text('Cancelar'),
      ),
      TrButton(variant: TrButtonVariant.primary, 
        onPressed: () => Navigator.of(ctx).pop(true),
        child: const Text('Confirmar'),
      ),
    ],
  ),
);''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Exclusão com retorno tipado',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
final shouldDelete = await showTrDialog<bool>(
  context: context,
  barrierDismissible: false,
  builder: (ctx) => TrDialog.adaptive(
    title: const Text('Excluir workspace?'),
    body: const Text('Esta ação não pode ser desfeita.'),
    actions: [
      TrButton(variant: TrButtonVariant.outline, 
        onPressed: () => Navigator.of(ctx).pop(false),
        child: const Text('Cancelar'),
      ),
      TrButton(variant: TrButtonVariant.destructive, 
        onPressed: () => Navigator.of(ctx).pop(true),
        child: const Text('Excluir permanentemente'),
      ),
    ],
  ),
);''',
    ),
    DocumentationCodeSnippet(
      title: 'TrDialog.horizontal',
      constructorName: 'TrDialog.horizontal',
      kind: DocumentationSnippetKind.namedConstructor,
      code: '''
TrDialog.horizontal(
  title: const Text('Salvar alterações?'),
  body: const Text('Suas edições serão aplicadas imediatamente.'),
  actions: [
    TrButton(variant: TrButtonVariant.outline, onPressed: _cancel, child: const Text('Cancelar')),
    TrButton(variant: TrButtonVariant.primary, onPressed: _save, child: const Text('Salvar')),
  ],
)''',
    ),
    DocumentationCodeSnippet(
      title: 'TrDialog.vertical',
      constructorName: 'TrDialog.vertical',
      kind: DocumentationSnippetKind.namedConstructor,
      code: '''
TrDialog.vertical(
  title: const Text('Atualização pronta'),
  body: const Text('Reinicie para aplicar a nova versão.'),
  actions: [
    TrButton(variant: TrButtonVariant.primary, onPressed: _restart, child: const Text('Reiniciar agora')),
    TrButton(variant: TrButtonVariant.outline, onPressed: _later, child: const Text('Mais tarde')),
  ],
)''',
    ),
    DocumentationCodeSnippet(
      title: 'TrDialog.adaptive',
      constructorName: 'TrDialog.adaptive',
      kind: DocumentationSnippetKind.namedConstructor,
      code: '''
TrDialog.adaptive(
  title: const Text('Revogar acesso?'),
  body: const Text('O token atual deixará de funcionar imediatamente.'),
  actions: [
    TrButton(variant: TrButtonVariant.outline, onPressed: _cancel, child: const Text('Cancelar')),
    TrButton(variant: TrButtonVariant.destructive, onPressed: _revoke, child: const Text('Revogar')),
  ],
)''',
    ),
    DocumentationCodeSnippet(
      title: 'TrDialog.raw',
      constructorName: 'TrDialog.raw',
      kind: DocumentationSnippetKind.namedConstructor,
      code: '''
const TrDialog.raw(
  child: CustomSuccessCard(),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrDialog({title, body, actions, direction, ...})',
      whenToUse: 'Diálogo padrão com controle explícito da direção das ações.',
      requiredParameters: [],
      differencesFromDefault:
          'Construtor padrão (direction = Axis.horizontal).',
    ),
    DocumentationConstructor(
      name: 'TrDialog.horizontal',
      signature: 'TrDialog.horizontal({title, body, actions, ...})',
      whenToUse: 'Ações dispostas lado a lado.',
      requiredParameters: [],
      differencesFromDefault: 'Fixa direction = Axis.horizontal.',
    ),
    DocumentationConstructor(
      name: 'TrDialog.vertical',
      signature: 'TrDialog.vertical({title, body, actions, ...})',
      whenToUse: 'Ações empilhadas em largura total.',
      requiredParameters: [],
      differencesFromDefault: 'Fixa direction = Axis.vertical.',
    ),
    DocumentationConstructor(
      name: 'TrDialog.adaptive',
      signature: 'TrDialog.adaptive({title, body, actions, ...})',
      whenToUse: 'Alterna horizontal/vertical conforme a largura da tela.',
      requiredParameters: [],
      differencesFromDefault: 'Fixa direction = null (responsivo).',
    ),
    DocumentationConstructor(
      name: 'TrDialog.raw',
      signature: 'TrDialog.raw({required child, ...})',
      whenToUse:
          'Layout totalmente customizado dentro da superfície do diálogo.',
      requiredParameters: ['child'],
      differencesFromDefault:
          'Substitui title/body/actions por um único child.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'title',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Widget de título exibido no topo do diálogo.',
    ),
    DocumentationParameter(
      name: 'body',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Conteúdo principal exibido abaixo do título.',
    ),
    DocumentationParameter(
      name: 'actions',
      type: 'List<Widget>',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'const <Widget>[]',
      description: 'Botões de ação posicionados na base do diálogo.',
    ),
    DocumentationParameter(
      name: 'direction',
      type: 'Axis?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'Axis.horizontal',
      description: 'Direção da barra de ações; null seleciona automaticamente.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrDialogStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrDialogStyle.inherit(theme)',
      description: 'Tokens visuais de superfície, espaçamento e tipografia.',
    ),
    DocumentationParameter(
      name: 'semanticsLabel',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo semântico anunciado para a rota modal.',
    ),
    DocumentationParameter(
      name: 'constraints',
      type: 'BoxConstraints?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (maxWidth do estilo)',
      description: 'Restrições personalizadas de largura/altura do diálogo.',
    ),
  ];

  @override
  String get styleName => 'TrDialogStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'backgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surface',
      description: 'Cor de fundo da superfície do diálogo.',
    ),
    DocumentationParameter(
      name: 'barrierColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.scrim (55% alpha)',
      description: 'Cor do scrim exibido atrás do diálogo em showTrDialog.',
    ),
    DocumentationParameter(
      name: 'borderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.outlineVariant',
      description: 'Cor da borda externa do diálogo.',
    ),
    DocumentationParameter(
      name: 'borderWidth',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '1.0',
      description: 'Espessura da borda em pixels lógicos.',
    ),
    DocumentationParameter(
      name: 'borderRadius',
      type: 'BorderRadiusGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'borderRadius.md',
      description: 'Raio dos cantos do diálogo.',
    ),
    DocumentationParameter(
      name: 'maxWidth',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '420.0',
      description: 'Largura máxima padrão da superfície modal.',
    ),
    DocumentationParameter(
      name: 'transitionDuration',
      type: 'Duration',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'Duration(milliseconds: 200)',
      description: 'Duração da animação de entrada/saída em showTrDialog.',
    ),
  ];
}

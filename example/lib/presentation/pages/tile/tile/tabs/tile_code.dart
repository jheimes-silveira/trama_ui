import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrTile`.
final class TileCode extends ComponentCodeTab<TrTile> {
  /// Cria uma [TileCode].
  const TileCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrTile(
  prefix: const TrIcon(TrIcons.user),
  title: const Text('Perfil'),
  subtitle: const Text('Edite seus dados pessoais'),
  suffix: const TrIcon(TrIcons.chevronRight),
  onPress: () {},
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Item de configuração com metadado',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrTile(
  prefix: const TrIcon(TrIcons.account),
  title: const Text('Autenticação em dois fatores'),
  subtitle: const Text('Aplicativo autenticador configurado'),
  details: const Text('Ativo'),
  suffix: const TrIcon(TrIcons.chevronRight),
  semanticsLabel: 'Autenticação em dois fatores, ativo',
  onPress: () {},
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Customização de estilo via TrTileStyle',
      kind: DocumentationSnippetKind.styling,
      code: '''
final ds = TrTheme.of(context);

TrTile(
  title: const Text('Item compacto'),
  style: TrTileStyle.inherit(ds).copyWith(
    minHeight: 40,
    borderRadius: ds.borderRadius.sm,
  ),
  onPress: () {},
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrTile({required title, ...})',
      whenToUse:
          'Linha de lista interativa ou informativa com slots estruturados.',
      requiredParameters: ['title'],
      differencesFromDefault: 'Construtor padrão.',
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
      description: 'Widget de rótulo primário do tile.',
    ),
    DocumentationParameter(
      name: 'subtitle',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Linha secundária opcional exibida abaixo de title.',
    ),
    DocumentationParameter(
      name: 'details',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Metadados opcionais à direita antes de suffix.',
    ),
    DocumentationParameter(
      name: 'prefix',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Ícone ou avatar inicial do tile.',
    ),
    DocumentationParameter(
      name: 'suffix',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Ícone ou controle final do tile.',
    ),
    DocumentationParameter(
      name: 'onPress',
      type: 'VoidCallback?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Callback invocado ao tocar ou ativar via teclado.',
    ),
    DocumentationParameter(
      name: 'onLongPress',
      type: 'VoidCallback?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Callback invocado em pressão longa.',
    ),
    DocumentationParameter(
      name: 'enabled',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Define se o tile aceita interação do usuário.',
    ),
    DocumentationParameter(
      name: 'selected',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Marca o tile visual e semanticamente como selecionado.',
    ),
    DocumentationParameter(
      name: 'checked',
      type: 'bool?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Estado semântico opcional de marcado.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrTileStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrTileStyle.inherit(theme)',
      description: 'Sobrescrita opcional de tokens visuais e espaçamentos.',
    ),
    DocumentationParameter(
      name: 'semanticsLabel',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo explícito opcional para leitores de tela.',
    ),
    DocumentationParameter(
      name: 'autofocus',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Solicita foco automaticamente ao montar quando interativo.',
    ),
    DocumentationParameter(
      name: 'focusNode',
      type: 'FocusNode?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'FocusNode externo opcional encaminhado para TrTappable.',
    ),
  ];

  @override
  String get styleName => 'TrTileStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'backgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surface',
      description: 'Cor de fundo em repouso.',
    ),
    DocumentationParameter(
      name: 'hoverColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surfaceVariant',
      description: 'Cor de fundo sob hover.',
    ),
    DocumentationParameter(
      name: 'pressedColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surfaceContainerHighest',
      description: 'Cor de fundo enquanto pressionado.',
    ),
    DocumentationParameter(
      name: 'selectedColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.primaryContainer',
      description: 'Cor de fundo quando selected é true.',
    ),
    DocumentationParameter(
      name: 'disabledColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surface',
      description: 'Cor de fundo quando enabled é false.',
    ),
    DocumentationParameter(
      name: 'foregroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.onSurface',
      description: 'Cor padrão de título e ícones.',
    ),
    DocumentationParameter(
      name: 'selectedForegroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.onPrimaryContainer',
      description: 'Cor de primeiro plano quando selecionado.',
    ),
    DocumentationParameter(
      name: 'disabledForegroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.disabled',
      description: 'Cor de primeiro plano quando desabilitado.',
    ),
    DocumentationParameter(
      name: 'borderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.outlineVariant',
      description: 'Cor da borda em tiles isolados.',
    ),
    DocumentationParameter(
      name: 'selectedBorderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.primary',
      description: 'Cor da borda quando selecionado.',
    ),
    DocumentationParameter(
      name: 'disabledBorderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.outlineVariant',
      description: 'Cor da borda quando desabilitado.',
    ),
    DocumentationParameter(
      name: 'titleTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.bodyMedium (w500)',
      description: 'Estilo de texto aplicado a title.',
    ),
    DocumentationParameter(
      name: 'subtitleTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.bodySmall',
      description: 'Estilo de texto aplicado a subtitle.',
    ),
    DocumentationParameter(
      name: 'detailsTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.bodySmall',
      description: 'Estilo de texto aplicado a details.',
    ),
    DocumentationParameter(
      name: 'padding',
      type: 'EdgeInsetsGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'symmetric(h: spacing.md, v: spacing.sm)',
      description: 'Preenchimento interno do tile.',
    ),
    DocumentationParameter(
      name: 'borderRadius',
      type: 'BorderRadiusGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'borderRadius.md',
      description: 'Raio dos cantos para tiles isolados.',
    ),
    DocumentationParameter(
      name: 'tappableStyle',
      type: 'TrTappableStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrTappableStyle.inherit(theme)',
      description: 'Configuração de interação encaminhada ao TrTappable.',
    ),
    DocumentationParameter(
      name: 'borderWidth',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'theme.borderWidth (1.0)',
      description: 'Espessura da borda em pixels lógicos.',
    ),
    DocumentationParameter(
      name: 'prefixSpacing',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'spacing.sm (12.0)',
      description: 'Espaço entre prefix e a coluna de título.',
    ),
    DocumentationParameter(
      name: 'suffixSpacing',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'spacing.sm (12.0)',
      description: 'Espaço entre título, details e suffix.',
    ),
    DocumentationParameter(
      name: 'subtitleSpacing',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '2.0',
      description: 'Espaço vertical entre title e subtitle.',
    ),
    DocumentationParameter(
      name: 'iconSize',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '18.0',
      description: 'Tamanho padrão de ícones em prefix e suffix.',
    ),
    DocumentationParameter(
      name: 'minHeight',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '48.0',
      description: 'Altura mínima da linha interativa.',
    ),
  ];
}

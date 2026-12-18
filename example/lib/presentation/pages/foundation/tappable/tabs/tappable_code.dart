import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrTappable`.
final class TappableCode extends ComponentCodeTab<TrTappable> {
  /// Cria uma [TappableCode].
  const TappableCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      kind: DocumentationSnippetKind.basicUsage,
      title: 'Uso básico',
      code: '''
TrTappable(
  onPress: () => print('Pressionado'),
  child: const Padding(
    padding: EdgeInsets.all(12),
    child: Text('Abrir detalhes'),
  ),
)''',
    ),
    DocumentationCodeSnippet(
      kind: DocumentationSnippetKind.namedConstructor,
      constructorName: 'TrTappable.animated',
      title: 'Construtor nomeado TrTappable.animated',
      code: '''
TrTappable.animated(
  onPress: () => print('Ação animada'),
  borderRadius: BorderRadius.circular(12),
  child: const Padding(
    padding: EdgeInsets.all(12),
    child: Text('Card com bounce'),
  ),
)''',
    ),
    DocumentationCodeSnippet(
      kind: DocumentationSnippetKind.realScenario,
      title: 'Builder sensível ao estado com feedback háptico',
      code: '''
TrTappable.animated(
  selected: isSelected,
  enableFeedback: true,
  semanticsLabel: 'Selecionar plano Pro',
  onPress: () => setState(() => isSelected = !isSelected),
  builder: (context, states, child) {
    final ds = TrTheme.of(context);
    final hovered = states.contains(WidgetState.hovered);
    return Container(
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: hovered ? ds.colors.surfaceContainerHighest : ds.colors.surface,
        borderRadius: ds.borderRadius.md,
        border: Border.all(
          color: isSelected ? ds.colors.primary : ds.colors.outlineVariant,
        ),
      ),
      child: const Text('Plano Pro'),
    );
  },
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrTappable({child, builder, onPress, ...})',
      whenToUse: 'Superfície interativa padrão sem animação de escala.',
      differencesFromDefault: 'Construtor padrão.',
    ),
    DocumentationConstructor(
      name: 'TrTappable.animated',
      isDefault: false,
      signature: 'TrTappable.animated({child, builder, onPress, ...})',
      whenToUse:
          'Quando desejar feedback tátil de escala (bounce) ao pressionar.',
      differencesFromDefault: 'Define bounce: true automaticamente.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'child',
      type: 'Widget?',
      description:
          'Filho estático renderizado diretamente ou encaminhado para builder.',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
    ),
    DocumentationParameter(
      name: 'builder',
      type: 'TrTappableWidgetBuilder?',
      description: 'Builder opcional que recebe o Set<WidgetState> ativo.',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrTappableStyle?',
      description: 'Sobrescrita opcional de cursor, overlay, raio e escala.',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'TrTappableStyle.inherit(theme)',
    ),
    DocumentationParameter(
      name: 'onPress',
      type: 'VoidCallback?',
      description: 'Callback invocado ao tocar ou ativar por Enter/Space.',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
    ),
    DocumentationParameter(
      name: 'onLongPress',
      type: 'VoidCallback?',
      description: 'Callback invocado em pressão longa.',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
    ),
    DocumentationParameter(
      name: 'onSecondaryPress',
      type: 'VoidCallback?',
      description: 'Callback invocado ao clicar com o botão secundário.',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
    ),
    DocumentationParameter(
      name: 'onHoverChange',
      type: 'ValueChanged<bool>?',
      description: 'Chamado sempre que o estado de hover muda.',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
    ),
    DocumentationParameter(
      name: 'onFocusChange',
      type: 'ValueChanged<bool>?',
      description: 'Chamado sempre que o estado de foco muda.',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
    ),
    DocumentationParameter(
      name: 'onStateChange',
      type: 'ValueChanged<Set<WidgetState>>?',
      description: 'Chamado sempre que o Set<WidgetState> resolvido muda.',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
    ),
    DocumentationParameter(
      name: 'focusNode',
      type: 'FocusNode?',
      description: 'FocusNode externo opcional.',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
    ),
    DocumentationParameter(
      name: 'autofocus',
      type: 'bool',
      description: 'Solicita foco automaticamente ao ser montado.',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
    ),
    DocumentationParameter(
      name: 'excludeFocus',
      type: 'bool',
      description: 'Remove o controle da navegação de foco por teclado.',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
    ),
    DocumentationParameter(
      name: 'enabled',
      type: 'bool?',
      description: 'Sobrescrita explícita de habilitação; quando null, depende dos callbacks.',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
    ),
    DocumentationParameter(
      name: 'selected',
      type: 'bool',
      description: 'Indica se o controle está selecionado semanticamente.',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
    ),
    DocumentationParameter(
      name: 'semanticsButton',
      type: 'bool',
      description: 'Expõe Semantics(button: true).',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
    ),
    DocumentationParameter(
      name: 'semanticsLabel',
      type: 'String?',
      description: 'Rótulo de acessibilidade encaminhado para Semantics.',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
    ),
    DocumentationParameter(
      name: 'behavior',
      type: 'HitTestBehavior',
      description: 'Comportamento de hit test para gestos de ponteiro.',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'HitTestBehavior.opaque',
    ),
    DocumentationParameter(
      name: 'enableFeedback',
      type: 'bool',
      description: 'Dispara HapticFeedback.selectionClick ao pressionar.',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
    ),
    DocumentationParameter(
      name: 'bounce',
      type: 'bool',
      description: 'Aplica animação de escala ao pressionar.',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false (true em .animated)',
    ),
    DocumentationParameter(
      name: 'alwaysShowFocusOutline',
      type: 'bool',
      description: 'Exibe o anel de foco mesmo no modo de destaque por toque.',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
    ),
    DocumentationParameter(
      name: 'borderRadius',
      type: 'BorderRadiusGeometry?',
      description:
          'Sobrescrita do raio de borda para overlay de hover/pressão e foco.',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'style.borderRadius',
    ),
  ];

  @override
  String get styleName => 'TrTappableStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'cursor',
      type: 'WidgetStateProperty<MouseCursor>',
      description: 'Cursor do mouse resolvido por WidgetState.',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'click / basic (disabled)',
    ),
    DocumentationParameter(
      name: 'overlayColor',
      type: 'WidgetStateProperty<Color>',
      description: 'Cor de destaque aplicada quando builder não é fornecido.',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'transparent / highlightColor / splashColor',
    ),
    DocumentationParameter(
      name: 'borderRadius',
      type: 'BorderRadiusGeometry',
      description: 'Raio de borda padrão para overlay e contorno de foco.',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'theme.borderRadius.sm',
    ),
    DocumentationParameter(
      name: 'focusedOutlineStyle',
      type: 'TrFocusedOutlineStyle',
      description: 'Estilo encaminhado ao TrFocusedOutline integrado.',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrFocusedOutlineStyle.inherit(theme)',
    ),
    DocumentationParameter(
      name: 'pressedScale',
      type: 'double',
      description: 'Fator de escala aplicado durante o estado pressed.',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '0.97',
    ),
    DocumentationParameter(
      name: 'pressedEnterDuration',
      type: 'Duration',
      description: 'Duração da transição ao entrar no estado pressed.',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'Duration(milliseconds: 100)',
    ),
    DocumentationParameter(
      name: 'pressedExitDuration',
      type: 'Duration',
      description: 'Duração da transição ao sair do estado pressed.',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'Duration(milliseconds: 150)',
    ),
  ];
}

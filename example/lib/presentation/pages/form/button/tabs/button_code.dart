import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrButton`.
final class ButtonCode extends ComponentCodeTab<TrButton> {
  /// Cria uma [ButtonCode].
  const ButtonCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrButton(
  label: 'Salvar alterações',
  variant: TrButtonVariant.primary,
  onPressed: () => debugPrint('Salvo!'),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Envio de formulário com estado de carregamento',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrButton(
  label: 'Confirmar pagamento',
  variant: TrButtonVariant.primary,
  prefix: const Icon(TrIcons.check),
  isLoading: _isSubmitting,
  enabled: _formIsValid,
  onPressed: _handleSubmit,
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Construtor nomeado — TrButton.icon',
      kind: DocumentationSnippetKind.namedConstructor,
      constructorName: 'icon',
      code: '''
TrButton.icon(
  semanticsLabel: 'Atualizar listagem',
  variant: TrButtonVariant.outline,
  onPressed: _reload,
  child: const Icon(TrIcons.refresh),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Customização de estilo via TrButtonStyle',
      kind: DocumentationSnippetKind.styling,
      code: '''
final ds = TrTheme.of(context);

TrButton(
  label: 'Ação customizada',
  style: TrButtonStyle.inherit(ds, variant: TrButtonVariant.primary).copyWith(
    minHeight: 48,
    borderRadius: ds.borderRadius.full,
  ),
  onPressed: () {},
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrButton({label, child, onPressed, variant, ...})',
      whenToUse:
          'Botões com texto, conteúdo customizado e prefixo/sufixo opcionais.',
      requiredParameters: ['label ou child'],
      differencesFromDefault:
          'Construtor padrão (exige label != null || child != null).',
    ),
    DocumentationConstructor(
      name: 'icon',
      signature: 'TrButton.icon({required child, onPressed, variant, ...})',
      whenToUse: 'Botões compactos apenas com ícone em toolbars e cabeçalhos.',
      requiredParameters: ['child'],
      differencesFromDefault: 'Usa variant padrão TrButtonVariant.outline, padding iconPadding e minWidth igual à altura.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'label',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo de texto do botão (obrigatório se child for null).',
    ),
    DocumentationParameter(
      name: 'child',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Conteúdo customizado (obrigatório em TrButton.icon ou quando label é null).',
    ),
    DocumentationParameter(
      name: 'onPressed',
      type: 'VoidCallback?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Callback ao tocar ou ativar por teclado; bloqueado se isLoading ou !enabled.',
    ),
    DocumentationParameter(
      name: 'onLongPress',
      type: 'VoidCallback?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Callback opcional ao pressionar e segurar.',
    ),
    DocumentationParameter(
      name: 'variant',
      type: 'TrButtonVariant',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'TrButtonVariant.primary (outline em .icon)',
      description: 'Variante visual semântica do botão.',
    ),
    DocumentationParameter(
      name: 'prefix',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Widget exibido antes do rótulo/conteúdo principal.',
    ),
    DocumentationParameter(
      name: 'suffix',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Widget exibido após o rótulo/conteúdo principal.',
    ),
    DocumentationParameter(
      name: 'icon',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Alias de conveniência para ícone inicial (usado quando prefix é null).',
    ),
    DocumentationParameter(
      name: 'isLoading',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description:
          'Exibe TrProgress.circular e bloqueia interações enquanto true.',
    ),
    DocumentationParameter(
      name: 'enabled',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Controla se o botão está habilitado para interação.',
    ),
    DocumentationParameter(
      name: 'height',
      type: 'double?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → style.minHeight (44.0)',
      description: 'Sobrescrita explícita da altura mínima do botão.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrButtonStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrButtonStyle.inherit(theme, variant: variant)',
      description: 'Sobrescrita de tokens visuais e espaçamentos.',
    ),
    DocumentationParameter(
      name: 'focusNode',
      type: 'FocusNode?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'FocusNode externo opcional.',
    ),
    DocumentationParameter(
      name: 'autofocus',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Solicita foco automaticamente ao montar.',
    ),
    DocumentationParameter(
      name: 'semanticsLabel',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → label',
      description: 'Rótulo acessível anunciado por leitores de tela.',
    ),
    DocumentationParameter(
      name: 'mainAxisSize',
      type: 'MainAxisSize',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'MainAxisSize.min',
      description: 'Dimensionamento horizontal da linha interna de conteúdo.',
    ),
  ];

  @override
  String get styleName => 'TrButtonStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'backgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'varia por TrButtonVariant',
      description: 'Cor de fundo em repouso.',
    ),
    DocumentationParameter(
      name: 'hoverBackgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'varia por TrButtonVariant',
      description: 'Cor de fundo sob hover.',
    ),
    DocumentationParameter(
      name: 'pressedBackgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'varia por TrButtonVariant',
      description: 'Cor de fundo quando pressionado.',
    ),
    DocumentationParameter(
      name: 'disabledBackgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surfaceContainerHighest',
      description: 'Cor de fundo no estado desabilitado.',
    ),
    DocumentationParameter(
      name: 'foregroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'varia por TrButtonVariant',
      description: 'Cor de texto e ícones em estado ativo.',
    ),
    DocumentationParameter(
      name: 'disabledForegroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.disabled',
      description: 'Cor de texto e ícones no estado desabilitado.',
    ),
    DocumentationParameter(
      name: 'borderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'varia por TrButtonVariant',
      description: 'Cor da borda em estado ativo.',
    ),
    DocumentationParameter(
      name: 'disabledBorderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.outlineVariant',
      description: 'Cor da borda no estado desabilitado.',
    ),
    DocumentationParameter(
      name: 'borderRadius',
      type: 'BorderRadiusGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'borderRadius.sm',
      description: 'Raio dos cantos do botão.',
    ),
    DocumentationParameter(
      name: 'padding',
      type: 'EdgeInsetsGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'symmetric(horizontal: lg, vertical: sm)',
      description: 'Espaçamento interno do construtor padrão.',
    ),
    DocumentationParameter(
      name: 'iconPadding',
      type: 'EdgeInsetsGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'all(sm + 2)',
      description: 'Espaçamento interno usado em TrButton.icon.',
    ),
    DocumentationParameter(
      name: 'textStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.labelLarge (w600)',
      description: 'Tipografia aplicada ao rótulo.',
    ),
    DocumentationParameter(
      name: 'tappableStyle',
      type: 'TrTappableStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrTappableStyle.inherit(theme)',
      description: 'Configuração de foco, cursor e interação de TrTappable.',
    ),
    DocumentationParameter(
      name: 'minHeight',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '44.0',
      description: 'Altura mínima acessível do botão (> 0.0).',
    ),
  ];

  @override
  List<DocumentationEnumReference> get enums => [
    DocumentationEnumReference(
      name: 'TrButtonVariant',
      values: const [
        DocumentationEnumValue(
          name: 'TrButtonVariant.primary',
          description: 'Ação principal com alta ênfase visual.',
        ),
        DocumentationEnumValue(
          name: 'TrButtonVariant.secondary',
          description: 'Ação complementar com ênfase média.',
        ),
        DocumentationEnumValue(
          name: 'TrButtonVariant.destructive',
          description: 'Ação crítica ou irreversível com cor de erro.',
        ),
        DocumentationEnumValue(
          name: 'TrButtonVariant.outline',
          description: 'Fundo transparente com borda visível.',
        ),
        DocumentationEnumValue(
          name: 'TrButtonVariant.ghost',
          description: 'Minimalista com destaque discreto ao passar o mouse.',
        ),
        DocumentationEnumValue(
          name: 'TrButtonVariant.text',
          description:
              'Apenas texto sem borda e com padding horizontal mínimo.',
        ),
      ],
    ),
  ];
}

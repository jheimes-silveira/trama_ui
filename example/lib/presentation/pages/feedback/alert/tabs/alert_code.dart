import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrAlert`.
final class AlertCode extends ComponentCodeTab<TrAlert> {
  /// Cria uma [AlertCode].
  const AlertCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

const TrAlert(
  title: Text('Sincronização em andamento'),
  subtitle: Text('Os dados serão atualizados automaticamente.'),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Erro no checkout',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
const TrAlert.destructive(
  title: Text('Pagamento recusado'),
  subtitle: Text('Revise os dados do cartão ou escolha outro meio de pagamento.'),
  semanticsLabel: 'Erro: pagamento recusado. Revise os dados do cartão.',
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Construtor nomeado — TrAlert.destructive',
      kind: DocumentationSnippetKind.namedConstructor,
      constructorName: 'destructive',
      code: '''
const TrAlert.destructive(
  title: Text('Erro de conexão'),
  subtitle: Text('Não foi possível conectar ao servidor.'),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Construtor nomeado — TrAlert.warning',
      kind: DocumentationSnippetKind.namedConstructor,
      constructorName: 'warning',
      code: '''
const TrAlert.warning(
  title: Text('Certificado expira em breve'),
  subtitle: Text('Renove o certificado A1 antes de 15/06.'),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Construtor nomeado — TrAlert.success',
      kind: DocumentationSnippetKind.namedConstructor,
      constructorName: 'success',
      code: '''
const TrAlert.success(
  title: Text('Alterações salvas'),
  subtitle: Text('As novas regras já estão em vigor.'),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrAlert({required title, subtitle, icon, variant, style, semanticsLabel})',
      whenToUse: 'Banner contextual genérico ou com variante dinâmica.',
      requiredParameters: ['title'],
      differencesFromDefault:
          'Construtor padrão; variant inicia em TrAlertVariant.default_.',
    ),
    DocumentationConstructor(
      name: 'destructive',
      signature: 'TrAlert.destructive({required title, subtitle, icon, style, semanticsLabel})',
      whenToUse: 'Erros críticos, falhas bloqueantes ou ações destrutivas.',
      requiredParameters: ['title'],
      differencesFromDefault: 'Fixa variant = TrAlertVariant.destructive.',
    ),
    DocumentationConstructor(
      name: 'warning',
      signature: 'TrAlert.warning({required title, subtitle, icon, style, semanticsLabel})',
      whenToUse: 'Avisos preventivos e estados que exigem cautela.',
      requiredParameters: ['title'],
      differencesFromDefault: 'Fixa variant = TrAlertVariant.warning.',
    ),
    DocumentationConstructor(
      name: 'success',
      signature: 'TrAlert.success({required title, subtitle, icon, style, semanticsLabel})',
      whenToUse: 'Confirmações positivas de operações concluídas.',
      requiredParameters: ['title'],
      differencesFromDefault: 'Fixa variant = TrAlertVariant.success.',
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
      description: 'Widget de título principal do alerta.',
    ),
    DocumentationParameter(
      name: 'subtitle',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Widget opcional de descrição complementar abaixo de title.',
    ),
    DocumentationParameter(
      name: 'icon',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (ícone semântico da variante)',
      description: 'Sobrescrita opcional do ícone inicial.',
    ),
    DocumentationParameter(
      name: 'variant',
      type: 'TrAlertVariant',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'TrAlertVariant.default_',
      description: 'Variante semântica que controla cores de superfície, borda, ícone e texto.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrAlertStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrAlertStyle.inherit(theme, variant: variant)',
      description: 'Sobrescrita opcional de estilo visual.',
    ),
    DocumentationParameter(
      name: 'semanticsLabel',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo explícito opcional para anúncio de acessibilidade.',
    ),
  ];

  @override
  String get styleName => 'TrAlertStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'backgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'Derivado de TrAlertStyle.inherit',
      description: 'Cor de preenchimento do contêiner.',
    ),
    DocumentationParameter(
      name: 'borderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'Derivado de TrAlertStyle.inherit',
      description: 'Cor do traço da borda.',
    ),
    DocumentationParameter(
      name: 'borderWidth',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '1.0',
      description: 'Espessura do traço da borda em pixels lógicos (>= 0.0).',
    ),
    DocumentationParameter(
      name: 'borderRadius',
      type: 'BorderRadiusGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'theme.borderRadius.md',
      description: 'Raio de borda externo do contêiner do alerta.',
    ),
    DocumentationParameter(
      name: 'padding',
      type: 'EdgeInsetsGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'EdgeInsets.all(theme.spacing.md)',
      description: 'Preenchimento interno ao redor do ícone e do texto.',
    ),
    DocumentationParameter(
      name: 'iconColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'Derivado de TrAlertStyle.inherit',
      description: 'Cor de primeiro plano aplicada ao ícone inicial.',
    ),
    DocumentationParameter(
      name: 'iconSize',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '20.0',
      description: 'Tamanho aplicado ao ícone inicial (>= 0.0).',
    ),
    DocumentationParameter(
      name: 'spacing',
      type: 'double',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'theme.spacing.sm',
      description: 'Espaçamento horizontal entre o ícone e a coluna de texto.',
    ),
    DocumentationParameter(
      name: 'titleSpacing',
      type: 'double',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'theme.spacing.xxs',
      description: 'Espaçamento vertical entre title e subtitle.',
    ),
    DocumentationParameter(
      name: 'titleTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'theme.typography.titleSmall',
      description: 'Estilo de texto aplicado a title.',
    ),
    DocumentationParameter(
      name: 'subtitleTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'theme.typography.bodyMedium',
      description: 'Estilo de texto aplicado a subtitle.',
    ),
  ];

  @override
  List<DocumentationEnumReference> get enums => [
    DocumentationEnumReference(
      name: 'TrAlertVariant',
      values: const [
        DocumentationEnumValue(
          name: 'TrAlertVariant.default_',
          description: 'Alerta informativo neutro (surface / outline).',
        ),
        DocumentationEnumValue(
          name: 'TrAlertVariant.destructive',
          description: 'Alerta crítico/de erro (errorContainer / error).',
        ),
        DocumentationEnumValue(
          name: 'TrAlertVariant.warning',
          description: 'Alerta de cautela/aviso (warningContainer / warning).',
        ),
        DocumentationEnumValue(
          name: 'TrAlertVariant.success',
          description:
              'Alerta positivo/de confirmação (successContainer / success).',
        ),
      ],
    ),
  ];
}

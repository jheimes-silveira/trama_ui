import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrStepIndicator`.
final class StepIndicatorCode extends ComponentCodeTab<TrStepIndicator> {
  /// Cria uma [StepIndicatorCode].
  const StepIndicatorCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

const TrStepIndicator(
  totalSteps: 3,
  currentStep: 1,
)''',
    ),
    DocumentationCodeSnippet(
      title:
          'Situação real — Wizard de cadastro com retorno a passos concluídos',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrStepIndicator(
  totalSteps: 4,
  currentStep: _currentStep,
  labels: const ['Identificação', 'Dados', 'Endereço', 'Confirmação'],
  onStepTapped: (index) {
    setState(() => _currentStep = index);
  },
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature:
          'TrStepIndicator({required totalSteps, required currentStep, ...})',
      whenToUse: 'Indicador horizontal de progresso em fluxos multi-etapa.',
      requiredParameters: ['totalSteps', 'currentStep'],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'totalSteps',
      type: 'int',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Número total de passos exibidos no indicador.',
    ),
    DocumentationParameter(
      name: 'currentStep',
      type: 'int',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Índice baseado em zero (0-based) do passo atual.',
    ),
    DocumentationParameter(
      name: 'labels',
      type: 'List<String>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulos opcionais exibidos abaixo de cada círculo.',
    ),
    DocumentationParameter(
      name: 'onStepTapped',
      type: 'void Function(int index)?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description:
          'Callback invocado quando o usuário toca em um passo já concluído.',
    ),
  ];

  @override
  List<DocumentationEnumReference> get enums => [
    DocumentationEnumReference(
      name: 'TrStepState',
      values: const [
        DocumentationEnumValue(
          name: 'TrStepState.completed',
          description: 'Etapa já concluída (ícone de check).',
        ),
        DocumentationEnumValue(
          name: 'TrStepState.active',
          description: 'Etapa atualmente em foco.',
        ),
        DocumentationEnumValue(
          name: 'TrStepState.pending',
          description: 'Etapa ainda não alcançada.',
        ),
      ],
    ),
  ];
}

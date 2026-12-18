import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _stepBox(BuildContext context, TrStepIndicator indicator) {
  final ds = TrTheme.of(context);
  return Container(
    padding: EdgeInsets.all(ds.spacing.md),
    decoration: BoxDecoration(
      color: ds.colors.surface,
      borderRadius: ds.borderRadius.md,
      border: Border.all(color: ds.colors.outlineVariant),
    ),
    child: indicator,
  );
}

/// Aba Visão Geral da documentação de `TrStepIndicator`.
final class StepIndicatorOverview
    extends ComponentOverviewTab<TrStepIndicator> {
  /// Cria uma [StepIndicatorOverview].
  const StepIndicatorOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) =>
      const _StepIndicatorPlayground();

  @override
  List<DocumentationDoAndDont<TrStepIndicator>> get usageDoAndDont => [
    DocumentationDoAndDont<TrStepIndicator>(
      type: DoAndDontType.do_,
      title: 'Use rótulos curtos (1 a 2 palavras) em labels',
      description:
          'Rótulos concisos evitam truncamento horizontal abaixo de cada '
          'círculo em telas estreitas.',
      example: DocumentationExample<TrStepIndicator>(
        title: 'Labels objetivos',
        description: 'Quatro etapas claras para cadastro.',
        componentBuilder: (_) => const TrStepIndicator(
          totalSteps: 4,
          currentStep: 1,
          labels: ['Dados', 'Endereço', 'Pagamento', 'Revisão'],
        ),
        contextBuilder: _stepBox,
      ),
    ),
    DocumentationDoAndDont<TrStepIndicator>(
      type: DoAndDontType.do_,
      title: 'Forneça onStepTapped para permitir retorno a passos concluídos',
      description:
          'O componente habilita o toque apenas em passos já completados, '
          'evitando que o usuário pule validações futuras.',
      code: '''
TrStepIndicator(
  totalSteps: 4,
  currentStep: _currentStep,
  labels: const ['Identificação', 'Dados', 'Endereço', 'Confirmação'],
  onStepTapped: (index) => setState(() => _currentStep = index),
)''',
    ),
    DocumentationDoAndDont<TrStepIndicator>(
      type: DoAndDontType.do_,
      title: 'Mantenha entre 3 e 5 etapas por fluxo horizontal',
      description:
          'Mais de 5 passos comprimem os conectores e dificultam a leitura '
          'em dispositivos móveis.',
      example: DocumentationExample<TrStepIndicator>(
        title: 'Fluxo de 3 etapas',
        description: 'Progresso limpo e legível.',
        componentBuilder: (_) =>
            const TrStepIndicator(totalSteps: 3, currentStep: 1),
        contextBuilder: _stepBox,
      ),
    ),
    DocumentationDoAndDont<TrStepIndicator>(
      type: DoAndDontType.dont_,
      title: 'Não passe currentStep fora do intervalo 0..totalSteps - 1',
      description:
          'O índice currentStep é baseado em zero (0 é o primeiro passo).',
      code: '''
// Correto para 3 passos: currentStep entre 0 e 2
TrStepIndicator(totalSteps: 3, currentStep: 0)''',
    ),
    DocumentationDoAndDont<TrStepIndicator>(
      type: DoAndDontType.dont_,
      title: 'Não use frases longas nos labels dos passos',
      description:
          'Textos extensos são truncados com reticências e comprometem o '
          'alinhamento visual.',
      code: '''
// Evite:
labels: const ['Preencha seus dados pessoais completos', 'Confirme o endereço']''',
    ),
    DocumentationDoAndDont<TrStepIndicator>(
      type: DoAndDontType.dont_,
      title: 'Não utilize TrStepIndicator para navegação livre entre abas',
      description: 'Para alternar livremente entre seções independentes, utilize TrTabs.',
      code: '''
// Para seções não sequenciais, prefira TrTabs.''',
    ),
  ];

  @override
  List<DocumentationExample<TrStepIndicator>> get realExamples => [
    DocumentationExample<TrStepIndicator>(
      title: 'Cadastro Empresarial — 4 Etapas com Rótulos',
      description: 'Segunda etapa ativa após conclusão da identificação.',
      componentBuilder: (_) => const TrStepIndicator(
        totalSteps: 4,
        currentStep: 1,
        labels: ['Identificação', 'Empresa', 'Endereço', 'Confirmação'],
      ),
      contextBuilder: _stepBox,
    ),
    DocumentationExample<TrStepIndicator>(
      title: 'Onboarding — 5 Etapas',
      description: 'Fluxo completo de ativação de conta.',
      componentBuilder: (_) => const TrStepIndicator(
        totalSteps: 5,
        currentStep: 2,
        labels: ['Conta', 'Perfil', 'Docs', 'Revisão', 'Pronto'],
      ),
      contextBuilder: _stepBox,
    ),
    DocumentationExample<TrStepIndicator>(
      title: 'Checkout Compacto — Sem Rótulos',
      description: 'Apenas indicadores numéricos e check de conclusão.',
      componentBuilder: (_) =>
          const TrStepIndicator(totalSteps: 3, currentStep: 2),
      contextBuilder: _stepBox,
    ),
  ];
}

class _StepIndicatorPlayground extends StatefulWidget {
  const _StepIndicatorPlayground();

  @override
  State<_StepIndicatorPlayground> createState() =>
      _StepIndicatorPlaygroundState();
}

class _StepIndicatorPlaygroundState extends State<_StepIndicatorPlayground> {
  int _currentStep = 1;
  bool _showLabels = true;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: ds.spacing.xs,
          runSpacing: ds.spacing.xs,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            TrButton(
              label: 'Anterior',
              variant: TrButtonVariant.secondary,
              onPressed: _currentStep > 0
                  ? () => setState(() => _currentStep--)
                  : null,
            ),
            TrButton(
              label: 'Próximo',
              variant: TrButtonVariant.primary,
              onPressed: _currentStep < 3
                  ? () => setState(() => _currentStep++)
                  : null,
            ),
            FilterChip(
              label: const Text('Exibir labels'),
              selected: _showLabels,
              onSelected: (v) => setState(() => _showLabels = v),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        _stepBox(
          context,
          TrStepIndicator(
            totalSteps: 4,
            currentStep: _currentStep,
            labels: _showLabels
                ? const ['Identificação', 'Dados', 'Endereço', 'Confirmação']
                : null,
            onStepTapped: (index) => setState(() => _currentStep = index),
          ),
        ),
      ],
    );
  }
}

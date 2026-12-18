import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _stepFrame(BuildContext context, TrStepIndicator indicator) {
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

/// Aba Variantes da documentação de `TrStepIndicator`.
final class StepIndicatorVariants
    extends ComponentVariantsTab<TrStepIndicator> {
  /// Cria uma [StepIndicatorVariants].
  const StepIndicatorVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrStepIndicator>> get variants => [
    DocumentationVariant<TrStepIndicator>(
      name: 'Numérico Simples (sem labels)',
      description:
          'Exibe apenas os círculos numerados, ícone de check nos concluídos '
          'e linhas conectoras.',
      example: DocumentationExample<TrStepIndicator>(
        title: '3 passos numéricos',
        description: 'Passo 2 ativo, passo 1 concluído.',
        componentBuilder: (_) =>
            const TrStepIndicator(totalSteps: 3, currentStep: 1),
        contextBuilder: _stepFrame,
      ),
    ),
    DocumentationVariant<TrStepIndicator>(
      name: 'Com Rótulos (labels)',
      description:
          'Adiciona legenda abaixo de cada passo para nomear as etapas do '
          'fluxo.',
      example: DocumentationExample<TrStepIndicator>(
        title: '4 passos com rótulos',
        description: 'Identifica visualmente cada etapa.',
        componentBuilder: (_) => const TrStepIndicator(
          totalSteps: 4,
          currentStep: 1,
          labels: ['Identificação', 'Dados', 'Endereço', 'Confirmação'],
        ),
        contextBuilder: _stepFrame,
      ),
    ),
    DocumentationVariant<TrStepIndicator>(
      name: 'Fluxo Avançado (5 passos)',
      description:
          'Demonstra múltiplos passos concluídos, passo atual destacado e '
          'etapas futuras pendentes.',
      example: DocumentationExample<TrStepIndicator>(
        title: '5 passos em progresso',
        description: 'Etapas 1 e 2 concluídas, etapa 3 ativa.',
        componentBuilder: (_) => const TrStepIndicator(
          totalSteps: 5,
          currentStep: 2,
          labels: ['Conta', 'Perfil', 'Docs', 'Revisão', 'Sucesso'],
        ),
        contextBuilder: _stepFrame,
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'TrStepState.completed',
      description:
          'Passo anterior ao currentStep: fundo primary, ícone check e '
          'clicável quando onStepTapped é fornecido.',
    ),
    StateItem(
      name: 'TrStepState.active',
      description:
          'Passo atual: fundo primary com destaque de sombra, animação de '
          'escala na transição e rótulo em negrito.',
    ),
    StateItem(
      name: 'TrStepState.pending',
      description:
          'Passo futuro: fundo surfaceVariant com número em onSurfaceVariant.',
    ),
  ];
}

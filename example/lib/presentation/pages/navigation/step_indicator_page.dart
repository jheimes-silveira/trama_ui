import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/documentation_widgets.dart';

class StepIndicatorPage extends StatefulWidget {
  const StepIndicatorPage({super.key});

  @override
  State<StepIndicatorPage> createState() => _StepIndicatorPageState();
}

class _StepIndicatorPageState extends State<StepIndicatorPage> {
  int _currentStep = 0;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrStepIndicator',
      description:
          'Indicador de passos horizontal para fluxos de múltiplas etapas.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Uso Básico',
            description: 'Step indicator com 3 passos.',
            child: TrStepIndicator(totalSteps: 3, currentStep: 0),
          ),
          ComponentSection(
            title: 'Passo Ativo',
            description: 'Segundo passo ativo.',
            child: TrStepIndicator(totalSteps: 3, currentStep: 1),
          ),
          ComponentSection(
            title: 'Último Passo',
            description: 'Todos os passos completados.',
            child: TrStepIndicator(totalSteps: 3, currentStep: 2),
          ),
          ComponentSection(
            title: 'Com Labels',
            description: 'Indicador com labels descritivos.',
            child: TrStepIndicator(
              totalSteps: 4,
              currentStep: 1,
              labels: const [
                'Identificação',
                'Dados',
                'Endereço',
                'Confirmação',
              ],
            ),
          ),
          ComponentSection(
            title: 'Mais Passos',
            description: 'Indicador com 5 passos.',
            child: TrStepIndicator(
              totalSteps: 5,
              currentStep: 2,
              labels: const [
                'Conta',
                'Perfil',
                'Documentos',
                'Confirmação',
                'Sucesso',
              ],
            ),
          ),
          ComponentSection(
            title: 'Interativo',
            description:
                'Indicador com callback ao tocar em passos completados.',
            child: Column(
              children: [
                TrStepIndicator(
                  totalSteps: 4,
                  currentStep: _currentStep,
                  labels: const ['Passo 1', 'Passo 2', 'Passo 3', 'Passo 4'],
                  onStepTapped: (index) {
                    setState(() => _currentStep = index);
                  },
                ),
                SizedBox(height: ds.spacing.md),
                Text(
                  'Toque em um passo completado para navegar',
                  style: ds.typography.bodySmall.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TrButton(
                      label: 'Anterior',
                      variant: TrButtonVariant.secondary,
                      onPressed: _currentStep > 0
                          ? () => setState(() => _currentStep--)
                          : null,
                    ),
                    SizedBox(width: ds.spacing.md),
                    TrButton(
                      label: 'Próximo',
                      variant: TrButtonVariant.primary,
                      onPressed: _currentStep < 3
                          ? () => setState(() => _currentStep++)
                          : null,
                    ),
                  ],
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Uso em Formulário Multi-step',
            description: 'Exemplo de uso em wizard/formulário.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: Column(
                children: [
                  TrStepIndicator(
                    totalSteps: 4,
                    currentStep: _currentStep,
                    labels: const [
                      'Identificação',
                      'Dados',
                      'Endereço',
                      'Confirmação',
                    ],
                    onStepTapped: (index) {
                      if (index < _currentStep) {
                        setState(() => _currentStep = index);
                      }
                    },
                  ),
                  SizedBox(height: ds.spacing.xl),
                  Container(
                    padding: EdgeInsets.all(ds.spacing.lg),
                    decoration: BoxDecoration(
                      color: ds.colors.surface,
                      borderRadius: ds.borderRadius.md,
                      border: Border.all(color: ds.colors.outlineVariant),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Dados da Empresa',
                          style: ds.typography.titleMedium.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: ds.spacing.md),
                        TextField(
                          decoration: const InputDecoration(
                            labelText: 'Razão Social *',
                          ),
                        ),
                        SizedBox(height: ds.spacing.md),
                        TextField(
                          decoration: const InputDecoration(
                            labelText: 'Nome Fantasia',
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Parâmetros',
            description: 'Propriedades configuráveis do TrStepIndicator.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ParamRow(
                  param: 'totalSteps',
                  type: 'int',
                  description: 'Número total de passos.',
                ),
                ParamRow(
                  param: 'currentStep',
                  type: 'int',
                  description: 'Índice do passo atual (0-based).',
                ),
                ParamRow(
                  param: 'labels',
                  type: 'List<String>?',
                  description: 'Labels opcionais para cada passo.',
                ),
                ParamRow(
                  param: 'onStepTapped',
                  type: 'void Function(int)?',
                  description:
                      'Callback chamado quando um passo completado é tocado.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Estados dos Passos',
            description: 'Cada passo pode estar em um dos três estados.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: ds.colors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.check,
                          size: 14,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(width: ds.spacing.sm),
                      Text(
                        'Completed: Passo já realizado (check icon)',
                        style: ds.typography.bodyMedium,
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  Row(
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: ds.colors.primary,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: ds.colors.primary,
                            width: 2,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            '2',
                            style: ds.typography.labelSmall.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: ds.spacing.sm),
                      Text(
                        'Active: Passo atual (número em destaque)',
                        style: ds.typography.bodyMedium,
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  Row(
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: ds.colors.surfaceVariant,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            '3',
                            style: ds.typography.labelSmall.copyWith(
                              color: ds.colors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: ds.spacing.sm),
                      Text(
                        'Pending: Passo ainda não alcançado',
                        style: ds.typography.bodyMedium,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Uso em Código',
            description: 'Exemplos de uso do TrStepIndicator.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: const SelectableText(
                '// Básico\n'
                'TrStepIndicator(\n'
                '  totalSteps: 3,\n'
                '  currentStep: 1,\n'
                ')\n\n'
                '// Com labels\n'
                'TrStepIndicator(\n'
                '  totalSteps: 4,\n'
                '  currentStep: 2,\n'
                '  labels: const ["A", "B", "C", "D"],\n'
                ')\n\n'
                '// Interativo\n'
                'TrStepIndicator(\n'
                '  totalSteps: 3,\n'
                '  currentStep: _currentStep,\n'
                '  onStepTapped: (index) {\n'
                '    if (index < _currentStep) {\n'
                '      setState(() => _currentStep = index);\n'
                '    }\n'
                '  },\n'
                ')',
                style: TextStyle(fontFamily: 'monospace'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

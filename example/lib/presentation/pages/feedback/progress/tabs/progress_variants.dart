import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrProgress`.
final class ProgressVariants extends ComponentVariantsTab<TrProgress> {
  /// Cria uma [ProgressVariants].
  const ProgressVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrProgress>> get variants => [
    DocumentationVariant<TrProgress>(
      name: 'Linear Determinado (TrProgress.linear)',
      description:
          'Barra horizontal com preenchimento proporcional a value (0.0..1.0).',
      example: DocumentationExample<TrProgress>(
        title: 'Barra linear 60%',
        description: 'Ideal para uploads, etapas e consumo de cota.',
        componentBuilder: (_) => const TrProgress.linear(
          value: 0.6,
          semanticsLabel: 'Progresso linear 60%',
        ),
      ),
    ),
    DocumentationVariant<TrProgress>(
      name: 'Linear Indeterminado',
      description:
          'Barra horizontal com segmento animado contínuo quando value é null.',
      example: DocumentationExample<TrProgress>(
        title: 'Barra linear indeterminada',
        description: 'Indica atividade em andamento sem percentual conhecido.',
        componentBuilder: (_) =>
            const TrProgress.linear(semanticsLabel: 'Carregando dados'),
      ),
    ),
    DocumentationVariant<TrProgress>(
      name: 'Circular Determinado (TrProgress.circular)',
      description: 'Anel circular com arco proporcional a value, personalizável via size e strokeWidth.',
      example: DocumentationExample<TrProgress>(
        title: 'Anel circular 75%',
        description: 'Ideal para métricas compactas e cartões de resumo.',
        componentBuilder: (_) => const TrProgress.circular(
          value: 0.75,
          size: 40,
          strokeWidth: 4,
          semanticsLabel: 'Progresso circular 75%',
        ),
      ),
    ),
    DocumentationVariant<TrProgress>(
      name: 'Circular Indeterminado',
      description: 'Spinner circular contínuo quando value é null, respeitando MediaQuery.disableAnimations.',
      example: DocumentationExample<TrProgress>(
        title: 'Spinner circular',
        description: 'Usado em ações assíncronas curtas.',
        componentBuilder: (_) => const TrProgress.circular(
          size: 32,
          semanticsLabel: 'Processando solicitação',
        ),
      ),
    ),
    DocumentationVariant<TrProgress>(
      name: 'Estilo Customizado (TrProgressStyle)',
      description: 'Permite ajustar trackColor, fillColor, height e borderRadius via TrProgressStyle.inherit.',
      example: DocumentationExample<TrProgress>(
        title: 'Barra espessa com cor de sucesso',
        description: 'Altura de 12px usando colors.success.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrProgress.linear(
            value: 0.9,
            style: TrProgressStyle.inherit(ds)
                .copyWith(height: 12, fillColor: ds.colors.success),
            semanticsLabel: 'Importação 90% concluída',
          );
        },
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Determinado (value != null)',
      description:
          'Limita o valor em [0.0, 1.0] via TrProgress.clampValue e anuncia '
          'o percentual arredondado na árvore semântica.',
    ),
    StateItem(
      name: 'Indeterminado (value == null)',
      description:
          'Executa animação contínua com duração indeterminateDuration '
          '(padrão 1400ms).',
    ),
    StateItem(
      name: 'Animações reduzidas',
      description:
          'Quando MediaQuery.disableAnimations é true, pausa a animação e '
          'exibe uma posição estática previsível.',
    ),
  ];
}

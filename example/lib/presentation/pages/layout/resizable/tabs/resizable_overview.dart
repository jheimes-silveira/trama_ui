import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _panelBox(
  BuildContext context, {
  required String title,
  required String subtitle,
}) {
  final ds = TrTheme.of(context);
  return Container(
    color: ds.colors.surface,
    padding: EdgeInsets.all(ds.spacing.sm),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          title,
          style: ds.typography.labelLarge.copyWith(color: ds.colors.onSurface),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: ds.spacing.xxs),
        Text(
          subtitle,
          style: ds.typography.bodySmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    ),
  );
}

/// Aba Visão Geral da documentação de `TrResizable`.
final class ResizableOverview extends ComponentOverviewTab<TrResizable> {
  /// Cria uma [ResizableOverview].
  const ResizableOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _ResizablePlayground();

  @override
  List<DocumentationDoAndDont<TrResizable>> get usageDoAndDont => [
    DocumentationDoAndDont<TrResizable>(
      type: DoAndDontType.do_,
      title: 'Defina minExtent ou minExtents para evitar painéis colapsados',
      description:
          'Garante que menus laterais, listas ou visualizadores nunca fiquem '
          'ilegíveis quando o usuário arrasta a alça até a borda.',
      example: DocumentationExample<TrResizable>(
        title: 'Painéis com largura mínima',
        description: 'Cada painel preserva ao menos 80px de largura.',
        componentBuilder: (context) => TrResizable(
          minExtent: 80,
          initialRatios: const [0.35, 0.65],
          children: [
            _panelBox(context, title: 'Pastas', subtitle: 'Mín. 80px'),
            _panelBox(context, title: 'Conteúdo', subtitle: 'Área principal'),
          ],
        ),
        contextBuilder: (context, component) =>
            SizedBox(height: 120, child: component),
      ),
    ),
    DocumentationDoAndDont<TrResizable>(
      type: DoAndDontType.do_,
      title: 'Use initialRatios para refletir a hierarquia natural da tela',
      description:
          'Comece com proporções coerentes (ex.: 30/70 em lista-detalhe) '
          'em vez de dividir sempre 50/50.',
      example: DocumentationExample<TrResizable>(
        title: 'Proporção 30/70',
        description: 'Prioriza o painel de leitura mantendo o índice visível.',
        componentBuilder: (context) => TrResizable(
          initialRatios: const [0.3, 0.7],
          children: [
            _panelBox(context, title: 'Índice', subtitle: '30%'),
            _panelBox(context, title: 'Documento', subtitle: '70%'),
          ],
        ),
        contextBuilder: (context, component) =>
            SizedBox(height: 120, child: component),
      ),
    ),
    DocumentationDoAndDont<TrResizable>(
      type: DoAndDontType.do_,
      title: 'Use TrResizableController quando precisar persistir ou resetar',
      description:
          'Com um controller externo é possível salvar as proporções do '
          'usuário ou oferecer um botão de restaurar layout padrão.',
      code: '''
final controller = TrResizableController(
  initialRatios: const [0.3, 0.7],
  minExtent: 120,
);
// Lembre-se de chamar controller.dispose() no State.dispose().''',
    ),
    DocumentationDoAndDont<TrResizable>(
      type: DoAndDontType.dont_,
      title: 'Não passe menos de 2 filhos em children',
      description:
          'TrResizable exige ao menos 2 painéis (assert children.length >= 2). '
          'Para um único bloco de conteúdo, use Container ou TrCard.',
      code: '''
// Incorreto: dispara assert
TrResizable(
  children: [SinglePanel()],
)''',
    ),
    DocumentationDoAndDont<TrResizable>(
      type: DoAndDontType.dont_,
      title: 'Não use TrResizable sem restrição de altura no eixo vertical',
      description:
          'Dentro de SingleChildScrollView ou Column sem altura definida, '
          'forneça um SizedBox/Expanded para evitar layout imprevisível.',
      code: '''
// Envolva com altura definida quando dentro de listas roláveis:
SizedBox(
  height: 260,
  child: TrResizable(
    axis: Axis.vertical,
    children: [EditorPanel(), ConsolePanel()],
  ),
)''',
    ),
    DocumentationDoAndDont<TrResizable>(
      type: DoAndDontType.dont_,
      title: 'Não esqueça de chamar dispose em TrResizableController externo',
      description:
          'Quando você cria e passa controller manualmente, o ciclo de vida '
          'e o dispose são de responsabilidade do chamador.',
      code: '''
@override
void dispose() {
  _resizableController.dispose();
  super.dispose();
}''',
    ),
  ];

  @override
  List<DocumentationExample<TrResizable>> get realExamples => [
    DocumentationExample<TrResizable>(
      title: 'Caixa de Entrada — Lista e Leitura de E-mail',
      description:
          'Layout mestre-detalhe horizontal com proporção inicial 38/62 e '
          'largura mínima de 90px.',
      componentBuilder: (context) => TrResizable(
        axis: Axis.horizontal,
        initialRatios: const [0.38, 0.62],
        minExtent: 90,
        children: [
          _panelBox(
            context,
            title: 'Mensagens (12)',
            subtitle: 'Fatura #4821 • Aprovação',
          ),
          _panelBox(
            context,
            title: 'Leitura do E-mail',
            subtitle: 'Arraste a alça central para ajustar a área de leitura.',
          ),
        ],
      ),
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return Container(
          height: 150,
          decoration: BoxDecoration(
            border: Border.all(color: ds.colors.outlineVariant),
            borderRadius: ds.borderRadius.md,
          ),
          clipBehavior: Clip.antiAlias,
          child: component,
        );
      },
    ),
    DocumentationExample<TrResizable>(
      title: 'IDE / Editor — Código e Console de Saída',
      description:
          'Divisão vertical empilhando o editor acima do terminal de logs.',
      componentBuilder: (context) => TrResizable(
        axis: Axis.vertical,
        initialRatios: const [0.62, 0.38],
        minExtent: 64,
        children: [
          _panelBox(
            context,
            title: 'main.dart',
            subtitle: 'void main() => runApp(const TramaApp());',
          ),
          _panelBox(
            context,
            title: 'Console',
            subtitle: 'flutter test: All tests passed!',
          ),
        ],
      ),
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return Container(
          height: 190,
          decoration: BoxDecoration(
            border: Border.all(color: ds.colors.outlineVariant),
            borderRadius: ds.borderRadius.md,
          ),
          clipBehavior: Clip.antiAlias,
          child: component,
        );
      },
    ),
    DocumentationExample<TrResizable>(
      title: 'Workspace de Design — Camadas, Canvas e Inspetor',
      description:
          'Três painéis horizontais simultâneos com duas alças independentes.',
      componentBuilder: (context) => TrResizable(
        axis: Axis.horizontal,
        initialRatios: const [0.25, 0.5, 0.25],
        minExtent: 70,
        children: [
          _panelBox(context, title: 'Camadas', subtitle: 'Header, Body'),
          _panelBox(context, title: 'Canvas', subtitle: 'Frame 1440x900'),
          _panelBox(context, title: 'Inspetor', subtitle: 'Tokens TrTheme'),
        ],
      ),
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return Container(
          height: 150,
          decoration: BoxDecoration(
            border: Border.all(color: ds.colors.outlineVariant),
            borderRadius: ds.borderRadius.md,
          ),
          clipBehavior: Clip.antiAlias,
          child: component,
        );
      },
    ),
  ];
}

class _ResizablePlayground extends StatefulWidget {
  const _ResizablePlayground();

  @override
  State<_ResizablePlayground> createState() => _ResizablePlaygroundState();
}

class _ResizablePlaygroundState extends State<_ResizablePlayground> {
  Axis _axis = Axis.horizontal;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: ds.spacing.xs,
          runSpacing: ds.spacing.xs,
          children: [
            ChoiceChip(
              label: const Text('Horizontal'),
              selected: _axis == Axis.horizontal,
              onSelected: (_) => setState(() => _axis = Axis.horizontal),
            ),
            ChoiceChip(
              label: const Text('Vertical'),
              selected: _axis == Axis.vertical,
              onSelected: (_) => setState(() => _axis = Axis.vertical),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        Container(
          height: 180,
          decoration: BoxDecoration(
            border: Border.all(color: ds.colors.outlineVariant),
            borderRadius: ds.borderRadius.md,
          ),
          clipBehavior: Clip.antiAlias,
          child: TrResizable(
            key: ValueKey<Axis>(_axis),
            axis: _axis,
            initialRatios: const [0.4, 0.6],
            minExtent: 64,
            children: [
              _panelBox(
                context,
                title: 'Painel A',
                subtitle: 'Arraste a alça para redimensionar.',
              ),
              _panelBox(
                context,
                title: 'Painel B',
                subtitle: 'Proporções normalizadas (soma = 1.0).',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Visão Geral da documentação de `TrTooltip`.
final class TooltipOverview extends ComponentOverviewTab<TrTooltip> {
  /// Cria uma [TooltipOverview].
  const TooltipOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _TooltipPlayground();

  @override
  List<DocumentationDoAndDont<TrTooltip>> get usageDoAndDont => [
    DocumentationDoAndDont<TrTooltip>(
      type: DoAndDontType.do_,
      title: 'Use textos breves para explicar ícones ou atalhos de teclado',
      description:
          'Tooltips devem complementar botões de ícone e controles compactos '
          'com 2 a 6 palavras objetivas.',
      example: DocumentationExample<TrTooltip>(
        title: 'Dica em botão de ícone',
        description: 'Passe o mouse ou pressione e segure o botão.',
        componentBuilder: (context) => TrTooltip(
          tip: const Text('Copiar link (Ctrl+C)'),
          semanticsTooltip: 'Copiar link',
          child: TrButton(
            variant: TrButtonVariant.outline,
            onPressed: () {},
            child: const TrIcon(TrIcons.copy, size: 16),
          ),
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
    DocumentationDoAndDont<TrTooltip>(
      type: DoAndDontType.do_,
      title: 'Informe semanticsTooltip quando tip for um widget composto',
      description:
          'Garante que leitores de tela recebam uma descrição textual clara '
          'via Semantics(tooltip: ...).',
      code: '''
TrTooltip(
  semanticsTooltip: 'Exportar relatório em PDF',
  tip: const Text('Exportar PDF'),
  child: exportIconButton,
)''',
    ),
    DocumentationDoAndDont<TrTooltip>(
      type: DoAndDontType.do_,
      title:
          'Use TrTooltipController quando precisar abrir ou fechar via código',
      description: 'Útil em tours guiados ou validações pontuais sem depender apenas de hover.',
      code: '''
final controller = TrTooltipController();
// controller.show(), controller.hide(), controller.toggle()''',
    ),
    DocumentationDoAndDont<TrTooltip>(
      type: DoAndDontType.dont_,
      title: 'Não omita tanto tip quanto tipBuilder',
      description: 'TrTooltip exige ao menos tip ou tipBuilder para renderizar o balão (assert).',
      code: '''
// Incorreto: dispara assert
TrTooltip(child: TrIcon(TrIcons.info))''',
    ),
    DocumentationDoAndDont<TrTooltip>(
      type: DoAndDontType.dont_,
      title: 'Não coloque botões ou links interativos dentro de um TrTooltip',
      description:
          'Tooltips desaparecem ao mover o ponteiro; para conteúdo interativo '
          'ancorado, use TrPopover.',
      code: '''
// Para conteúdo interativo ancorado, prefira TrPopover.''',
    ),
    DocumentationDoAndDont<TrTooltip>(
      type: DoAndDontType.dont_,
      title:
          'Não esconda informações essenciais de formulário apenas no tooltip',
      description:
          'Regras obrigatórias de preenchimento devem ficar visíveis como texto '
          'de ajuda abaixo do campo.',
      code: '''
// Coloque instruções obrigatórias visíveis na tela, não só no hover.''',
    ),
  ];

  @override
  List<DocumentationExample<TrTooltip>> get realExamples => [
    DocumentationExample<TrTooltip>(
      title: 'Barra de ferramentas — Botão de edição',
      description: 'Identifica ação de ícone com atalho de teclado.',
      componentBuilder: (context) => TrTooltip(
        tip: const Text('Editar documento (E)'),
        semanticsTooltip: 'Editar documento',
        child: TrButton(
          variant: TrButtonVariant.outline,
          onPressed: () {},
          child: const TrIcon(TrIcons.fileText, size: 16),
        ),
      ),
      contextBuilder: (context, component) => component,
    ),
    DocumentationExample<TrTooltip>(
      title: 'Cabeçalho de coluna — Explicação de métrica',
      description: 'Esclarece o cálculo de um indicador sem poluir a tabela.',
      componentBuilder: (context) => TrTooltip(
        tip: const Text('Receita recorrente mensal ativa nos últimos 30 dias.'),
        semanticsTooltip: 'Receita recorrente mensal ativa nos últimos 30 dias',
        child: TrButton(
          variant: TrButtonVariant.ghost,
          onPressed: () {},
          child: const Text('MRR ⓘ'),
        ),
      ),
      contextBuilder: (context, component) => component,
    ),
    DocumentationExample<TrTooltip>(
      title: 'Ação desabilitada — Motivo do bloqueio',
      description: 'Informa rapidamente por que a ação requer permissão.',
      componentBuilder: (context) => TrTooltip(
        targetAnchor: AlignmentDirectional.bottomCenter,
        followerAnchor: AlignmentDirectional.topCenter,
        offset: const Offset(0, 6),
        tip: const Text('Disponível apenas para administradores.'),
        semanticsTooltip: 'Disponível apenas para administradores',
        child: TrButton(
          variant: TrButtonVariant.outline,
          onPressed: () {},
          child: const Text('Excluir workspace'),
        ),
      ),
      contextBuilder: (context, component) => component,
    ),
  ];
}

class _TooltipPlayground extends StatefulWidget {
  const _TooltipPlayground();

  @override
  State<_TooltipPlayground> createState() => _TooltipPlaygroundState();
}

class _TooltipPlaygroundState extends State<_TooltipPlayground> {
  bool _instantHover = false;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Wrap(
      spacing: ds.spacing.sm,
      runSpacing: ds.spacing.xs,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        TrTooltip(
          hoverEnterDuration: _instantHover
              ? Duration.zero
              : const Duration(milliseconds: 500),
          tip: const Text('Passe o mouse ou segure para ver a dica'),
          semanticsTooltip: 'Passe o mouse ou segure para ver a dica',
          child: TrButton(
            variant: TrButtonVariant.primary,
            onPressed: () {},
            child: const Text('Passe o mouse aqui'),
          ),
        ),
        ChoiceChip(
          label: const Text('hoverEnterDuration: 0ms'),
          selected: _instantHover,
          onSelected: (v) => setState(() => _instantHover = v),
        ),
      ],
    );
  }
}

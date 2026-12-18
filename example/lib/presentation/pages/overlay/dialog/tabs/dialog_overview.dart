import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Visão Geral da documentação de `TrDialog`.
final class DialogOverview extends ComponentOverviewTab<TrDialog> {
  /// Cria uma [DialogOverview].
  const DialogOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _DialogPlayground();

  @override
  List<DocumentationDoAndDont<TrDialog>> get usageDoAndDont => [
    DocumentationDoAndDont<TrDialog>(
      type: DoAndDontType.do_,
      title: 'Use títulos objetivos e ações com verbos claros',
      description:
          'Prefira rótulos como "Excluir projeto" e "Cancelar" em vez de '
          '"Sim" e "Não" para evitar confirmações ambíguas.',
      example: DocumentationExample<TrDialog>(
        title: 'Confirmação inequívoca',
        description: 'Título direto e botões com ação explícita.',
        componentBuilder: (context) => TrDialog(
          title: const Text('Arquivar fatura #4821?'),
          body: const Text(
            'A fatura sairá da fila ativa, mas continuará disponível no histórico.',
          ),
          actions: [
            TrButton(
              variant: TrButtonVariant.outline,
              onPressed: () {},
              child: const Text('Cancelar'),
            ),
            TrButton(
              variant: TrButtonVariant.primary,
              onPressed: () {},
              child: const Text('Arquivar'),
            ),
          ],
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
    DocumentationDoAndDont<TrDialog>(
      type: DoAndDontType.do_,
      title: 'Use TrDialog.adaptive para telas responsivas',
      description:
          'Em viewports estreitas as ações empilham verticalmente em largura '
          'total, evitando quebra de texto nos botões.',
      code: '''
showTrDialog<bool>(
  context: context,
  builder: (ctx) => TrDialog.adaptive(
    title: const Text('Confirmar publicação'),
    body: const Text('A versão 2.4 ficará visível imediatamente.'),
    actions: [
      TrButton(variant: TrButtonVariant.outline, 
        onPressed: () => Navigator.of(ctx).pop(false),
        child: const Text('Cancelar'),
      ),
      TrButton(variant: TrButtonVariant.primary, 
        onPressed: () => Navigator.of(ctx).pop(true),
        child: const Text('Publicar agora'),
      ),
    ],
  ),
);''',
    ),
    DocumentationDoAndDont<TrDialog>(
      type: DoAndDontType.do_,
      title: 'Retorne o resultado da decisão via Navigator.of(ctx).pop(valor)',
      description:
          'showTrDialog<T> retorna um Future<T?>, facilitando fluxos assíncronos '
          'sem estado auxiliar.',
      code: '''
final confirmed = await showTrDialog<bool>(
  context: context,
  builder: (ctx) => TrDialog(
    title: const Text('Descartar alterações?'),
    actions: [
      TrButton(variant: TrButtonVariant.outline, onPressed: () => Navigator.of(ctx).pop(false), child: const Text('Continuar editando')),
      TrButton(variant: TrButtonVariant.destructive, onPressed: () => Navigator.of(ctx).pop(true), child: const Text('Descartar')),
    ],
  ),
);''',
    ),
    DocumentationDoAndDont<TrDialog>(
      type: DoAndDontType.dont_,
      title: 'Não crie um TrDialog vazio sem title, body ou actions',
      description:
          'Os construtores padrão exigem ao menos um desses slots (assert). '
          'Para conteúdo totalmente livre, use TrDialog.raw.',
      code: '''
// Incorreto: dispara assert
const TrDialog()''',
    ),
    DocumentationDoAndDont<TrDialog>(
      type: DoAndDontType.dont_,
      title: 'Não coloque formulários longos dentro de um diálogo modal',
      description:
          'Diálogos interrompem o fluxo principal; para edições extensas ou '
          'múltiplas etapas, prefira TrSheet ou uma rota dedicada.',
      code: '''
// Prefira showTrSheet quando o formulário exigir vários campos e rolagem.''',
    ),
    DocumentationDoAndDont<TrDialog>(
      type: DoAndDontType.dont_,
      title: 'Não empilhe múltiplos diálogos simultâneos',
      description:
          'Abrir um diálogo sobre outro desorienta o foco e quebra a '
          'previsibilidade do botão Voltar / Escape.',
      code: '''
// Feche o diálogo atual antes de apresentar outro fluxo modal.''',
    ),
  ];

  @override
  List<DocumentationExample<TrDialog>> get realExamples => [
    DocumentationExample<TrDialog>(
      title: 'Confirmação de exclusão destrutiva',
      description: 'Diálogo com ação primária destrutiva e cancelamento claro.',
      componentBuilder: (context) => TrDialog(
        title: const Text('Excluir ambiente de homologação?'),
        body: const Text(
          'Todos os dados temporários e variáveis deste ambiente serão '
          'removidos permanentemente.',
        ),
        actions: [
          TrButton(
            variant: TrButtonVariant.outline,
            onPressed: () {},
            child: const Text('Cancelar'),
          ),
          TrButton(
            variant: TrButtonVariant.destructive,
            onPressed: () {},
            child: const Text('Excluir ambiente'),
          ),
        ],
      ),
      contextBuilder: (context, component) => component,
    ),
    DocumentationExample<TrDialog>(
      title: 'Ações empilhadas (TrDialog.vertical)',
      description:
          'Ideal para fluxos mobile ou escolhas com rótulos mais descritivos.',
      componentBuilder: (context) => TrDialog.vertical(
        title: const Text('Atualização disponível'),
        body: const Text(
          'Uma nova versão do aplicativo inclui correções de desempenho e '
          'segurança.',
        ),
        actions: [
          TrButton(
            variant: TrButtonVariant.primary,
            onPressed: () {},
            child: const Text('Atualizar e reiniciar'),
          ),
          TrButton(
            variant: TrButtonVariant.outline,
            onPressed: () {},
            child: const Text('Lembrar depois'),
          ),
        ],
      ),
      contextBuilder: (context, component) => component,
    ),
    DocumentationExample<TrDialog>(
      title: 'Conteúdo customizado (TrDialog.raw)',
      description: 'Renderiza layout livre preservando superfície e sombras.',
      componentBuilder: (context) {
        final ds = TrTheme.of(context);
        return TrDialog.raw(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TrIcon(TrIcons.checkCircle, size: 36, color: ds.colors.primary),
              SizedBox(height: ds.spacing.sm),
              Text(
                'Chave API gerada',
                style: ds.typography.titleMedium.copyWith(
                  color: ds.colors.onSurface,
                ),
              ),
              SizedBox(height: ds.spacing.xs),
              Text(
                'Copie e guarde em local seguro antes de fechar.',
                textAlign: TextAlign.center,
                style: ds.typography.bodySmall.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        );
      },
      contextBuilder: (context, component) => component,
    ),
  ];
}

class _DialogPlayground extends StatefulWidget {
  const _DialogPlayground();

  @override
  State<_DialogPlayground> createState() => _DialogPlaygroundState();
}

class _DialogPlaygroundState extends State<_DialogPlayground> {
  String _result = 'Nenhuma decisão ainda';
  bool _barrierDismissible = true;

  Future<void> _openDialog() async {
    final confirmed = await showTrDialog<bool>(
      context: context,
      barrierDismissible: _barrierDismissible,
      builder: (dialogContext) => TrDialog.adaptive(
        title: const Text('Publicar alterações?'),
        body: const Text(
          'As mudanças de tema e navegação serão aplicadas para todos os '
          'membros do workspace.',
        ),
        actions: [
          TrButton(
            variant: TrButtonVariant.outline,
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancelar'),
          ),
          TrButton(
            variant: TrButtonVariant.primary,
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Publicar'),
          ),
        ],
      ),
    );
    if (!mounted) return;
    setState(() {
      _result = switch (confirmed) {
        true => 'Confirmado (true)',
        false => 'Cancelado (false)',
        null => 'Dispensado pelo scrim ou Escape (null)',
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: ds.spacing.sm,
          runSpacing: ds.spacing.xs,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            TrButton(
              variant: TrButtonVariant.primary,
              onPressed: _openDialog,
              child: const Text('Abrir showTrDialog'),
            ),
            ChoiceChip(
              label: const Text('barrierDismissible'),
              selected: _barrierDismissible,
              onSelected: (v) => setState(() => _barrierDismissible = v),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.sm),
        Text(
          'Resultado: $_result',
          style: ds.typography.bodySmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Visão Geral da documentação de `TrToast`.
final class ToastOverview extends ComponentOverviewTab<TrToast> {
  /// Cria uma [ToastOverview].
  const ToastOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _ToastPlayground();

  @override
  List<DocumentationDoAndDont<TrToast>> get usageDoAndDont => [
    DocumentationDoAndDont<TrToast>(
      type: DoAndDontType.do_,
      title: 'Use a variante semântica correspondente ao resultado da ação',
      description:
          'TrToast.success para confirmações, TrToast.warning para alertas '
          'e TrToast.destructive para falhas garantem leitura imediata.',
      example: DocumentationExample<TrToast>(
        title: 'Confirmação de salvamento',
        description: 'Variante success com título curto e descrição opcional.',
        componentBuilder: (context) => const TrToast.success(
          title: Text('Alterações salvas'),
          description: Text('O perfil da equipe foi atualizado com sucesso.'),
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
    DocumentationDoAndDont<TrToast>(
      type: DoAndDontType.do_,
      title: 'Ofereça ação de desfazer no slot suffix quando aplicável',
      description:
          'Permite reverter ações reversíveis (como arquivar ou mover item) '
          'diretamente na notificação.',
      example: DocumentationExample<TrToast>(
        title: 'Toast com ação Desfazer',
        description: 'Botão compacto no slot suffix.',
        componentBuilder: (context) => TrToast(
          title: const Text('Mensagem arquivada'),
          suffix: TrButton(
            variant: TrButtonVariant.ghost,
            onPressed: () {},
            child: const Text('Desfazer'),
          ),
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
    DocumentationDoAndDont<TrToast>(
      type: DoAndDontType.do_,
      title: 'Envolva o app ou shell com TrToaster para usar showTrToast',
      description:
          'TrToaster gerencia a pilha de notificações, alinhamento e '
          'temporização automática.',
      code: '''
TrToaster(
  child: MyAppShell(),
)''',
    ),
    DocumentationDoAndDont<TrToast>(
      type: DoAndDontType.dont_,
      title: 'Não coloque mensagens longas ou parágrafos extensos no toast',
      description:
          'Toasts desaparecem automaticamente após alguns segundos; mantenha '
          'título e descrição concisos.',
      code: '''
// Evite textos longos que o usuário não consegue ler em 4 segundos.''',
    ),
    DocumentationDoAndDont<TrToast>(
      type: DoAndDontType.dont_,
      title: 'Não use TrToast para erros críticos que exigem ação obrigatória',
      description:
          'Se o usuário precisa corrigir um problema ou confirmar algo antes '
          'de continuar, use TrDialog ou banner inline.',
      code: '''
// Para falhas bloqueantes, prefira TrDialog ou TrAlert.''',
    ),
    DocumentationDoAndDont<TrToast>(
      type: DoAndDontType.dont_,
      title: 'Não habilite showCloseButton sem fornecer onDismiss',
      description:
          'O botão de fechar só é renderizado quando onDismiss está definido.',
      code: '''
TrToast(
  title: const Text('Exportação concluída'),
  showCloseButton: true,
  onDismiss: handle.dismiss,
)''',
    ),
  ];

  @override
  List<DocumentationExample<TrToast>> get realExamples => [
    DocumentationExample<TrToast>(
      title: 'Confirmação de publicação (TrToast.success)',
      description: 'Feedback positivo após publicar alterações.',
      componentBuilder: (context) => const TrToast.success(
        title: Text('Versão 2.4 publicada'),
        description: Text('Os novos tokens já estão disponíveis em produção.'),
      ),
      contextBuilder: (context, component) => component,
    ),
    DocumentationExample<TrToast>(
      title: 'Alerta de limite próximo (TrToast.warning)',
      description: 'Aviso não bloqueante sobre cota de requisições.',
      componentBuilder: (context) => const TrToast.warning(
        title: Text('85% da cota mensal utilizada'),
        description: Text('Considere revisar o plano antes do fechamento.'),
      ),
      contextBuilder: (context, component) => component,
    ),
    DocumentationExample<TrToast>(
      title: 'Falha de sincronização (TrToast.destructive)',
      description: 'Erro com botão de fechar explícito.',
      componentBuilder: (context) => TrToast.destructive(
        title: const Text('Falha ao salvar alterações'),
        description: const Text('Verifique sua conexão e tente novamente.'),
        showCloseButton: true,
        onDismiss: () {},
      ),
      contextBuilder: (context, component) => component,
    ),
  ];
}

class _ToastPlayground extends StatefulWidget {
  const _ToastPlayground();

  @override
  State<_ToastPlayground> createState() => _ToastPlaygroundState();
}

class _ToastPlaygroundState extends State<_ToastPlayground> {
  TrToastVariant _variant = TrToastVariant.default_;
  bool _showCloseButton = true;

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
            for (final variant in TrToastVariant.values)
              ChoiceChip(
                label: Text(variant.name),
                selected: _variant == variant,
                onSelected: (_) => setState(() => _variant = variant),
              ),
            ChoiceChip(
              label: const Text('showCloseButton'),
              selected: _showCloseButton,
              onSelected: (v) => setState(() => _showCloseButton = v),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        TrToast(
          variant: _variant,
          title: Text('Notificação (${_variant.name})'),
          description: const Text(
            'Prévia ao vivo do cartão TrToast com tokens do TrTheme.',
          ),
          showCloseButton: _showCloseButton,
          onDismiss: _showCloseButton ? () {} : null,
        ),
      ],
    );
  }
}

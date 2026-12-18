import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Visão Geral da documentação de `TrTopSnackbar` (substituto recomendado: `TrToast`).
final class TopSnackbarOverview extends ComponentOverviewTab<TrToast> {
  /// Cria uma [TopSnackbarOverview].
  const TopSnackbarOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) =>
      const _TopSnackbarPlayground();

  @override
  List<DocumentationDoAndDont<TrToast>> get usageDoAndDont => [
    DocumentationDoAndDont<TrToast>(
      type: DoAndDontType.do_,
      title: 'Migre chamadas de TrTopSnackbar para TrToast / showTrToast',
      description:
          'TrToast oferece variantes semânticas, liveRegion acessível e '
          'controle de empilhamento via TrToaster.',
      example: DocumentationExample<TrToast>(
        title: 'Equivalente moderno com TrToast.success',
        description: 'Substitui TrTopSnackbar.showSuccess.',
        componentBuilder: (_) => const TrToast.success(
          title: Text('Pedido salvo com sucesso'),
          description: Text('O comprovante foi enviado por e-mail.'),
        ),
      ),
    ),
    DocumentationDoAndDont<TrToast>(
      type: DoAndDontType.do_,
      title: 'Mantenha mensagens curtas para leitura em até 3 segundos',
      description:
          'Notificações transitórias desaparecem automaticamente; resuma o '
          'resultado em uma linha objetiva.',
      example: DocumentationExample<TrToast>(
        title: 'Mensagem concisa',
        description: 'Leitura imediata sem interromper o fluxo.',
        componentBuilder: (_) => const TrToast(
          title: Text('Link copiado para a área de transferência'),
        ),
      ),
    ),
    DocumentationDoAndDont<TrToast>(
      type: DoAndDontType.do_,
      title: 'Use a variante semântica adequada ao resultado da ação',
      description:
          'Distinga sucesso, aviso e erro com os construtores dedicados '
          '(TrToast.success, TrToast.warning, TrToast.destructive).',
      code: '''
// Substituição direta de TrTopSnackbar.showError:
const TrToast.destructive(
  title: Text('Falha ao salvar'),
  description: Text('Verifique sua conexão e tente novamente.'),
)''',
    ),
    DocumentationDoAndDont<TrToast>(
      type: DoAndDontType.dont_,
      title: 'Não adicione novas chamadas a TrTopSnackbar em código novo',
      description:
          'A classe está marcada com @Deprecated e será removida em uma '
          'versão major futura.',
      code: '''
// Evite (depreciado):
// TrTopSnackbar.showSuccess(context, 'Salvo!');
// Prefira: showTrToast com TrToast.success(...)''',
    ),
    DocumentationDoAndDont<TrToast>(
      type: DoAndDontType.dont_,
      title:
          'Não use notificações efêmeras para erros bloqueantes de formulário',
      description:
          'Erros que exigem correção no formulário devem permanecer visíveis '
          'com TrAlert.destructive ou erro no campo.',
      code: '''
// Para erro persistente em formulário, prefira TrAlert.destructive:
const TrAlert.destructive(
  title: Text('Corrija os campos destacados antes de continuar'),
)''',
    ),
    DocumentationDoAndDont<TrToast>(
      type: DoAndDontType.dont_,
      title: 'Não exiba múltiplas notificações simultâneas para a mesma ação',
      description:
          'Empilhar alertas redundantes polui o topo da tela e confunde '
          'leitores de tela.',
      example: DocumentationExample<TrToast>(
        title: 'Notificação única e clara',
        description: 'Consolide o feedback em uma única mensagem.',
        componentBuilder: (_) => const TrToast.warning(
          title: Text('3 itens sem estoque'),
          description: Text(
            'Revise as quantidades antes de finalizar o pedido.',
          ),
        ),
      ),
    ),
  ];

  @override
  List<DocumentationExample<TrToast>> get realExamples => [
    DocumentationExample<TrToast>(
      title: 'Cadastro Salvo — Substituindo showSuccess',
      description: 'Feedback positivo imediato após salvar alterações.',
      componentBuilder: (_) => const TrToast.success(
        title: Text('Cliente atualizado'),
        description: Text('Os dados cadastrais já estão sincronizados.'),
      ),
    ),
    DocumentationExample<TrToast>(
      title: 'Aviso Informativo — Substituindo showInfo',
      description: 'Comunicação neutra de evento em segundo plano.',
      componentBuilder: (_) => const TrToast(
        title: Text('Exportação iniciada'),
        description: Text(
          'Você receberá o arquivo CSV assim que ficar pronto.',
        ),
      ),
    ),
    DocumentationExample<TrToast>(
      title: 'Erro de Rede — Substituindo showError',
      description: 'Notificação destrutiva com opção de fechamento.',
      componentBuilder: (_) => const TrToast.destructive(
        title: Text('Sem conexão com o servidor'),
        description: Text(
          'Tentaremos reconectar automaticamente em instantes.',
        ),
      ),
    ),
  ];
}

class _TopSnackbarPlayground extends StatefulWidget {
  const _TopSnackbarPlayground();

  @override
  State<_TopSnackbarPlayground> createState() => _TopSnackbarPlaygroundState();
}

class _TopSnackbarPlaygroundState extends State<_TopSnackbarPlayground> {
  TrToastVariant _variant = TrToastVariant.success;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final (String title, String description) = switch (_variant) {
      TrToastVariant.default_ => (
        'Sincronização iniciada',
        'Os dados serão atualizados em segundo plano.',
      ),
      TrToastVariant.success => (
        'Alterações salvas',
        'O registro foi atualizado com sucesso.',
      ),
      TrToastVariant.warning => (
        'Conexão instável',
        'Algumas operações podem demorar mais que o normal.',
      ),
      TrToastVariant.destructive => (
        'Erro ao enviar pedido',
        'Tente novamente em alguns instantes.',
      ),
    };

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
          ],
        ),
        SizedBox(height: ds.spacing.md),
        TrToast(
          title: Text(title),
          description: Text(description),
          variant: _variant,
        ),
      ],
    );
  }
}

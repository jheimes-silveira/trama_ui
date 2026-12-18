import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Visão Geral da documentação de `TrAlert`.
final class AlertOverview extends ComponentOverviewTab<TrAlert> {
  /// Cria uma [AlertOverview].
  const AlertOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _AlertPlayground();

  @override
  List<DocumentationDoAndDont<TrAlert>> get usageDoAndDont => [
    DocumentationDoAndDont<TrAlert>(
      type: DoAndDontType.do_,
      title: 'Use a variante semântica compatível com a gravidade',
      description:
          'Escolha default_, success, warning ou destructive para comunicar '
          'imediatamente a natureza da mensagem.',
      example: DocumentationExample<TrAlert>(
        title: 'Confirmação de operação',
        description: 'Variante success após concluir o fechamento de caixa.',
        componentBuilder: (_) => const TrAlert.success(
          title: Text('Fechamento de caixa concluído'),
          subtitle: Text('Os lançamentos foram conciliados sem divergências.'),
        ),
      ),
    ),
    DocumentationDoAndDont<TrAlert>(
      type: DoAndDontType.do_,
      title: 'Mantenha o título objetivo e use subtitle para detalhes',
      description:
          'Um título curto facilita a leitura rápida, enquanto o subtítulo '
          'orienta o próximo passo do usuário.',
      example: DocumentationExample<TrAlert>(
        title: 'Título conciso + instrução',
        description: 'Aviso de certificado próximo do vencimento.',
        componentBuilder: (_) => const TrAlert.warning(
          title: Text('Certificado digital expira em 5 dias'),
          subtitle: Text(
            'Envie o novo arquivo A1 em Configurações fiscais para evitar '
            'interrupções na emissão de NF-e.',
          ),
        ),
      ),
    ),
    DocumentationDoAndDont<TrAlert>(
      type: DoAndDontType.do_,
      title: 'Prefira os construtores nomeados para clareza no código',
      description:
          'TrAlert.destructive, TrAlert.warning e TrAlert.success tornam a '
          'intenção evidente na leitura do widget.',
      code: '''
const TrAlert.destructive(
  title: Text('Falha ao processar pagamento'),
  subtitle: Text('Verifique os dados do cartão ou tente outro meio.'),
)''',
    ),
    DocumentationDoAndDont<TrAlert>(
      type: DoAndDontType.dont_,
      title: 'Não use TrAlert para notificações transitórias de 3 segundos',
      description:
          'Para confirmações efêmeras que somem automaticamente, prefira '
          'TrToast ou showTrToast em vez de um banner fixo no layout.',
      code: '''
// Evite inserir e remover TrAlert com Timer; use showTrToast:
showTrToast(context, title: const Text('Rascunho salvo'));''',
    ),
    DocumentationDoAndDont<TrAlert>(
      type: DoAndDontType.dont_,
      title: 'Não escreva parágrafos longos no title',
      description:
          'Títulos extensos perdem hierarquia visual. Resuma o evento no title '
          'e mova a explicação para subtitle.',
      example: DocumentationExample<TrAlert>(
        title: 'Título sobrecarregado',
        description: 'Evite colocar toda a explicação dentro de title.',
        componentBuilder: (_) => const TrAlert(
          title: Text(
            'Atenção: não foi possível sincronizar os pedidos das últimas 24h '
            'porque o token de integração expirou ontem às 18h.',
          ),
        ),
      ),
    ),
    DocumentationDoAndDont<TrAlert>(
      type: DoAndDontType.dont_,
      title: 'Não troque o ícone por símbolos sem relação com a variante',
      description:
          'O ícone padrão de cada variante reforça o significado semântico '
          'além da cor. Sobrescreva icon apenas quando agregar contexto.',
      code: '''
// Evite: ícone desconexo em alerta destrutivo
TrAlert.destructive(
  icon: const TrIcon(TrIcons.checkCircle),
  title: const Text('Erro ao excluir cliente'),
)''',
    ),
  ];

  @override
  List<DocumentationExample<TrAlert>> get realExamples => [
    DocumentationExample<TrAlert>(
      title: 'Checkout — Pagamento recusado',
      description:
          'Banner destrutivo exibido no topo do formulário de pagamento.',
      componentBuilder: (_) => const TrAlert.destructive(
        title: Text('Pagamento não autorizado'),
        subtitle: Text(
          'A operadora recusou a transação. Revise o código de segurança ou '
          'escolha outra forma de pagamento.',
        ),
      ),
    ),
    DocumentationExample<TrAlert>(
      title: 'Configurações Fiscais — Aviso de manutenção',
      description: 'Aviso preventivo antes de uma janela de instabilidade.',
      componentBuilder: (_) => const TrAlert.warning(
        title: Text('Manutenção programada da SEFAZ'),
        subtitle: Text(
          'A emissão de notas poderá levar até 2 minutos hoje entre 22h e 23h.',
        ),
      ),
    ),
    DocumentationExample<TrAlert>(
      title: 'Importação de Planilha — Concluída',
      description: 'Confirmação inline ao final do processamento de registros.',
      componentBuilder: (_) => const TrAlert.success(
        title: Text('148 produtos importados'),
        subtitle: Text(
          'O catálogo já está atualizado e disponível nos pontos de venda.',
        ),
      ),
    ),
  ];
}

class _AlertPlayground extends StatefulWidget {
  const _AlertPlayground();

  @override
  State<_AlertPlayground> createState() => _AlertPlaygroundState();
}

class _AlertPlaygroundState extends State<_AlertPlayground> {
  TrAlertVariant _variant = TrAlertVariant.default_;
  bool _showSubtitle = true;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    final (String title, String subtitle) = switch (_variant) {
      TrAlertVariant.default_ => (
        'Nova versão disponível',
        'Atualize a página para carregar as melhorias mais recentes.',
      ),
      TrAlertVariant.success => (
        'Pedido #4821 faturado',
        'A nota fiscal foi enviada automaticamente para o e-mail do cliente.',
      ),
      TrAlertVariant.warning => (
        'Estoque abaixo do mínimo',
        'Restam apenas 3 unidades do SKU-1042 no depósito principal.',
      ),
      TrAlertVariant.destructive => (
        'Falha na sincronização',
        'Não foi possível conectar ao servidor. Tente novamente em instantes.',
      ),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: ds.spacing.xs,
          runSpacing: ds.spacing.xs,
          children: [
            for (final variant in TrAlertVariant.values)
              ChoiceChip(
                label: Text(variant.name),
                selected: _variant == variant,
                onSelected: (_) => setState(() => _variant = variant),
              ),
            FilterChip(
              label: const Text('Com subtítulo'),
              selected: _showSubtitle,
              onSelected: (value) => setState(() => _showSubtitle = value),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        TrAlert(
          title: Text(title),
          subtitle: _showSubtitle ? Text(subtitle) : null,
          variant: _variant,
        ),
      ],
    );
  }
}

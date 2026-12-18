import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Visão Geral da documentação de `TrRadio`.
final class RadioOverview extends ComponentOverviewTab<TrRadio<String>> {
  /// Cria uma [RadioOverview].
  const RadioOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _RadioPlayground();

  @override
  List<DocumentationDoAndDont<TrRadio<String>>> get usageDoAndDont => [
    DocumentationDoAndDont<TrRadio<String>>(
      type: DoAndDontType.do_,
      title: 'Use TrRadio para escolhas mutuamente exclusivas com 2 a 5 opções',
      description:
          'Permite comparar todas as alternativas de uma só vez sem abrir '
          'menus suspensos.',
      example: DocumentationExample<TrRadio<String>>(
        title: 'Escolha de plano',
        description: 'Apenas uma opção ativa por vez.',
        componentBuilder: (context) => TrRadio<String>(
          value: 'pro',
          groupValue: 'pro',
          label: const Text('Plano Pro'),
          description: const Text('R\$ 79/mês • Usuários ilimitados'),
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrRadio<String>>(
      type: DoAndDontType.do_,
      title:
          'Inclua description quando a opção exigir contexto de preço ou prazo',
      description: 'Ajuda o usuário a decidir sem sair do formulário.',
      example: DocumentationExample<TrRadio<String>>(
        title: 'Frete expresso com prazo',
        description: 'Rótulo direto complementado por prazo e custo.',
        componentBuilder: (context) => TrRadio<String>(
          value: 'express',
          groupValue: 'express',
          label: const Text('Entrega expressa'),
          description: const Text('Receba em até 2 dias úteis (R\$ 18,90)'),
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrRadio<String>>(
      type: DoAndDontType.do_,
      title:
          'Mantenha um valor padrão pré-selecionado quando houver recomendação',
      description: 'Reduz atrito em fluxos de checkout e configuração inicial.',
      code: '''
String _shipping = 'standard';

TrRadio<String>(
  value: 'standard',
  groupValue: _shipping,
  label: const Text('Entrega padrão'),
  onChanged: (v) => setState(() => _shipping = v),
)''',
    ),
    DocumentationDoAndDont<TrRadio<String>>(
      type: DoAndDontType.dont_,
      title: 'Não use TrRadio para seleção múltipla',
      description:
          'Quando o usuário puder marcar mais de um item simultaneamente, '
          'utilize TrCheckbox.',
      code: '''
// Incorreto: múltiplos radios para itens independentes
// Prefira TrCheckbox para seleção múltipla.''',
    ),
    DocumentationDoAndDont<TrRadio<String>>(
      type: DoAndDontType.dont_,
      title: 'Não liste mais de 6 opções em rádio sem considerar TrSelect',
      description:
          'Listas longas de botões de rádio consomem espaço vertical excessivo '
          'e dificultam a varredura visual.',
      code: '''
// Para listas extensas (ex.: 27 estados), prefira TrSelect.''',
    ),
    DocumentationDoAndDont<TrRadio<String>>(
      type: DoAndDontType.dont_,
      title: 'Não use um único TrRadio isolado como interruptor liga/desliga',
      description:
          'Botões de rádio não podem ser desmarcados ao clicar novamente; para '
          'alternância binária use TrSwitch ou TrCheckbox.',
      code: '''
// Incorreto: opção única de ativar/desativar com TrRadio
// Prefira TrSwitch(value: _enabled, onChanged: ...).''',
    ),
  ];

  @override
  List<DocumentationExample<TrRadio<String>>> get realExamples => [
    DocumentationExample<TrRadio<String>>(
      title: 'Checkout — Seleção de Frete',
      description:
          'Opção de entrega selecionada com custo e prazo na descrição.',
      componentBuilder: (context) => TrRadio<String>(
        value: 'sedex',
        groupValue: 'sedex',
        label: const Text('SEDEX 10'),
        description: const Text('Chega amanhã até as 10h • R\$ 24,50'),
        onChanged: (_) {},
      ),
    ),
    DocumentationExample<TrRadio<String>>(
      title: 'Faturamento — Periodicidade da Assinatura',
      description:
          'Escolha entre cobrança mensal ou anual com indicação de economia.',
      componentBuilder: (context) => TrRadio<String>(
        value: 'annual',
        groupValue: 'annual',
        label: const Text('Cobrança anual'),
        description: const Text('Economize 20% em relação ao plano mensal'),
        onChanged: (_) {},
      ),
    ),
    DocumentationExample<TrRadio<String>>(
      title: 'Validação — Escolha Obrigatória Pendente',
      description:
          'Exibe mensagem de erro inline quando o formulário exige seleção.',
      componentBuilder: (context) => TrRadio<String>(
        value: 'pix',
        groupValue: null,
        label: const Text('Pagamento via PIX'),
        error: const Text('Selecione uma forma de pagamento para continuar'),
        onChanged: (_) {},
      ),
    ),
  ];
}

class _RadioPlayground extends StatefulWidget {
  const _RadioPlayground();

  @override
  State<_RadioPlayground> createState() => _RadioPlaygroundState();
}

class _RadioPlaygroundState extends State<_RadioPlayground> {
  String _selected = 'pix';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TrRadio<String>(
          value: 'pix',
          groupValue: _selected,
          label: const Text('PIX'),
          description: const Text('Aprovação instantânea sem taxas'),
          onChanged: (v) => setState(() => _selected = v),
        ),
        SizedBox(height: ds.spacing.sm),
        TrRadio<String>(
          value: 'card',
          groupValue: _selected,
          label: const Text('Cartão de crédito'),
          description: const Text('Em até 12x sem juros'),
          onChanged: (v) => setState(() => _selected = v),
        ),
        SizedBox(height: ds.spacing.sm),
        TrRadio<String>(
          value: 'boleto',
          groupValue: _selected,
          label: const Text('Boleto bancário'),
          description: const Text('Compensação em até 2 dias úteis'),
          onChanged: (v) => setState(() => _selected = v),
        ),
      ],
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

const _months = <String>[
  'Janeiro',
  'Fevereiro',
  'Março',
  'Abril',
  'Maio',
  'Junho',
  'Julho',
  'Agosto',
  'Setembro',
  'Outubro',
  'Novembro',
  'Dezembro',
];

const _years = <String>['2024', '2025', '2026', '2027', '2028'];

const _installments = <String>[
  '1x sem juros',
  '2x sem juros',
  '3x sem juros',
  '6x sem juros',
  '10x com juros',
  '12x com juros',
];

/// Aba Visão Geral da documentação de `TrPicker`.
final class PickerOverview extends ComponentOverviewTab<TrPicker> {
  /// Cria uma [PickerOverview].
  const PickerOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _PickerPlayground();

  @override
  List<DocumentationDoAndDont<TrPicker>> get usageDoAndDont => [
    DocumentationDoAndDont<TrPicker>(
      type: DoAndDontType.do_,
      title: 'Use TrPicker.items para seleções simples de uma única coluna',
      description:
          'Reduz boilerplate quando todos os itens são rótulos de texto em '
          'uma única roda.',
      example: DocumentationExample<TrPicker>(
        title: 'Seletor de parcelamento',
        description: 'Roda única criada com TrPicker.items.',
        componentBuilder: (context) => TrPicker.items(
          items: _installments,
          semanticsLabel: 'Parcelamento',
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 280, child: component),
      ),
    ),
    DocumentationDoAndDont<TrPicker>(
      type: DoAndDontType.do_,
      title: 'Combine múltiplas TrPickerWheel para valores compostos (ex.: Mês e Ano)',
      description:
          'Permite ajustar dimensões relacionadas lado a lado com controle '
          'proporcional de largura via flex.',
      example: DocumentationExample<TrPicker>(
        title: 'Competência (Mês / Ano)',
        description: 'Duas rodas sincronizadas com flex 2 e 1.',
        componentBuilder: (context) => TrPicker(
          wheels: [
            TrPickerWheel.builder(
              itemCount: _months.length,
              flex: 2,
              loop: true,
              semanticsLabel: 'Mês',
              builder: (context, index) => Text(_months[index]),
            ),
            TrPickerWheel.builder(
              itemCount: _years.length,
              flex: 1,
              semanticsLabel: 'Ano',
              builder: (context, index) => Text(_years[index]),
            ),
          ],
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 320, child: component),
      ),
    ),
    DocumentationDoAndDont<TrPicker>(
      type: DoAndDontType.do_,
      title: 'Ative loop: true apenas em domínios cíclicos (meses, horas, minutos)',
      description:
          'Rolagem infinita faz sentido quando o último item conecta-se '
          'naturalmente ao primeiro.',
      code: '''
TrPickerWheel.builder(
  itemCount: 12,
  loop: true,
  builder: (context, index) => Text(_months[index]),
)''',
    ),
    DocumentationDoAndDont<TrPicker>(
      type: DoAndDontType.dont_,
      title: 'Não passe wheels vazio para TrPicker',
      description:
          'TrPicker exige ao menos uma roda (assert wheels.length > 0).',
      code: '''
// Incorreto: dispara assert em debug
const TrPicker(wheels: [])''',
    ),
    DocumentationDoAndDont<TrPicker>(
      type: DoAndDontType.dont_,
      title: 'Não esqueça de chamar dispose em TrPickerController externo',
      description:
          'Quando o controlador é criado no State, ele deve ser descartado '
          'no método dispose.',
      code: '''
@override
void dispose() {
  _pickerController.dispose();
  super.dispose();
}''',
    ),
    DocumentationDoAndDont<TrPicker>(
      type: DoAndDontType.dont_,
      title: 'Não use TrPicker para listas longas que exigem busca por texto',
      description:
          'Para dezenas ou centenas de opções pesquisáveis (como cidades ou '
          'clientes), prefira TrSelect.search ou TrAutocomplete.',
      code: '''
// Para listas extensas com busca, prefira TrSelect.search ou TrAutocomplete.''',
    ),
  ];

  @override
  List<DocumentationExample<TrPicker>> get realExamples => [
    DocumentationExample<TrPicker>(
      title: 'Fechamento Contábil — Mês e Ano de Referência',
      description: 'Duas rodas independentes com loop contínuo para os meses.',
      componentBuilder: (context) => TrPicker(
        semanticsLabel: 'Competência contábil',
        wheels: [
          TrPickerWheel.builder(
            itemCount: _months.length,
            flex: 2,
            loop: true,
            semanticsLabel: 'Mês',
            builder: (context, index) => Text(_months[index]),
          ),
          TrPickerWheel.builder(
            itemCount: _years.length,
            flex: 1,
            semanticsLabel: 'Ano',
            builder: (context, index) => Text(_years[index]),
          ),
        ],
      ),
      contextBuilder: (context, component) =>
          SizedBox(width: 340, child: component),
    ),
    DocumentationExample<TrPicker>(
      title: 'Checkout — Número de Parcelas',
      description: 'Roda única construída rapidamente com TrPicker.items.',
      componentBuilder: (context) => TrPicker.items(
        items: _installments,
        semanticsLabel: 'Opções de parcelamento',
      ),
      contextBuilder: (context, component) =>
          SizedBox(width: 300, child: component),
    ),
    DocumentationExample<TrPicker>(
      title: 'Visualização Bloqueada — Seletor Desabilitado',
      description: 'Impede alterações quando o período já foi encerrado.',
      componentBuilder: (context) => TrPicker.items(
        items: _years,
        enabled: false,
        semanticsLabel: 'Ano bloqueado',
      ),
      contextBuilder: (context, component) =>
          SizedBox(width: 240, child: component),
    ),
  ];
}

class _PickerPlayground extends StatefulWidget {
  const _PickerPlayground();

  @override
  State<_PickerPlayground> createState() => _PickerPlaygroundState();
}

class _PickerPlaygroundState extends State<_PickerPlayground> {
  bool _loop = true;
  bool _enabled = true;
  List<int> _indexes = const [0, 2];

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
            FilterChip(
              label: const Text('loop (mês)'),
              selected: _loop,
              onSelected: (v) => setState(() => _loop = v),
            ),
            FilterChip(
              label: const Text('enabled'),
              selected: _enabled,
              onSelected: (v) => setState(() => _enabled = v),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        SizedBox(
          width: 340,
          child: TrPicker(
            enabled: _enabled,
            onChanged: (indexes) => setState(() => _indexes = indexes),
            wheels: [
              TrPickerWheel.builder(
                itemCount: _months.length,
                flex: 2,
                loop: _loop,
                semanticsLabel: 'Mês',
                builder: (context, index) => Text(_months[index]),
              ),
              TrPickerWheel.builder(
                itemCount: _years.length,
                flex: 1,
                semanticsLabel: 'Ano',
                builder: (context, index) => Text(_years[index]),
              ),
            ],
          ),
        ),
        SizedBox(height: ds.spacing.sm),
        Text(
          'Selecionado: ${_months[_indexes[0] % _months.length]} / ${_years[_indexes[1] % _years.length]}',
          style: ds.typography.bodySmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

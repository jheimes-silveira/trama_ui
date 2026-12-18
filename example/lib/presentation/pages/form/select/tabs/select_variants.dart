import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

const _planOptions = <TrSelectOption<String>>[
  TrSelectOption(value: 'starter', label: 'Starter'),
  TrSelectOption(value: 'pro', label: 'Pro'),
  TrSelectOption(value: 'enterprise', label: 'Enterprise'),
];

/// Aba Variantes da documentação de `TrSelect`.
final class SelectVariants extends ComponentVariantsTab<TrSelect<String>> {
  /// Cria uma [SelectVariants].
  const SelectVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrSelect<String>>> get variants => [
    DocumentationVariant<TrSelect<String>>(
      name: 'Padrão (TrSelect)',
      description: 'Dropdown simples de seleção única sem campo de busca.',
      example: DocumentationExample<TrSelect<String>>(
        title: 'Seleção simples',
        description: 'Lista direta de opções.',
        componentBuilder: (context) => TrSelect<String>(
          label: const Text('Plano'),
          initialValue: 'pro',
          options: _planOptions,
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationVariant<TrSelect<String>>(
      name: 'Pesquisável (TrSelect.search)',
      description:
          'Exibe barra de busca no topo do popover para filtrar opções.',
      example: DocumentationExample<TrSelect<String>>(
        title: 'Com busca integrada',
        description: 'Construtor nomeado TrSelect.search.',
        componentBuilder: (context) => TrSelect<String>.search(
          label: const Text('País'),
          placeholder: 'Buscar país...',
          options: const [
            TrSelectOption(value: 'br', label: 'Brasil'),
            TrSelectOption(value: 'pt', label: 'Portugal'),
            TrSelectOption(value: 'us', label: 'Estados Unidos'),
          ],
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationVariant<TrSelect<String>>(
      name: 'Com Seções (TrSelectSection)',
      description: 'Organiza opções sob cabeçalhos de grupo no popover.',
      example: DocumentationExample<TrSelect<String>>(
        title: 'Opções agrupadas',
        description: 'Usa o parâmetro sections.',
        componentBuilder: (context) => TrSelect<String>(
          label: const Text('Ambiente'),
          placeholder: 'Selecione o ambiente',
          sections: const [
            TrSelectSection(
              label: 'Produção',
              options: [TrSelectOption(value: 'prod-br', label: 'sa-east-1')],
            ),
            TrSelectSection(
              label: 'Homologação',
              options: [TrSelectOption(value: 'stg-us', label: 'us-east-1')],
            ),
          ],
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationVariant<TrSelect<String>>(
      name: 'Desabilitado',
      description: 'Impede abertura do popover e aplica tokens desabilitados.',
      example: DocumentationExample<TrSelect<String>>(
        title: 'Seletor desabilitado',
        description: 'enabled: false.',
        componentBuilder: (context) => const TrSelect<String>(
          label: Text('Moeda base'),
          initialValue: 'brl',
          enabled: false,
          options: [
            TrSelectOption(value: 'brl', label: 'Real Brasileiro (BRL)'),
          ],
        ),
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Repouso',
      description:
          'Gatilho com borderColor e placeholder ou valor selecionado.',
    ),
    StateItem(
      name: 'Aberto / Focado',
      description:
          'Borda em focusedBorderColor com popover ancorado exibindo opções.',
    ),
    StateItem(
      name: 'Erro',
      description: 'Borda em errorBorderColor e mensagem exibida via TrLabel.',
    ),
    StateItem(
      name: 'Desabilitado',
      description:
          'Bloqueia abertura com disabledBackgroundColor e disabledTextStyle.',
    ),
  ];
}

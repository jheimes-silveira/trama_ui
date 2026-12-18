// ignore_for_file: deprecated_member_use

import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

const _countryOptions = <TrChosenOption<String>>[
  TrChosenOption<String>(value: 'BR', label: 'Brasil'),
  TrChosenOption<String>(value: 'PT', label: 'Portugal'),
  TrChosenOption<String>(value: 'AR', label: 'Argentina'),
  TrChosenOption<String>(value: 'CL', label: 'Chile'),
  TrChosenOption<String>(value: 'UY', label: 'Uruguai'),
];

const _stackOptions = <TrChosenOption<String>>[
  TrChosenOption<String>(value: 'flutter', label: 'Flutter'),
  TrChosenOption<String>(value: 'dart', label: 'Dart'),
  TrChosenOption<String>(value: 'kotlin', label: 'Kotlin'),
  TrChosenOption<String>(value: 'swift', label: 'Swift'),
  TrChosenOption<String>(value: 'typescript', label: 'TypeScript'),
];

const _departmentOptions = <TrChosenOption<String>>[
  TrChosenOption<String>(
    value: 'engenharia',
    label: 'Engenharia',
    children: <TrChosenOption<String>>[
      TrChosenOption<String>(value: 'mobile', label: 'Mobile'),
      TrChosenOption<String>(value: 'backend', label: 'Backend'),
      TrChosenOption<String>(value: 'qa', label: 'Qualidade (QA)'),
    ],
  ),
  TrChosenOption<String>(
    value: 'produto',
    label: 'Produto & Design',
    children: <TrChosenOption<String>>[
      TrChosenOption<String>(value: 'ux', label: 'Design de Produto'),
      TrChosenOption<String>(value: 'pm', label: 'Gestão de Produto'),
    ],
  ),
];

/// Aba Visão Geral da documentação de `TrChosen`.
final class ChosenOverview extends ComponentOverviewTab<TrChosen<String>> {
  /// Cria uma [ChosenOverview].
  const ChosenOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _ChosenPlayground();

  @override
  List<DocumentationDoAndDont<TrChosen<String>>> get usageDoAndDont => [
    DocumentationDoAndDont<TrChosen<String>>(
      type: DoAndDontType.do_,
      title: 'Ative busca em listas com muitas opções',
      description:
          'Configure allowSearch: true e ajuste disableSearchThreshold para '
          'facilitar a localização em catálogos extensos como países ou cidades.',
      example: DocumentationExample<TrChosen<String>>(
        title: 'Busca habilitada',
        description: 'Campo com busca ativa para filtrar rapidamente.',
        componentBuilder: (_) => TrChosen<String>(
          options: _countryOptions,
          value: 'BR',
          onChanged: (_) {},
          allowSearch: true,
          disableSearchThreshold: 3,
          allowClear: true,
          placeholder: 'Selecione o país de faturamento...',
        ),
      ),
    ),
    DocumentationDoAndDont<TrChosen<String>>(
      type: DoAndDontType.do_,
      title: 'Use grupos para categorizar opções relacionadas',
      description:
          'Quando o conjunto de opções pertence a áreas distintas, use '
          'TrChosenOption.children para organizar a leitura no dropdown.',
      example: DocumentationExample<TrChosen<String>>(
        title: 'Opções agrupadas',
        description: 'Departamentos organizados por diretoria.',
        componentBuilder: (_) => TrChosen<String>(
          options: _departmentOptions,
          value: 'mobile',
          onChanged: (_) {},
          placeholder: 'Selecione a equipe...',
        ),
      ),
    ),
    DocumentationDoAndDont<TrChosen<String>>(
      type: DoAndDontType.do_,
      title: 'Limite seleções múltiplas com maxSelectedOptions',
      description:
          'Em campos de tags ou habilidades, defina um teto claro para evitar '
          'excesso de chips e manter o formulário legível.',
      example: DocumentationExample<TrChosen<String>>(
        title: 'Seleção múltipla com limite',
        description: 'Até 3 tecnologias selecionáveis.',
        componentBuilder: (_) => TrChosen<String>(
          options: _stackOptions,
          value: null,
          values: const <String>['flutter', 'dart'],
          multiple: true,
          maxSelectedOptions: 3,
          onChanged: (_) {},
          onMultipleChanged: (_) {},
          placeholder: 'Selecione até 3 tecnologias...',
        ),
      ),
    ),
    DocumentationDoAndDont<TrChosen<String>>(
      type: DoAndDontType.dont_,
      title: 'Não use TrChosen para apenas 2 opções mutuamente exclusivas',
      description:
          'Para escolhas binárias simples (ex.: Sim/Não ou Pessoa Física/Jurídica), '
          'prefira TrRadio ou TrSwitch, que evitam um clique extra de abertura.',
      code: '''
// Evite dropdown para escolha binária simples:
// Prefira TrRadio ou TrSwitch neste cenário.
TrChosen<String>(
  options: const [
    TrChosenOption(value: 'pf', label: 'Pessoa Física'),
    TrChosenOption(value: 'pj', label: 'Pessoa Jurídica'),
  ],
  value: 'pf',
  onChanged: (v) {},
)''',
    ),
    DocumentationDoAndDont<TrChosen<String>>(
      type: DoAndDontType.dont_,
      title: 'Não esqueça onMultipleChanged quando multiple for true',
      description:
          'No modo múltiplo, o callback onChanged não recebe a lista atualizada. '
          'Sempre informe values e onMultipleChanged (ou use TrChosenMultiple).',
      code: '''
// Incorreto: multiple: true sem onMultipleChanged
TrChosen<String>(
  options: stackOptions,
  value: null,
  multiple: true,
  onChanged: (_) {}, // não é chamado para lista múltipla
)''',
    ),
    DocumentationDoAndDont<TrChosen<String>>(
      type: DoAndDontType.dont_,
      title: 'Não inicie novos fluxos com TrChosen sem avaliar TrSelect',
      description:
          'TrChosen está marcado como @Deprecated em favor de TrSelect e '
          'TrMultiSelect. Use-o apenas em telas legadas em transição.',
      code: '''
// Em novos formulários, prefira TrSelect / TrMultiSelect:
// TrSelect<String>(...)''',
    ),
  ];

  @override
  List<DocumentationExample<TrChosen<String>>> get realExamples => [
    DocumentationExample<TrChosen<String>>(
      title: 'Checkout — País de Faturamento',
      description:
          'Seleção única com botão de limpeza e busca para escolha de país no '
          'endereço de cobrança.',
      componentBuilder: (_) => TrChosen<String>(
        options: _countryOptions,
        value: 'BR',
        onChanged: (_) {},
        allowClear: true,
        disableSearchThreshold: 3,
        placeholder: 'Selecione o país...',
      ),
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Endereço de cobrança',
              style: ds.typography.titleSmall.copyWith(
                color: ds.colors.onSurface,
              ),
            ),
            SizedBox(height: ds.spacing.xxs),
            Text(
              'País para emissão de nota fiscal',
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
            SizedBox(height: ds.spacing.sm),
            component,
          ],
        );
      },
    ),
    DocumentationExample<TrChosen<String>>(
      title: 'Perfil de Desenvolvedor — Stack Principal',
      description:
          'Seleção múltipla com chips removíveis e limite de 3 tecnologias no '
          'cadastro de perfil técnico.',
      componentBuilder: (_) => TrChosen<String>(
        options: _stackOptions,
        value: null,
        values: const <String>['flutter', 'dart'],
        multiple: true,
        maxSelectedOptions: 3,
        allowClear: true,
        onChanged: (_) {},
        onMultipleChanged: (_) {},
        placeholder: 'Escolha até 3 tecnologias...',
      ),
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Tecnologias principais',
                    style: ds.typography.titleSmall.copyWith(
                      color: ds.colors.onSurface,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  'Máx. 3',
                  style: ds.typography.labelSmall.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            SizedBox(height: ds.spacing.sm),
            component,
          ],
        );
      },
    ),
    DocumentationExample<TrChosen<String>>(
      title: 'Alocação de Chamado — Equipe Responsável',
      description:
          'Opções agrupadas por diretoria para direcionar tickets internos '
          'sem misturar áreas.',
      componentBuilder: (_) => TrChosen<String>(
        options: _departmentOptions,
        value: 'mobile',
        onChanged: (_) {},
        size: TrChosenSize.medium,
        placeholder: 'Selecione a equipe responsável...',
      ),
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Triagem de suporte interno',
              style: ds.typography.titleSmall.copyWith(
                color: ds.colors.onSurface,
              ),
            ),
            SizedBox(height: ds.spacing.xxs),
            Text(
              'Escolha a squad que receberá o chamado #4821',
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
            SizedBox(height: ds.spacing.sm),
            component,
          ],
        );
      },
    ),
  ];
}

class _ChosenPlayground extends StatefulWidget {
  const _ChosenPlayground();

  @override
  State<_ChosenPlayground> createState() => _ChosenPlaygroundState();
}

class _ChosenPlaygroundState extends State<_ChosenPlayground> {
  String? _selectedCountry = 'BR';
  List<String> _selectedStacks = <String>['flutter'];
  bool _multiple = false;
  bool _allowClear = true;
  bool _disabled = false;
  TrChosenSize _size = TrChosenSize.medium;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: ds.spacing.md,
          runSpacing: ds.spacing.sm,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Múltiplo',
                  style: ds.typography.labelMedium.copyWith(
                    color: ds.colors.onSurface,
                  ),
                ),
                SizedBox(width: ds.spacing.xs),
                TrSwitch(
                  value: _multiple,
                  onChanged: (v) => setState(() => _multiple = v),
                ),
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Permitir limpar',
                  style: ds.typography.labelMedium.copyWith(
                    color: ds.colors.onSurface,
                  ),
                ),
                SizedBox(width: ds.spacing.xs),
                TrSwitch(
                  value: _allowClear,
                  onChanged: (v) => setState(() => _allowClear = v),
                ),
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Desabilitado',
                  style: ds.typography.labelMedium.copyWith(
                    color: ds.colors.onSurface,
                  ),
                ),
                SizedBox(width: ds.spacing.xs),
                TrSwitch(
                  value: _disabled,
                  onChanged: (v) => setState(() => _disabled = v),
                ),
              ],
            ),
            Wrap(
              spacing: ds.spacing.xs,
              children: TrChosenSize.values.map((size) {
                final selected = _size == size;
                return ChoiceChip(
                  label: Text(size.name),
                  selected: selected,
                  onSelected: (_) => setState(() => _size = size),
                );
              }).toList(),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.lg),
        TrChosen<String>(
          options: _multiple ? _stackOptions : _countryOptions,
          value: _multiple ? null : _selectedCountry,
          values: _multiple ? _selectedStacks : null,
          multiple: _multiple,
          allowClear: _allowClear,
          disabled: _disabled,
          size: _size,
          disableSearchThreshold: 2,
          placeholder: _multiple
              ? 'Selecione tecnologias...'
              : 'Selecione um país...',
          onChanged: (value) => setState(() => _selectedCountry = value),
          onMultipleChanged: (values) =>
              setState(() => _selectedStacks = values),
        ),
      ],
    );
  }
}

// ignore_for_file: deprecated_member_use

import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

const _countries = <TrChosenOption<String>>[
  TrChosenOption<String>(value: 'BR', label: 'Brasil'),
  TrChosenOption<String>(value: 'PT', label: 'Portugal'),
  TrChosenOption<String>(value: 'AR', label: 'Argentina'),
];

const _stacks = <TrChosenOption<String>>[
  TrChosenOption<String>(value: 'flutter', label: 'Flutter'),
  TrChosenOption<String>(value: 'dart', label: 'Dart'),
  TrChosenOption<String>(value: 'kotlin', label: 'Kotlin'),
];

/// Aba Variantes da documentação de `TrChosen`.
final class ChosenVariants extends ComponentVariantsTab<TrChosen<String>> {
  /// Cria uma [ChosenVariants].
  const ChosenVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrChosen<String>>> get variants => [
    DocumentationVariant<TrChosen<String>>(
      name: 'Compacto (TrChosenSize.small)',
      description:
          'Altura mínima de 32px, indicado para filtros inline em tabelas e '
          'barras de ferramentas densas.',
      example: DocumentationExample<TrChosen<String>>(
        title: 'Filtro de país em barra de tabela',
        description: 'Tamanho small com botão de limpar.',
        componentBuilder: (_) => TrChosen<String>(
          options: _countries,
          value: 'BR',
          size: TrChosenSize.small,
          allowClear: true,
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationVariant<TrChosen<String>>(
      name: 'Padrão (TrChosenSize.medium)',
      description:
          'Altura mínima de 48px, tamanho padrão para formulários de cadastro '
          'e telas de configuração.',
      example: DocumentationExample<TrChosen<String>>(
        title: 'País de faturamento no checkout',
        description: 'Tamanho medium padrão.',
        componentBuilder: (_) => TrChosen<String>(
          options: _countries,
          value: 'PT',
          size: TrChosenSize.medium,
          allowClear: true,
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationVariant<TrChosen<String>>(
      name: 'Expandido (TrChosenSize.large)',
      description:
          'Altura mínima de 56px e tipografia destacada para fluxos com '
          'maior ênfase visual.',
      example: DocumentationExample<TrChosen<String>>(
        title: 'Seleção principal em onboarding',
        description: 'Tamanho large para destaque em etapas guiadas.',
        componentBuilder: (_) => TrChosen<String>(
          options: _countries,
          value: 'AR',
          size: TrChosenSize.large,
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationVariant<TrChosen<String>>(
      name: 'Seleção múltipla com chips',
      description:
          'Exibe os valores selecionados como chips removíveis ou contador '
          'resumido quando o espaço horizontal é reduzido.',
      example: DocumentationExample<TrChosen<String>>(
        title: 'Habilidades técnicas',
        description: 'Modo multiple com limite máximo de opções.',
        componentBuilder: (_) => TrChosen<String>(
          options: _stacks,
          value: null,
          values: const <String>['flutter', 'dart'],
          multiple: true,
          maxSelectedOptions: 3,
          onChanged: (_) {},
          onMultipleChanged: (_) {},
        ),
      ),
    ),
    DocumentationVariant<TrChosen<String>>(
      name: 'Desabilitado',
      description:
          'Bloqueia abertura do dropdown e interação, aplicando superfície '
          'neutra do tema.',
      example: DocumentationExample<TrChosen<String>>(
        title: 'Campo bloqueado por permissão',
        description: 'Estado disabled: true.',
        componentBuilder: (_) => TrChosen<String>(
          options: _countries,
          value: 'BR',
          disabled: true,
          onChanged: (_) {},
        ),
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Aberto / Focado',
      description:
          'Exibe borda destacada com colors.primary e abre o overlay posicionado '
          'abaixo do campo.',
    ),
    StateItem(
      name: 'Com seleção',
      description:
          'Texto em colors.onSurface, borda colors.outline e botão de limpar '
          'quando allowClear é true.',
    ),
    StateItem(
      name: 'Desabilitado',
      description:
          'Fundo colors.surfaceContainerHighest e interações de toque/teclado '
          'bloqueadas.',
    ),
  ];
}

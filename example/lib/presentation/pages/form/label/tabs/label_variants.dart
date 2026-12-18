import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrLabel`.
final class LabelVariants extends ComponentVariantsTab<TrLabel> {
  /// Cria uma [LabelVariants].
  const LabelVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrLabel>> get variants => [
    DocumentationVariant<TrLabel>(
      name: 'Vertical (TrLabelAxis.vertical)',
      description:
          'Rótulo acima do controle, com descrição e erro posicionados abaixo.',
      example: DocumentationExample<TrLabel>(
        title: 'Layout vertical',
        description: 'Padrão para campos de texto, datas e seletores.',
        componentBuilder: (context) => const TrLabel(
          axis: TrLabelAxis.vertical,
          label: Text('Usuário'),
          description: Text('Apenas letras minúsculas e números.'),
          child: TrTextField(hint: 'joao.silva'),
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 320, child: component),
      ),
    ),
    DocumentationVariant<TrLabel>(
      name: 'Horizontal (TrLabelAxis.horizontal)',
      description: 'Controle posicionado à esquerda da coluna de rótulo, descrição e erro.',
      example: DocumentationExample<TrLabel>(
        title: 'Layout horizontal',
        description: 'Padrão para checkboxes, radios e switches.',
        componentBuilder: (context) => TrLabel(
          axis: TrLabelAxis.horizontal,
          label: const Text('Notificações push'),
          description: const Text('Alertas em tempo real no navegador.'),
          child: TrSwitch(value: true, onChanged: (_) {}),
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 320, child: component),
      ),
    ),
    DocumentationVariant<TrLabel>(
      name: 'Estado de Erro (TrLabelState.error)',
      description: 'Destaca o rótulo com a cor de erro e exibe a mensagem com liveRegion.',
      example: DocumentationExample<TrLabel>(
        title: 'Rótulo em erro',
        description: 'Ativado por state: TrLabelState.error ou error != null.',
        componentBuilder: (context) => const TrLabel(
          state: TrLabelState.error,
          label: Text('Telefone'),
          error: Text('Informe um número com DDD.'),
          child: TrTextField(hint: '(11) 99999-9999'),
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 320, child: component),
      ),
    ),
    DocumentationVariant<TrLabel>(
      name: 'Estado Desabilitado (TrLabelState.disabled)',
      description:
          'Aplica disabledLabelTextStyle e disabledDescriptionTextStyle.',
      example: DocumentationExample<TrLabel>(
        title: 'Rótulo desabilitado',
        description: 'Oculta mensagens de erro enquanto desabilitado.',
        componentBuilder: (context) => const TrLabel(
          state: TrLabelState.disabled,
          label: Text('Plano atual'),
          description: Text('Gerenciado pelo administrador.'),
          child: TrTextField(hint: 'Enterprise', enabled: false),
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 320, child: component),
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Normal (TrLabelState.normal)',
      description: 'Usa labelTextStyle e descriptionTextStyle padrão do tema.',
    ),
    StateItem(
      name: 'Erro (TrLabelState.error)',
      description: 'Aplica cor de errorTextStyle ao rótulo e exibe error com Semantics(liveRegion: true).',
    ),
    StateItem(
      name: 'Desabilitado (TrLabelState.disabled)',
      description: 'Usa cores desabilitadas e suprime a exibição de error.',
    ),
  ];
}

import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrSwitch`.
final class SwitchVariants extends ComponentVariantsTab<TrSwitch> {
  /// Cria uma [SwitchVariants].
  const SwitchVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrSwitch>> get variants => [
    DocumentationVariant<TrSwitch>(
      name: 'Ligado (value: true)',
      description:
          'Trilha preenchida em activeTrackColor com polegar à direita.',
      example: DocumentationExample<TrSwitch>(
        title: 'Switch ligado',
        description: 'Estado ativo padrão.',
        componentBuilder: (context) => TrSwitch(
          value: true,
          label: const Text('Sincronização em nuvem'),
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationVariant<TrSwitch>(
      name: 'Desligado (value: false)',
      description: 'Trilha em inactiveTrackColor com polegar à esquerda.',
      example: DocumentationExample<TrSwitch>(
        title: 'Switch desligado',
        description: 'Estado inativo com descrição.',
        componentBuilder: (context) => TrSwitch(
          value: false,
          label: const Text('Modo compacto'),
          description: const Text('Reduz espaçamentos nas tabelas'),
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationVariant<TrSwitch>(
      name: 'Com Erro de Validação',
      description: 'Exibe mensagem de erro abaixo do rótulo via TrLabel.',
      example: DocumentationExample<TrSwitch>(
        title: 'Switch com erro',
        description: 'Útil em formulários com TrSwitchFormField.',
        componentBuilder: (context) => TrSwitch(
          value: false,
          label: const Text('Autorizar débito automático'),
          error: const Text('Ative esta opção para finalizar a contratação'),
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationVariant<TrSwitch>(
      name: 'Desabilitado',
      description: 'Bloqueia alternância e aplica tokens desabilitados.',
      example: DocumentationExample<TrSwitch>(
        title: 'Desabilitado ligado',
        description: 'enabled: false.',
        componentBuilder: (context) => const TrSwitch(
          value: true,
          enabled: false,
          label: Text('Criptografia ponta a ponta (obrigatória)'),
        ),
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Ligado',
      description: 'Trilha em activeTrackColor e polegar alinhado à direita.',
    ),
    StateItem(
      name: 'Desligado',
      description:
          'Trilha em inactiveTrackColor e polegar alinhado à esquerda.',
    ),
    StateItem(
      name: 'Erro',
      description: 'Renderiza TrLabelState.error com mensagem de validação.',
    ),
    StateItem(
      name: 'Desabilitado',
      description: 'Usa disabledActiveTrackColor / disabledInactiveTrackColor e disabledThumbColor.',
    ),
  ];
}

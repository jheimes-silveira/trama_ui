import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrSelectGroup`.
final class SelectGroupVariants
    extends ComponentVariantsTab<TrSelectGroup<String>> {
  /// Cria uma [SelectGroupVariants].
  const SelectGroupVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrSelectGroup<String>>> get variants => [
    DocumentationVariant<TrSelectGroup<String>>(
      name: 'Modo Rádio (TrSelectGroup.radio)',
      description:
          'Seleção única mutuamente exclusiva renderizada com TrRadio.',
      example: DocumentationExample<TrSelectGroup<String>>(
        title: 'Grupo de rádio',
        description: 'Apenas um item pode permanecer selecionado.',
        componentBuilder: (context) => TrSelectGroup<String>.radio(
          label: const Text('Prioridade'),
          initialValue: 'medium',
          items: const [
            TrSelectGroupItem(value: 'low', label: Text('Baixa')),
            TrSelectGroupItem(value: 'medium', label: Text('Média')),
            TrSelectGroupItem(value: 'high', label: Text('Alta')),
          ],
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationVariant<TrSelectGroup<String>>(
      name: 'Modo Checkbox (TrSelectGroup.checkbox)',
      description: 'Seleção múltipla renderizada com TrCheckbox.',
      example: DocumentationExample<TrSelectGroup<String>>(
        title: 'Grupo de checkboxes',
        description: 'Permite selecionar vários itens simultaneamente.',
        componentBuilder: (context) => TrSelectGroup<String>.checkbox(
          label: const Text('Módulos contratados'),
          initialValue: const {'crm', 'billing'},
          items: const [
            TrSelectGroupItem(value: 'crm', label: Text('CRM')),
            TrSelectGroupItem(value: 'billing', label: Text('Faturamento')),
            TrSelectGroupItem(value: 'analytics', label: Text('Analytics')),
          ],
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationVariant<TrSelectGroup<String>>(
      name: 'Item Individual Desabilitado',
      description:
          'Permite bloquear opções específicas mantendo as demais ativas.',
      example: DocumentationExample<TrSelectGroup<String>>(
        title: 'Com item bloqueado',
        description: 'enabled: false em um TrSelectGroupItem.',
        componentBuilder: (context) => TrSelectGroup<String>.checkbox(
          label: const Text('Integrações'),
          initialValue: const {'slack'},
          items: const [
            TrSelectGroupItem(value: 'slack', label: Text('Slack')),
            TrSelectGroupItem(
              value: 'sap',
              label: Text('SAP ERP (Enterprise)'),
              enabled: false,
            ),
          ],
          onChanged: (_) {},
        ),
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Normal',
      description: 'Itens interativos seguindo o modo radio ou checkbox.',
    ),
    StateItem(
      name: 'Erro de validação',
      description: 'Exibe erro vindo de error ou do validator do Form.',
    ),
    StateItem(
      name: 'Desabilitado',
      description:
          'Bloqueia todo o grupo (enabled: false) ou itens individuais.',
    ),
  ];
}

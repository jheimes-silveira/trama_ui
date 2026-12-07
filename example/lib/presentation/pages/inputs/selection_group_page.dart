import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import '../../widgets/documentation_widgets.dart';

class SelectionGroupPage extends StatefulWidget {
  const SelectionGroupPage({super.key});

  @override
  State<SelectionGroupPage> createState() => _SelectionGroupPageState();
}

class _SelectionGroupPageState extends State<SelectionGroupPage> {
  String _selectedStatus = 'all';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSelectionGroup',
      description:
          'Grupo de seleção segmentada com pílulas. Use para filtros rápidos mutuamente exclusivos.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Filtro de Status',
            description: 'Exemplo de filtro de status com seleção única.',
            child: StatefulBuilder(
              builder: (context, setState) {
                return Column(
                  children: [
                    TrSelectionGroup<String>(
                      items: [
                        TrSelectionItem(value: 'all', label: 'Todos'),
                        TrSelectionItem(value: 'active', label: 'Ativos'),
                        TrSelectionItem(value: 'inactive', label: 'Inativos'),
                      ],
                      selectedValue: _selectedStatus,
                      onChanged: (value) {
                        setState(() => _selectedStatus = value ?? 'all');
                      },
                    ),
                    SizedBox(height: ds.spacing.md),
                    Text(
                      'Status selecionado: $_selectedStatus',
                      style: ds.typography.bodySmall.copyWith(
                        color: ds.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          ComponentSection(
            title: 'Filtro de Período',
            description: 'Filtro de período com 4 opções.',
            child: StatefulBuilder(
              builder: (context, setState) {
                String selectedPeriod = 'today';
                return TrSelectionGroup<String>(
                  items: [
                    TrSelectionItem(value: 'today', label: 'Hoje'),
                    TrSelectionItem(value: 'week', label: 'Semana'),
                    TrSelectionItem(value: 'month', label: 'Mês'),
                    TrSelectionItem(value: 'year', label: 'Ano'),
                  ],
                  selectedValue: selectedPeriod,
                  onChanged: (value) {
                    setState(() {});
                  },
                );
              },
            ),
          ),
          ComponentSection(
            title: 'Regras de Uso',
            description: 'Boas práticas para grupos de seleção.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _UsageRule(
                  rule: 'Mutuamente Exclusivo',
                  description:
                      'Use para opções que não podem ser selecionadas juntas.',
                ),
                _UsageRule(
                  rule: 'Máx. 5 Opções',
                  description:
                      'Para mais opções, use dropdown ou modal de filtros.',
                ),
                _UsageRule(
                  rule: 'Rótulo Claro',
                  description:
                      'Cada opção deve ter um rótulo curto e autoexplicativo.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Uso em Código',
            description: 'Exemplos de uso do TrSelectionGroup.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: const SelectableText(
                'TrSelectionGroup<String>(\n'
                '  items: [\n'
                '    TrSelectionItem(value: "all", label: "Todos"),'
                '\n'
                '    TrSelectionItem(value: "active", label: "Ativos"),'
                '\n'
                '    TrSelectionItem(value: "inactive", label: "Inativos"),'
                '\n'
                '  ],\n'
                '  selectedValue: _selectedStatus,\n'
                '  onChanged: (value) {\n'
                '    setState(() => _selectedStatus = value ?? "all");\n'
                '  },\n'
                ')',
                style: TextStyle(fontFamily: 'monospace'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _UsageRule extends StatelessWidget {
  final String rule;
  final String description;

  const _UsageRule({required this.rule, required this.description});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TrIcon(TrIcons.checkCircle, size: 16, color: ds.colors.success),
          SizedBox(width: ds.spacing.sm),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: ds.typography.bodyMedium,
                children: [
                  TextSpan(
                    text: '$rule: ',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: description),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

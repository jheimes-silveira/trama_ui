import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import '../../../widgets/documentation_widgets.dart';

/// Documentação do TrChosen com Grupos
class ChosenGroupsPage extends StatefulWidget {
  const ChosenGroupsPage({super.key});

  @override
  State<ChosenGroupsPage> createState() => _ChosenGroupsPageState();
}

class _ChosenGroupsPageState extends State<ChosenGroupsPage> {
  String? _selectedTeamWithGroup;

  List<TrChosenOption<String>> get _nflTeamsWithGroups => [
    TrChosenOption(
      value: 'nfc_east',
      label: 'NFC East',
      children: const [
        TrChosenOption(value: 'cowboys', label: 'Dallas Cowboys'),
        TrChosenOption(value: 'giants', label: 'New York Giants'),
        TrChosenOption(value: 'eagles', label: 'Philadelphia Eagles'),
        TrChosenOption(value: 'redskins', label: 'Washington Redskins'),
      ],
    ),
    TrChosenOption(
      value: 'nfc_north',
      label: 'NFC North',
      children: const [
        TrChosenOption(value: 'bears', label: 'Chicago Bears'),
        TrChosenOption(value: 'lions', label: 'Detroit Lions'),
        TrChosenOption(value: 'packers', label: 'Green Bay Packers'),
        TrChosenOption(value: 'vikings', label: 'Minnesota Vikings'),
      ],
    ),
    TrChosenOption(
      value: 'nfc_south',
      label: 'NFC South',
      children: const [
        TrChosenOption(value: 'falcons', label: 'Atlanta Falcons'),
        TrChosenOption(value: 'panthers', label: 'Carolina Panthers'),
        TrChosenOption(value: 'saints', label: 'New Orleans Saints'),
        TrChosenOption(value: 'bucs', label: 'Tampa Bay Buccaneers'),
      ],
    ),
    TrChosenOption(
      value: 'afc_west',
      label: 'AFC West',
      children: const [
        TrChosenOption(value: 'broncos', label: 'Denver Broncos'),
        TrChosenOption(value: 'chiefs', label: 'Kansas City Chiefs'),
        TrChosenOption(value: 'raiders', label: 'Oakland Raiders'),
        TrChosenOption(value: 'chargers', label: 'San Diego Chargers'),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return SingleChildScrollView(
      padding: EdgeInsets.all(ds.spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(ds),
          SizedBox(height: ds.spacing.xl),
          _buildGroupsExample(ds),
          SizedBox(height: ds.spacing.xl),
          _buildUsage(ds),
        ],
      ),
    );
  }

  Widget _buildHeader(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Grupos de Opções',
          style: ds.typography.headlineMedium.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: ds.spacing.sm),
        Text(
          'O TrChosen suporta opções agrupadas com cabeçalhos usando a propriedade children '
          'em TrChosenOption. Excelente para listas hierárquicas.',
          style: ds.typography.bodyLarge.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildGroupsExample(TrTheme ds) {
    return ComponentSection(
      title: 'Exemplo com Grupos',
      description:
          'Opções agrupadas com cabeçalhos. Excelente para listas hierárquicas.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TrChosenSingle<String>(
            options: _nflTeamsWithGroups,
            value: _selectedTeamWithGroup,
            onChanged: (value) {
              setState(() => _selectedTeamWithGroup = value);
            },
            placeholder: 'Escolha um time da NFL...',
            width: 300,
          ),
          if (_selectedTeamWithGroup != null) ...[
            SizedBox(height: ds.spacing.sm),
            Text(
              'Selecionado: $_selectedTeamWithGroup',
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildUsage(TrTheme ds) {
    return ComponentSection(
      title: 'Como Usar Grupos',
      description: 'Exemplo de código para criar grupos de opções.',
      child: Container(
        padding: EdgeInsets.all(ds.spacing.md),
        decoration: BoxDecoration(
          color: ds.colors.surfaceContainerHighest,
          borderRadius: ds.borderRadius.sm,
        ),
        child: const SelectableText(
          '// Criar grupos com TrChosenOption\n'
          'List<TrChosenOption<String>> options = [\n'
          '  TrChosenOption(\n'
          '    value: "nfc_east",\n'
          '    label: "NFC East",\n'
          '    children: [\n'
          '      TrChosenOption(value: "cowboys", label: "Dallas Cowboys"),\n'
          '      TrChosenOption(value: "giants", label: "New York Giants"),\n'
          '      TrChosenOption(value: "eagles", label: "Philadelphia Eagles"),\n'
          '    ],\n'
          '  ),\n'
          '  TrChosenOption(\n'
          '    value: "nfc_north",\n'
          '    label: "NFC North",\n'
          '    children: [\n'
          '      TrChosenOption(value: "bears", label: "Chicago Bears"),\n'
          '      TrChosenOption(value: "packers", label: "Green Bay Packers"),\n'
          '    ],\n'
          '  ),\n'
          '];\n\n'
          '// Usar no TrChosenSingle\n'
          'TrChosenSingle<String>(\n'
          '  options: options,\n'
          '  value: _selectedTeam,\n'
          '  onChanged: (value) => setState(() => _selectedTeam = value),\n'
          ')',
          style: TextStyle(fontFamily: 'monospace'),
        ),
      ),
    );
  }
}

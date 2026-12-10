import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Documentação de código do TrChosen
class ChosenCodePage extends StatelessWidget {
  const ChosenCodePage({super.key});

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
          _buildBasicUsage(ds),
          SizedBox(height: ds.spacing.xl),
          _buildMultipleUsage(ds),
          SizedBox(height: ds.spacing.xl),
          _buildGroupsUsage(ds),
          SizedBox(height: ds.spacing.xl),
          _buildParameters(ds),
        ],
      ),
    );
  }

  Widget _buildHeader(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Código',
          style: ds.typography.headlineMedium.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: ds.spacing.sm),
        Text(
          'Exemplos de código e parâmetros do componente TrChosen.',
          style: ds.typography.bodyLarge.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildBasicUsage(TrTheme ds) {
    return ComponentSection(
      title: 'Uso Básico',
      description: 'Exemplo de uso básico do TrChosenSingle.',
      child: Container(
        padding: EdgeInsets.all(ds.spacing.md),
        decoration: BoxDecoration(
          color: ds.colors.surfaceContainerHighest,
          borderRadius: ds.borderRadius.sm,
        ),
        child: const SelectableText(
          '// Definir opções\n'
          'final List<TrChosenOption<String>> countries = [\n'
          '  const TrChosenOption(value: "us", label: "United States"),\n'
          '  const TrChosenOption(value: "uk", label: "United Kingdom"),\n'
          '  const TrChosenOption(value: "br", label: "Brazil"),\n'
          '];\n\n'
          '// Estado\n'
          'String? _selectedCountry;\n\n'
          '// Widget\n'
          'TrChosenSingle<String>(\n'
          '  options: countries,\n'
          '  value: _selectedCountry,\n'
          '  onChanged: (value) => setState(() => _selectedCountry = value),\n'
          '  placeholder: "Escolha um país...",\n'
          ')',
          style: TextStyle(fontFamily: 'monospace'),
        ),
      ),
    );
  }

  Widget _buildMultipleUsage(TrTheme ds) {
    return ComponentSection(
      title: 'Uso Múltiplo',
      description: 'Exemplo de uso do TrChosenMultiple.',
      child: Container(
        padding: EdgeInsets.all(ds.spacing.md),
        decoration: BoxDecoration(
          color: ds.colors.surfaceContainerHighest,
          borderRadius: ds.borderRadius.sm,
        ),
        child: const SelectableText(
          '// Estado\n'
          'List<String> _selectedCategories = [];\n\n'
          '// Widget\n'
          'TrChosenMultiple<String>(\n'
          '  options: categories,\n'
          '  values: _selectedCategories,\n'
          '  onChanged: (values) => setState(() => _selectedCategories = values),\n'
          '  placeholder: "Selecione categorias...",\n'
          '  maxSelectedOptions: 5,\n'
          ')',
          style: TextStyle(fontFamily: 'monospace'),
        ),
      ),
    );
  }

  Widget _buildGroupsUsage(TrTheme ds) {
    return ComponentSection(
      title: 'Uso com Grupos',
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

  Widget _buildParameters(TrTheme ds) {
    return ComponentSection(
      title: 'Parâmetros',
      description: 'Todas as propriedades disponíveis.',
      child: Column(
        children: const [
          ParamRow(
            param: 'options',
            type: 'List<TrChosenOption<T>>',
            description: 'Lista de opções disponíveis.',
          ),
          ParamRow(
            param: 'value',
            type: 'T?',
            description: 'Valor selecionado (single).',
          ),
          ParamRow(
            param: 'values',
            type: 'List<T>?',
            description: 'Valores selecionados (multiple).',
          ),
          ParamRow(
            param: 'onChanged',
            type: 'ValueChanged<T?>',
            description: 'Callback quando valor muda (single).',
          ),
          ParamRow(
            param: 'onMultipleChanged',
            type: 'ValueChanged<List<T>>?',
            description: 'Callback quando valores mudam (multiple).',
          ),
          ParamRow(
            param: 'placeholder',
            type: 'String',
            defaultValue: '"Selecione..."',
            description: 'Texto placeholder quando vazio.',
          ),
          ParamRow(
            param: 'multiple',
            type: 'bool',
            defaultValue: 'false',
            description: 'Habilita seleção múltipla.',
          ),
          ParamRow(
            param: 'allowClear',
            type: 'bool',
            defaultValue: 'false',
            description: 'Mostra botão para limpar seleção.',
          ),
          ParamRow(
            param: 'allowSearch',
            type: 'bool',
            defaultValue: 'true',
            description: 'Habilita campo de busca.',
          ),
          ParamRow(
            param: 'disableSearchThreshold',
            type: 'int',
            defaultValue: '10',
            description: 'Esconde busca se < n opções.',
          ),
          ParamRow(
            param: 'maxSelectedOptions',
            type: 'int?',
            description: 'Limite máximo de selections (multiple).',
          ),
          ParamRow(
            param: 'noResultsText',
            type: 'String',
            defaultValue: '"Nenhum resultado"',
            description: 'Texto quando busca retorna vazio.',
          ),
          ParamRow(
            param: 'disabled',
            type: 'bool',
            defaultValue: 'false',
            description: 'Desabilita o componente.',
          ),
          ParamRow(
            param: 'width',
            type: 'double?',
            description: 'Largura fixa do componente.',
          ),
        ],
      ),
    );
  }
}

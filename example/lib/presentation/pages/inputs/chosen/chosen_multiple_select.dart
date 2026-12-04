import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import '../../../widgets/documentation_widgets.dart';

/// Documentação do TrChosenMultiple - Seleção múltipla
class ChosenMultipleSelectPage extends StatefulWidget {
  const ChosenMultipleSelectPage({super.key});

  @override
  State<ChosenMultipleSelectPage> createState() =>
      _ChosenMultipleSelectPageState();
}

class _ChosenMultipleSelectPageState extends State<ChosenMultipleSelectPage> {
  List<String> _selectedCountries = [];
  List<String> _selectedAnimals = [];

  final List<TrChosenOption<String>> _countries = [
    const TrChosenOption(value: 'us', label: 'United States'),
    const TrChosenOption(value: 'uk', label: 'United Kingdom'),
    const TrChosenOption(value: 'af', label: 'Afghanistan'),
    const TrChosenOption(value: 'al', label: 'Albania'),
    const TrChosenOption(value: 'dz', label: 'Algeria'),
    const TrChosenOption(value: 'ar', label: 'Argentina'),
    const TrChosenOption(value: 'au', label: 'Australia'),
    const TrChosenOption(value: 'at', label: 'Austria'),
    const TrChosenOption(value: 'br', label: 'Brazil'),
    const TrChosenOption(value: 'ca', label: 'Canada'),
    const TrChosenOption(value: 'cn', label: 'China'),
    const TrChosenOption(value: 'fr', label: 'France'),
    const TrChosenOption(value: 'de', label: 'Germany'),
    const TrChosenOption(value: 'in', label: 'India'),
    const TrChosenOption(value: 'it', label: 'Italy'),
    const TrChosenOption(value: 'jp', label: 'Japan'),
    const TrChosenOption(value: 'mx', label: 'Mexico'),
    const TrChosenOption(value: 'nl', label: 'Netherlands'),
    const TrChosenOption(value: 'no', label: 'Norway'),
    const TrChosenOption(value: 'pl', label: 'Poland'),
    const TrChosenOption(value: 'pt', label: 'Portugal'),
    const TrChosenOption(value: 'ru', label: 'Russian Federation'),
    const TrChosenOption(value: 'es', label: 'Spain'),
    const TrChosenOption(value: 'se', label: 'Sweden'),
    const TrChosenOption(value: 'ch', label: 'Switzerland'),
    const TrChosenOption(value: 'tr', label: 'Turkey'),
    const TrChosenOption(value: 'ua', label: 'Ukraine'),
    const TrChosenOption(value: 'ae', label: 'United Arab Emirates'),
    const TrChosenOption(value: 'vn', label: 'Viet Nam'),
    const TrChosenOption(value: 'za', label: 'South Africa'),
  ];

  final List<TrChosenOption<String>> _animals = [
    const TrChosenOption(value: 'bear_black', label: 'American Black Bear'),
    const TrChosenOption(value: 'bear_asian', label: 'Asiatic Black Bear'),
    const TrChosenOption(value: 'bear_brown', label: 'Brown Bear'),
    const TrChosenOption(value: 'panda', label: 'Giant Panda'),
    const TrChosenOption(value: 'bear_sloth', label: 'Sloth Bear'),
    const TrChosenOption(value: 'bear_sun', label: 'Sun Bear'),
    const TrChosenOption(value: 'bear_polar', label: 'Polar Bear'),
    const TrChosenOption(value: 'bear_paddington', label: 'Paddington Bear'),
    const TrChosenOption(
      value: 'bear_spectacled',
      label: 'Spectacled Bear',
      disabled: true,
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
          _buildBasicExample(ds),
          SizedBox(height: ds.spacing.xl),
          _buildWithLimit(ds),
          SizedBox(height: ds.spacing.xl),
          _buildNoResultsText(ds),
        ],
      ),
    );
  }

  Widget _buildHeader(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Multiple Select',
          style: ds.typography.headlineMedium.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: ds.spacing.sm),
        Text(
          'O TrChosenMultiple permite selecionar múltiplas opções de uma lista. '
          'Ideal para tags, filtros e campos onde múltiplas escolhas são necessárias.',
          style: ds.typography.bodyLarge.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildBasicExample(TrTheme ds) {
    return ComponentSection(
      title: 'Exemplo Básico',
      description:
          'Permite selecionar múltiplas opções. Ideal para tags e filtros.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TrChosenMultiple<String>(
            options: _countries,
            values: _selectedCountries,
            onChanged: (values) {
              setState(() => _selectedCountries = values);
            },
            placeholder: 'Choose countries...',
            width: 400,
          ),
          if (_selectedCountries.isNotEmpty) ...[
            SizedBox(height: ds.spacing.sm),
            Text(
              'Selecionados (${_selectedCountries.length}): ${_selectedCountries.join(", ")}',
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildWithLimit(TrTheme ds) {
    return ComponentSection(
      title: 'Limite de Seleções',
      description:
          'Limite quantas opções podem ser selecionadas em multi-select.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TrChosenMultiple<String>(
            options: _animals,
            values: _selectedAnimals,
            onChanged: (values) {
              setState(() => _selectedAnimals = values);
            },
            placeholder: 'Choose up to 3 animals...',
            maxSelectedOptions: 3,
            width: 350,
          ),
          SizedBox(height: ds.spacing.sm),
          Text(
            'Limite: 3 | Selecionados: ${_selectedAnimals.length}/3',
            style: ds.typography.bodySmall.copyWith(
              color: _selectedAnimals.length >= 3
                  ? ds.colors.warning
                  : ds.colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoResultsText(TrTheme ds) {
    return ComponentSection(
      title: 'Texto Sem Resultados',
      description:
          'Texto personalizado quando nenhum resultado é encontrado na busca.',
      child: TrChosenMultiple<String>(
        options: _animals,
        values: _selectedAnimals,
        onChanged: (values) {
          setState(() => _selectedAnimals = values);
        },
        placeholder: 'Search for an animal...',
        noResultsText: 'Oops, nada encontrado!',
        width: 350,
      ),
    );
  }
}

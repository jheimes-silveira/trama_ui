import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import '../../../widgets/documentation_widgets.dart';

/// Documentação do TrChosenSingle - Seleção única
class ChosenSingleSelectPage extends StatefulWidget {
  const ChosenSingleSelectPage({super.key});

  @override
  State<ChosenSingleSelectPage> createState() => _ChosenSingleSelectPageState();
}

class _ChosenSingleSelectPageState extends State<ChosenSingleSelectPage> {
  String? _selectedCountry;
  String? _selectedAnimal;
  String? _selectedTeam;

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

  final List<TrChosenOption<String>> _teams = [
    const TrChosenOption(value: 'cowboys', label: 'Dallas Cowboys'),
    const TrChosenOption(value: 'giants', label: 'New York Giants'),
    const TrChosenOption(value: 'eagles', label: 'Philadelphia Eagles'),
    const TrChosenOption(value: 'redskins', label: 'Washington Redskins'),
    const TrChosenOption(value: 'bears', label: 'Chicago Bears'),
    const TrChosenOption(value: 'lions', label: 'Detroit Lions'),
    const TrChosenOption(value: 'packers', label: 'Green Bay Packers'),
    const TrChosenOption(value: 'vikings', label: 'Minnesota Vikings'),
    const TrChosenOption(value: 'falcons', label: 'Atlanta Falcons'),
    const TrChosenOption(value: 'panthers', label: 'Carolina Panthers'),
    const TrChosenOption(value: 'saints', label: 'New Orleans Saints'),
    const TrChosenOption(value: 'bucs', label: 'Tampa Bay Buccaneers'),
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
          _buildWithDisabledOptions(ds),
          SizedBox(height: ds.spacing.xl),
          _buildHideSearch(ds),
          SizedBox(height: ds.spacing.xl),
          _buildAllowClear(ds),
          SizedBox(height: ds.spacing.xl),
          _buildDisabledState(ds),
        ],
      ),
    );
  }

  Widget _buildHeader(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Single Select',
          style: ds.typography.headlineMedium.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: ds.spacing.sm),
        Text(
          'O TrChosenSingle permite selecionar apenas uma opção de uma lista. '
          'Ideal para campos onde apenas uma escolha é permitida.',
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
      description: 'Select simples com busca. Escolha um país da lista.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TrChosenSingle<String>(
            options: _countries,
            value: _selectedCountry,
            onChanged: (value) {
              setState(() => _selectedCountry = value);
            },
            placeholder: 'Escolha um país...',
            width: 300,
          ),
          if (_selectedCountry != null) ...[
            SizedBox(height: ds.spacing.sm),
            Text(
              'Selecionado: $_selectedCountry',
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildWithDisabledOptions(TrTheme ds) {
    return ComponentSection(
      title: 'Opções Desabilitadas',
      description:
          'Opções desabilitadas são automaticamente ignoradas. A opção Spectacled Bear está desabilitada.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TrChosenSingle<String>(
            options: _animals,
            value: _selectedAnimal,
            onChanged: (value) {
              setState(() => _selectedAnimal = value);
            },
            placeholder: 'Escolha um animal...',
            width: 250,
          ),
          if (_selectedAnimal != null) ...[
            SizedBox(height: ds.spacing.sm),
            Text(
              'Selecionado: $_selectedAnimal',
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildHideSearch(TrTheme ds) {
    return ComponentSection(
      title: 'Esconder Busca',
      description:
          'A busca pode ser escondida quando há poucas opções usando disableSearchThreshold.',
      child: TrChosenSingle<String>(
        options: _animals.take(6).toList(),
        value: _selectedAnimal,
        onChanged: (value) {
          setState(() => _selectedAnimal = value);
        },
        placeholder: 'Escolha um animal (sem busca)...',
        disableSearchThreshold: 10,
        width: 250,
      ),
    );
  }

  Widget _buildAllowClear(TrTheme ds) {
    return ComponentSection(
      title: 'Permitir Limpeza',
      description:
          'Quando allowClear é true, um botão X aparece para limpar a seleção.',
      child: TrChosenSingle<String>(
        options: _teams,
        value: _selectedTeam,
        onChanged: (value) {
          setState(() => _selectedTeam = value);
        },
        placeholder: 'Escolha um time...',
        allowClear: true,
        width: 250,
      ),
    );
  }

  Widget _buildDisabledState(TrTheme ds) {
    return ComponentSection(
      title: 'Estado Desabilitado',
      description: 'TrChosen desabilitado, sem interação possível.',
      child: TrChosenSingle<String>(
        options: _countries,
        value: 'br',
        onChanged: (value) {},
        disabled: true,
        width: 250,
      ),
    );
  }
}

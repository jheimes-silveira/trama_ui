import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _refreshIndicatorBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrRefreshIndicator] no preview.
enum RefreshIndicatorPresentationContext {
  list(
    label: 'Lista',
    caption: 'Pull-to-refresh sobre uma lista vertical de registros.',
  ),
  grid(label: 'Grade', caption: 'Pull-to-refresh sobre uma grade de cards.'),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do gesto sobre superfície neutra.',
  );

  const RefreshIndicatorPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _RefreshIndicatorQuickPreset {
  const _RefreshIndicatorQuickPreset({
    required this.title,
    required this.displacement,
    required this.context,
  });

  final String title;
  final double displacement;
  final RefreshIndicatorPresentationContext context;
}

const _quickPresets = <_RefreshIndicatorQuickPreset>[
  _RefreshIndicatorQuickPreset(
    title: 'Lista (40)',
    displacement: 40,
    context: RefreshIndicatorPresentationContext.list,
  ),
  _RefreshIndicatorQuickPreset(
    title: 'Grade (40)',
    displacement: 40,
    context: RefreshIndicatorPresentationContext.grid,
  ),
  _RefreshIndicatorQuickPreset(
    title: 'Deslocamento amplo (64)',
    displacement: 64,
    context: RefreshIndicatorPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildRefreshIndicatorAttributes() {
  return <AttributeModel>[
    AttributeModel.rangeDoubleInterval(
      name: 'displacement',
      description: 'Deslocamento do indicador durante o gesto.',
      begin: 24,
      end: 80,
      selectedValue: 40,
      builders: _refreshIndicatorBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrRefreshIndicator].
class RefreshIndicatorStorybookPage extends StatefulWidget {
  /// Cria uma [RefreshIndicatorStorybookPage].
  const RefreshIndicatorStorybookPage({super.key});

  @override
  Storybook<RefreshIndicatorStorybookPage> createState() =>
      _RefreshIndicatorStorybookPageState();
}

class _RefreshIndicatorStorybookPageState
    extends Storybook<RefreshIndicatorStorybookPage>
    with TrStorybookThemeMixin<RefreshIndicatorStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<RefreshIndicatorPresentationContext>
  _presentationContext = ValueNotifier<RefreshIndicatorPresentationContext>(
    RefreshIndicatorPresentationContext.list,
  );

  @override
  void initState() {
    super.initState();
    multipleThemeSettings = MultipleThemeSettings(
      selectableThemes: <ThemeSettings>[
        ThemeSettings(
          title: 'Trama UI (claro / escuro)',
          light: trStorybookFmTheme(TrTheme.light()),
          dark: trStorybookFmTheme(TrTheme.dark()),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _presentationContext.dispose();
    super.dispose();
  }

  T? _knob<T>(String name) => getWhereAttribut(name) as T?;

  @override
  late final List<AttributeModel> attributes =
      _buildRefreshIndicatorAttributes();

  @override
  String get title => 'TrRefreshIndicator';

  @override
  String get description =>
      'Pull-to-refresh customizado com indicador circular estilizado. '
      'Arraste para baixo para atualizar e alterne o deslocamento.';

  @override
  String get nameObjectInDisplay => 'TrRefreshIndicator';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() {
      _previewTheme = null;
    });
  }

  void _setAttribute(String name, dynamic value) {
    final attr = attributes.firstWhere((item) => item.name == name);
    attr.selectedValue = VariableOption(value: value);
  }

  void _applyQuickPreset(_RefreshIndicatorQuickPreset preset) {
    _setAttribute('displacement', preset.displacement);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica contextos e deslocamentos reais.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Future<void> _refresh(BuildContext context) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    if (context.mounted) {
      showTrToast(
        context: context,
        title: const Text('Dados atualizados'),
        variant: TrToastVariant.success,
      );
    }
  }

  Widget _listStage(TrTheme ds, BuildContext context, double displacement) {
    return TrRefreshIndicator(
      displacement: displacement,
      onRefresh: () => _refresh(context),
      child: ListView.builder(
        padding: EdgeInsets.all(ds.spacing.sm),
        itemCount: 8,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.only(bottom: ds.spacing.sm),
            child: Text(
              'Registro ${index + 1}',
              style: ds.typography.bodyMedium,
            ),
          );
        },
      ),
    );
  }

  Widget _gridStage(TrTheme ds, BuildContext context, double displacement) {
    return TrRefreshIndicator(
      displacement: displacement,
      onRefresh: () => _refresh(context),
      child: TrGridView(
        itemCount: 9,
        crossAxisCount: 3,
        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(
              color: ds.colors.primaryContainer,
              borderRadius: ds.borderRadius.sm,
            ),
            child: Center(
              child: TrIcon(
                TrIcons.image,
                size: 24,
                color: ds.colors.onPrimaryContainer,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildStage(
    TrTheme ds,
    BuildContext context,
    RefreshIndicatorPresentationContext scenario,
  ) {
    final displacement = (_knob<num>('displacement') ?? 40).toDouble();
    return StorybookSurfaceCard(
      child: SizedBox(
        height: 320,
        child: scenario == RefreshIndicatorPresentationContext.grid
            ? _gridStage(ds, context, displacement)
            : _listStage(ds, context, displacement),
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<RefreshIndicatorPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: RefreshIndicatorPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), context, scenario),
    );
  }
}

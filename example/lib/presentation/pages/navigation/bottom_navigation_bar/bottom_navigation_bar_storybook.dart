import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _bottomNavigationBarBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrBottomNavigationBar] no preview.
enum BottomNavigationBarPresentationContext {
  appMain(
    label: 'App principal',
    caption: 'Navegação primária entre Início, Busca e Perfil.',
  ),
  ecommerce(
    label: 'E-commerce',
    caption: 'Fluxo de compra com destinos de catálogo, carrinho e conta.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada da barra sobre superfície neutra.',
  );

  const BottomNavigationBarPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _BottomNavigationBarQuickPreset {
  const _BottomNavigationBarQuickPreset({
    required this.title,
    required this.index,
    required this.safeAreaBottom,
    required this.context,
  });

  final String title;
  final int index;
  final bool safeAreaBottom;
  final BottomNavigationBarPresentationContext context;
}

const _quickPresets = <_BottomNavigationBarQuickPreset>[
  _BottomNavigationBarQuickPreset(
    title: 'Início ativo',
    index: 0,
    safeAreaBottom: true,
    context: BottomNavigationBarPresentationContext.appMain,
  ),
  _BottomNavigationBarQuickPreset(
    title: 'Busca ativa',
    index: 1,
    safeAreaBottom: true,
    context: BottomNavigationBarPresentationContext.appMain,
  ),
  _BottomNavigationBarQuickPreset(
    title: 'Carrinho ativo',
    index: 1,
    safeAreaBottom: true,
    context: BottomNavigationBarPresentationContext.ecommerce,
  ),
  _BottomNavigationBarQuickPreset(
    title: 'Sem safe area',
    index: 2,
    safeAreaBottom: false,
    context: BottomNavigationBarPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildBottomNavigationBarAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'safeAreaBottom',
      type: 'bool',
      description: 'Aplica o preenchimento de safe area inferior do sistema.',
      selectedValue: VariableOption(value: true),
      builders: _bottomNavigationBarBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrBottomNavigationBar].
class BottomNavigationBarStorybookPage extends StatefulWidget {
  /// Cria uma [BottomNavigationBarStorybookPage].
  const BottomNavigationBarStorybookPage({super.key});

  @override
  Storybook<BottomNavigationBarStorybookPage> createState() =>
      _BottomNavigationBarStorybookPageState();
}

class _BottomNavigationBarStorybookPageState
    extends Storybook<BottomNavigationBarStorybookPage>
    with TrStorybookThemeMixin<BottomNavigationBarStorybookPage> {
  ThemeData? _previewTheme;
  int _index = 0;

  final ValueNotifier<BottomNavigationBarPresentationContext>
  _presentationContext = ValueNotifier<BottomNavigationBarPresentationContext>(
    BottomNavigationBarPresentationContext.appMain,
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
      _buildBottomNavigationBarAttributes();

  @override
  String get title => 'TrBottomNavigationBar';

  @override
  String get description =>
      'Barra de navegação inferior com safe area, TrIcon e Semantics por item. '
      'Alterne contextos reais e o destino selecionado.';

  @override
  String get nameObjectInDisplay => 'TrBottomNavigationBar';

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

  void _applyQuickPreset(_BottomNavigationBarQuickPreset preset) {
    _setAttribute('safeAreaBottom', preset.safeAreaBottom);
    setState(() => _index = preset.index);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica contextos e destino selecionado reais.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  List<TrBottomNavigationBarItem> _itemsFor(
    BottomNavigationBarPresentationContext context,
  ) {
    switch (context) {
      case BottomNavigationBarPresentationContext.ecommerce:
        return const <TrBottomNavigationBarItem>[
          TrBottomNavigationBarItem(
            icon: TrIcons.categories,
            label: 'Catálogo',
          ),
          TrBottomNavigationBarItem(icon: TrIcons.cart, label: 'Carrinho'),
          TrBottomNavigationBarItem(icon: TrIcons.account, label: 'Conta'),
        ];
      case BottomNavigationBarPresentationContext.appMain:
      case BottomNavigationBarPresentationContext.standalone:
        return const <TrBottomNavigationBarItem>[
          TrBottomNavigationBarItem(icon: TrIcons.home, label: 'Início'),
          TrBottomNavigationBarItem(icon: TrIcons.search, label: 'Busca'),
          TrBottomNavigationBarItem(icon: TrIcons.account, label: 'Perfil'),
        ];
    }
  }

  Widget _buildStage(
    TrTheme ds,
    BottomNavigationBarPresentationContext context,
  ) {
    final items = _itemsFor(context);
    final safeIndex = _index.clamp(0, items.length - 1);

    return StorybookSurfaceCard(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            height: 120,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: ds.colors.surfaceVariant,
              borderRadius: ds.borderRadius.sm,
            ),
            child: Text(
              'Conteúdo de "${items[safeIndex].label}"',
              style: ds.typography.bodyMedium.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ),
          SizedBox(height: ds.spacing.md),
          TrBottomNavigationBar(
            index: safeIndex,
            safeAreaBottom: _knob<bool>('safeAreaBottom') ?? true,
            onChange: (value) => setState(() => _index = value),
            children: items,
          ),
        ],
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<BottomNavigationBarPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: BottomNavigationBarPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), scenario),
    );
  }
}

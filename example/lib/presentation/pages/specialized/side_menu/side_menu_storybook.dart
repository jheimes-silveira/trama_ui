// ignore_for_file: deprecated_member_use

import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _sideMenuBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrSideMenu] no preview.
enum SideMenuPresentationContext {
  admin(label: 'Admin', caption: 'Menu administrativo com seções e badges.'),
  compact(label: 'Compacto', caption: 'Menu recolhido exibindo apenas ícones.'),
  standalone(label: 'Isolado', caption: 'Menu mínimo sobre superfície neutra.');

  const SideMenuPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _SideMenuQuickPreset {
  const _SideMenuQuickPreset({
    required this.title,
    required this.showToggle,
    required this.context,
  });

  final String title;
  final bool showToggle;
  final SideMenuPresentationContext context;
}

const _quickPresets = <_SideMenuQuickPreset>[
  _SideMenuQuickPreset(
    title: 'Admin',
    showToggle: true,
    context: SideMenuPresentationContext.admin,
  ),
  _SideMenuQuickPreset(
    title: 'Compacto',
    showToggle: true,
    context: SideMenuPresentationContext.compact,
  ),
  _SideMenuQuickPreset(
    title: 'Sem toggle',
    showToggle: false,
    context: SideMenuPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildSideMenuAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'showToggle',
      type: 'bool',
      description: 'Exibe o botão de alternância expandido/compacto.',
      selectedValue: VariableOption(value: true),
      builders: _sideMenuBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrSideMenu].
class SideMenuStorybookPage extends StatefulWidget {
  /// Cria uma [SideMenuStorybookPage].
  const SideMenuStorybookPage({super.key});

  @override
  Storybook<SideMenuStorybookPage> createState() =>
      _SideMenuStorybookPageState();
}

class _SideMenuStorybookPageState extends Storybook<SideMenuStorybookPage>
    with TrStorybookThemeMixin<SideMenuStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<SideMenuPresentationContext> _presentationContext =
      ValueNotifier<SideMenuPresentationContext>(
        SideMenuPresentationContext.admin,
      );

  SideMenuController? _controller;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _controller = SideMenuController()..addListener(_onChange);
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

  void _onChange() {
    if (mounted && _controller!.currentIndex != _selectedIndex) {
      setState(() => _selectedIndex = _controller!.currentIndex);
    }
  }

  @override
  void dispose() {
    _controller?.removeListener(_onChange);
    _controller?.dispose();
    _presentationContext.dispose();
    super.dispose();
  }

  T? _knob<T>(String name) => getWhereAttribut(name) as T?;

  @override
  late final List<AttributeModel> attributes = _buildSideMenuAttributes();

  @override
  String get title => 'TrSideMenu';

  @override
  String get description =>
      'Menu lateral com seções, itens com ícone/badge e toggle de modo. '
      'Componente legado — prefira TrSidebar em novos desenvolvimentos.';

  @override
  String get nameObjectInDisplay => 'TrSideMenu';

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

  void _applyQuickPreset(_SideMenuQuickPreset preset) {
    _setAttribute('showToggle', preset.showToggle);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica modos e contextos reais de menu lateral.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  List<SideMenuItem> _items(TrColors colors) {
    return <SideMenuItem>[
      TrSideMenuSectionItem(label: 'PRINCIPAL', colors: colors),
      TrSideMenuMenuItem(
        icon: TrIcons.home,
        label: 'Dashboard',
        targetIndex: 0,
        controller: _controller!,
        colors: colors,
      ),
      TrSideMenuMenuItem(
        icon: TrIcons.users,
        label: 'Clientes',
        targetIndex: 1,
        controller: _controller!,
        colors: colors,
      ),
      TrSideMenuSectionItem(label: 'DOCUMENTOS', colors: colors),
      TrSideMenuMenuItem(
        icon: TrIcons.fileText,
        label: 'Documentos',
        badge: '3',
        targetIndex: 2,
        controller: _controller!,
        colors: colors,
      ),
      TrSideMenuMenuItem(
        icon: TrIcons.calendar,
        label: 'Calendário',
        targetIndex: 3,
        controller: _controller!,
        colors: colors,
      ),
    ];
  }

  Widget _buildStage(TrTheme ds, SideMenuPresentationContext context) {
    final showToggle = _knob<bool>('showToggle') ?? true;
    return StorybookSurfaceCard(
      child: SizedBox(
        height: 360,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            TrSideMenu(
              key: ValueKey<String>('${context.name}-$showToggle'),
              controller: _controller!,
              items: _items(ds.colors),
              showToggle: showToggle,
              title: context == SideMenuPresentationContext.standalone
                  ? null
                  : Padding(
                      padding: EdgeInsets.all(ds.spacing.md),
                      child: Text(
                        'Trama Admin',
                        style: ds.typography.titleSmall,
                      ),
                    ),
            ),
            Expanded(
              child: Container(
                alignment: Alignment.center,
                child: Text(
                  'Item $_selectedIndex',
                  style: ds.typography.bodyMedium.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<SideMenuPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: SideMenuPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      maxWidth: 720,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), scenario),
    );
  }
}

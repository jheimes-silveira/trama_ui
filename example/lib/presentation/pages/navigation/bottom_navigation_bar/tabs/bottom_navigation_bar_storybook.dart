import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _bottomNavBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrBottomNavigationBar`.
final class BottomNavigationBarStorybook
    extends ComponentStorybookTab<TrBottomNavigationBar> {
  /// Cria uma [BottomNavigationBarStorybook].
  const BottomNavigationBarStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrBottomNavigationBar>> get contexts => [
    DocumentationStorybookContext<TrBottomNavigationBar>(
      id: 'mobile_shell',
      label: 'App Mobile',
      caption: 'Rodapé de navegação em tela compacta.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Center(
            child: Container(
              width: 360,
              decoration: BoxDecoration(
                border: Border.all(color: ds.colors.outlineVariant),
                borderRadius: ds.borderRadius.md,
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: EdgeInsets.all(ds.spacing.lg),
                    child: Text(
                      'Conteúdo da aba ativa',
                      style: ds.typography.bodySmall.copyWith(
                        color: ds.colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                  component,
                ],
              ),
            ),
          ),
        );
      },
    ),
    DocumentationStorybookContext<TrBottomNavigationBar>(
      id: 'tablet_width',
      label: 'Largura Expandida',
      caption: 'Distribuição dos destinos em largura maior.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: ds.colors.outlineVariant),
              borderRadius: ds.borderRadius.md,
            ),
            clipBehavior: Clip.antiAlias,
            child: component,
          ),
        );
      },
    ),
    DocumentationStorybookContext<TrBottomNavigationBar>(
      id: 'dark_card',
      label: 'Cartão Elevado',
      caption: 'Barra inserida em contêiner de pré-visualização.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Container(
            padding: EdgeInsets.all(ds.spacing.sm),
            decoration: BoxDecoration(
              color: ds.colors.surfaceVariant,
              borderRadius: ds.borderRadius.md,
            ),
            child: component,
          ),
        );
      },
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Início ativo',
      description: '4 destinos com o primeiro selecionado.',
    ),
    DocumentationStorybookScenario(
      name: 'Alertas ativo',
      description: 'Terceiro destino selecionado.',
    ),
    DocumentationStorybookScenario(
      name: 'Com item desabilitado',
      description: 'Último destino indisponível.',
    ),
    DocumentationStorybookScenario(
      name: 'Isolado',
      description: 'Inspeção direta do componente.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrBottomNavigationBar> spec,
  ) {
    return _BottomNavigationBarStorybookView(spec: spec);
  }
}

class _BottomNavigationBarStorybookView extends StatefulWidget {
  const _BottomNavigationBarStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrBottomNavigationBar> spec;

  @override
  Storybook<_BottomNavigationBarStorybookView> createState() =>
      _BottomNavigationBarStorybookViewState();
}

class _BottomNavigationBarStorybookViewState
    extends Storybook<_BottomNavigationBarStorybookView>
    with TrStorybookThemeMixin<_BottomNavigationBarStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrBottomNavigationBar>>
  _presentationContext = ValueNotifier(widget.spec.contexts.first);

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
  late final List<AttributeModel> attributes = <AttributeModel>[
    AttributeModel(
      name: 'index',
      type: 'int',
      description: 'Índice do destino selecionado (0 a 3).',
      selectedValue: VariableOption(value: 0),
      builders: _bottomNavBuildersAll,
    ),
    AttributeModel(
      name: 'disableLast',
      type: 'bool',
      description: 'Desabilita o último destino (Perfil).',
      selectedValue: VariableOption(value: false),
      builders: _bottomNavBuildersAll,
    ),
  ];

  @override
  String get title => 'TrBottomNavigationBar';

  @override
  String get description =>
      'Barra de navegação inferior com indicador animado e suporte a TrTheme.';

  @override
  String get nameObjectInDisplay => 'TrBottomNavigationBar';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() => _previewTheme = null);
  }

  void _setAttribute(String name, dynamic value) {
    final attr = attributes.firstWhere((item) => item.name == name);
    attr.selectedValue = VariableOption(value: value);
  }

  void _applyScenario(int index) {
    switch (index) {
      case 0:
        _setAttribute('index', 0);
        _setAttribute('disableLast', false);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('index', 2);
        _setAttribute('disableLast', false);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('index', 0);
        _setAttribute('disableLast', true);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('index', 0);
        _setAttribute('disableLast', false);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrBottomNavigationBar.',
      presets: <StorybookQuickPreset>[
        for (var i = 0; i < widget.spec.scenarios.length; i++)
          StorybookQuickPreset(
            label: widget.spec.scenarios[i].name,
            onTap: () => _applyScenario(i),
          ),
      ],
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    final rawIndex = _knob<int>('index') ?? 0;
    final disableLast = _knob<bool>('disableLast') ?? false;
    final selectedIndex = rawIndex.clamp(0, disableLast ? 2 : 3);

    return StorybookPreviewScaffold<
      DocumentationStorybookContext<TrBottomNavigationBar>
    >(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrBottomNavigationBar(
          index: selectedIndex,
          safeAreaBottom: false,
          onChange: (value) {
            _setAttribute('index', value);
            onUpdateAttributes(attributes);
            setState(() {});
          },
          children: [
            const TrBottomNavigationBarItem(
              icon: TrIcons.home,
              label: 'Início',
            ),
            const TrBottomNavigationBarItem(
              icon: TrIcons.search,
              label: 'Buscar',
            ),
            const TrBottomNavigationBarItem(
              icon: TrIcons.bell,
              label: 'Alertas',
            ),
            TrBottomNavigationBarItem(
              icon: TrIcons.user,
              label: 'Perfil',
              enabled: !disableLast,
            ),
          ],
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}

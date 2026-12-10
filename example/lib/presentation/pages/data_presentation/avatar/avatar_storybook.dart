import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';

const _avatarBuildersAll = <String>['', 'raw'];
const _avatarBuilderDefaultOnly = <String>[''];

/// Contextos reais de apresentação do [TrAvatar] no preview interativo.
enum AvatarPresentationContext {
  teamList(
    label: 'Equipe',
    caption: 'Representa membros de um time em uma lista de colaboradores ou menções.',
  ),
  comment(
    label: 'Comentário',
    caption:
        'Identifica o autor de um comentário ao lado do nome e do horário.',
  ),
  profileHeader(
    label: 'Perfil',
    caption: 'Cabeçalho de perfil com avatar ampliado e dados do usuário.',
  ),
  standalone(
    label: 'Isolado',
    caption:
        'Visualização focada do avatar sobre superfície neutra para inspeção.',
  );

  const AvatarPresentationContext({required this.label, required this.caption});

  final String label;
  final String caption;
}

class _AvatarQuickPreset {
  const _AvatarQuickPreset({
    required this.title,
    required this.constructorName,
    required this.size,
    required this.showInitials,
    required this.semanticsLabel,
    required this.context,
  });

  final String title;
  final String constructorName;
  final double size;
  final bool showInitials;
  final String? semanticsLabel;
  final AvatarPresentationContext context;
}

const _quickPresets = <_AvatarQuickPreset>[
  _AvatarQuickPreset(
    title: 'Iniciais (JD)',
    constructorName: '',
    size: 40,
    showInitials: true,
    semanticsLabel: 'Avatar de João Duarte',
    context: AvatarPresentationContext.teamList,
  ),
  _AvatarQuickPreset(
    title: 'Placeholder padrão',
    constructorName: '',
    size: 40,
    showInitials: false,
    semanticsLabel: 'Usuário sem foto',
    context: AvatarPresentationContext.comment,
  ),
  _AvatarQuickPreset(
    title: 'Perfil grande',
    constructorName: '',
    size: 72,
    showInitials: true,
    semanticsLabel: 'Perfil de Marina Alves',
    context: AvatarPresentationContext.profileHeader,
  ),
  _AvatarQuickPreset(
    title: 'Avatar.raw (ícone)',
    constructorName: 'raw',
    size: 48,
    showInitials: true,
    semanticsLabel: 'Conta da organização',
    context: AvatarPresentationContext.standalone,
  ),
  _AvatarQuickPreset(
    title: 'Compacto 32px',
    constructorName: '',
    size: 32,
    showInitials: true,
    semanticsLabel: null,
    context: AvatarPresentationContext.teamList,
  ),
];

List<AttributeModel> _buildAvatarAttributes() {
  return <AttributeModel>[
    AttributeModel.rangeDoubleInterval(
      name: 'size',
      description: 'Diâmetro do avatar em pixels lógicos.',
      begin: 24,
      end: 96,
      selectedValue: 40.0,
      builders: _avatarBuildersAll,
    ),
    AttributeModel(
      name: 'showInitials',
      type: 'bool',
      description: 'Exibe iniciais de fallback quando não há imagem.',
      selectedValue: VariableOption(value: true),
      builders: _avatarBuilderDefaultOnly,
    ),
    AttributeModel.string(
      name: 'semanticsLabel',
      description:
          'Rótulo acessível para leitores de tela (vazio/nulo = decorativo).',
      selectedValue: 'Avatar de João Duarte',
      canBeNull: true,
      builders: _avatarBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrAvatar].
class AvatarStorybookPage extends StatefulWidget {
  /// Cria uma [AvatarStorybookPage].
  const AvatarStorybookPage({super.key});

  @override
  Storybook<AvatarStorybookPage> createState() => _AvatarStorybookPageState();
}

class _AvatarStorybookPageState extends Storybook<AvatarStorybookPage>
    with TrStorybookThemeMixin<AvatarStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<AvatarPresentationContext> _presentationContext =
      ValueNotifier<AvatarPresentationContext>(
        AvatarPresentationContext.teamList,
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
  late final List<AttributeModel> attributes = _buildAvatarAttributes();

  @override
  String get title => 'TrAvatar';

  @override
  String get description =>
      'Representação circular de usuário ou entidade com suporte a ImageProvider, '
      'fallback de iniciais e placeholder seguro quando ambos estão ausentes.';

  @override
  String get nameObjectInDisplay => 'TrAvatar';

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
    if (value == null) {
      attr.selectedValue = VariableOption(value: null);
    } else {
      attr.selectedValue = VariableOption(value: value);
    }
  }

  void _applyQuickPreset(_AvatarQuickPreset preset) {
    selectedConstructor = preset.constructorName;
    _setAttribute('size', preset.size);
    _setAttribute('showInitials', preset.showInitials);
    _setAttribute('semanticsLabel', preset.semanticsLabel);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    final ds = TrTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          'Cenários prontos',
          style: ds.typography.titleSmall.copyWith(
            color: ds.colors.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: ds.spacing.xxs),
        Text(
          'Aplica combinações reais de tamanho, fallback e contexto de uso.',
          style: ds.typography.bodySmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
        SizedBox(height: ds.spacing.xs),
        Wrap(
          spacing: ds.spacing.xs,
          runSpacing: ds.spacing.xs,
          children: <Widget>[
            for (final preset in _quickPresets)
              _StoryOptionChip(
                label: preset.title,
                onTap: () => _applyQuickPreset(preset),
              ),
          ],
        ),
      ],
    );
  }

  TrAvatar _buildActiveAvatar(TrTheme ds) {
    final size = _knob<num>('size')?.toDouble() ?? 40.0;
    final rawSemantics = _knob<String>('semanticsLabel');
    final semanticsLabel = (rawSemantics != null && rawSemantics.isNotEmpty)
        ? rawSemantics
        : null;

    if (selectedConstructor == 'raw') {
      return TrAvatar.raw(
        size: size,
        semanticsLabel: semanticsLabel,
        child: TrIcon(
          TrIcons.buildings,
          size: size * 0.5,
          color: ds.colors.onSurface,
        ),
      );
    }

    final showInitials = _knob<bool>('showInitials') ?? true;
    return TrAvatar(
      size: size,
      fallback: showInitials ? const Text('JD') : null,
      semanticsLabel: semanticsLabel,
    );
  }

  Widget _buildFrame({
    required TrTheme ds,
    required AvatarPresentationContext context,
    required TrAvatar avatar,
  }) {
    if (context == AvatarPresentationContext.standalone) {
      return _buildSurfaceCard(ds, child: Center(child: avatar));
    }

    final Widget trailing = switch (context) {
      AvatarPresentationContext.teamList => Text(
        'Membro da equipe',
        style: ds.typography.bodySmall.copyWith(
          color: ds.colors.onSurfaceVariant,
        ),
      ),
      AvatarPresentationContext.comment => Text(
        'há 5 min',
        style: ds.typography.labelSmall.copyWith(
          color: ds.colors.onSurfaceVariant,
        ),
      ),
      AvatarPresentationContext.profileHeader => TrBadge(
        variant: TrBadgeVariant.secondary,
        child: const Text('Pro'),
      ),
      AvatarPresentationContext.standalone => const SizedBox.shrink(),
    };

    final String name = switch (context) {
      AvatarPresentationContext.teamList => 'João Duarte',
      AvatarPresentationContext.comment => 'Marina Alves',
      AvatarPresentationContext.profileHeader => 'Marina Alves',
      AvatarPresentationContext.standalone => '',
    };

    final String? subtitle = switch (context) {
      AvatarPresentationContext.teamList => 'Produto • São Paulo',
      AvatarPresentationContext.comment => 'Boa ideia, vamos priorizar!',
      AvatarPresentationContext.profileHeader => 'Design Lead • Trama',
      AvatarPresentationContext.standalone => null,
    };

    return _buildSurfaceCard(
      ds,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          avatar,
          SizedBox(width: ds.spacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: ds.typography.titleSmall.copyWith(
                    color: ds.colors.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (subtitle != null) ...<Widget>[
                  SizedBox(height: ds.spacing.xxs),
                  Text(
                    subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: ds.typography.bodySmall.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ],
            ),
          ),
          SizedBox(width: ds.spacing.sm),
          trailing,
        ],
      ),
    );
  }

  Widget _buildSurfaceCard(TrTheme ds, {required Widget child}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.sm),
      decoration: BoxDecoration(
        color: ds.colors.surface,
        borderRadius: ds.borderRadius.md,
        border: Border.all(color: ds.colors.outlineVariant),
      ),
      child: child,
    );
  }

  Widget _buildContextSelector(
    TrTheme ds,
    AvatarPresentationContext activeContext,
  ) {
    return Wrap(
      spacing: ds.spacing.xs,
      runSpacing: ds.spacing.xs,
      children: <Widget>[
        for (final scenario in AvatarPresentationContext.values)
          GestureDetector(
            onTap: () => _presentationContext.value = scenario,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              padding: EdgeInsets.symmetric(
                horizontal: ds.spacing.sm,
                vertical: ds.spacing.xxs + 2,
              ),
              decoration: BoxDecoration(
                color: activeContext == scenario
                    ? ds.colors.primaryContainer
                    : ds.colors.surface,
                borderRadius: ds.borderRadius.sm,
                border: Border.all(
                  color: activeContext == scenario
                      ? ds.colors.primary
                      : ds.colors.outlineVariant,
                ),
              ),
              child: Text(
                scenario.label,
                style: ds.typography.labelSmall.copyWith(
                  color: activeContext == scenario
                      ? ds.colors.onPrimaryContainer
                      : ds.colors.onSurfaceVariant,
                  fontWeight: activeContext == scenario
                      ? FontWeight.w600
                      : FontWeight.w500,
                ),
              ),
            ),
          ),
      ],
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    final effectiveTheme = _previewTheme ?? Theme.of(context);

    return Theme(
      data: effectiveTheme,
      child: Builder(
        builder: (previewContext) {
          final ds = TrTheme.of(previewContext);

          return Scaffold(
            backgroundColor: ds.colors.background,
            body: ValueListenableBuilder<AvatarPresentationContext>(
              valueListenable: _presentationContext,
              builder: (context, scenario, _) {
                final avatar = _buildActiveAvatar(ds);

                return Center(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(ds.spacing.md),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 440),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          _buildContextSelector(ds, scenario),
                          SizedBox(height: ds.spacing.sm),
                          _buildFrame(
                            ds: ds,
                            context: scenario,
                            avatar: avatar,
                          ),
                          SizedBox(height: ds.spacing.xs),
                          Text(
                            scenario.caption,
                            style: ds.typography.bodySmall.copyWith(
                              color: ds.colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  @override
  String updatePreviewCode(
    List<AttributeModel> attributes, {
    int level = 1,
    String? newNameClass,
    required String selectedConstructor,
  }) {
    super.updatePreviewCode(
      attributes,
      level: level,
      newNameClass: newNameClass,
      selectedConstructor: selectedConstructor,
    );
    final size = _knob<num>('size')?.toDouble() ?? 40.0;
    final showInitials = _knob<bool>('showInitials') ?? true;
    final semantics = _knob<String>('semanticsLabel');
    final isRaw = selectedConstructor == 'raw';

    final lines = <String>[
      isRaw ? 'TrAvatar.raw(' : 'TrAvatar(',
      if (size != 40.0) '  size: ${size.toStringAsFixed(0)},',
      if (isRaw) "  child: const Icon(Icons.business),",
      if (!isRaw && showInitials) "  fallback: const Text('JD'),",
      if (semantics != null && semantics.isNotEmpty)
        "  semanticsLabel: '$semantics',",
      ')',
    ];
    return lines.join('\n');
  }
}

class _StoryOptionChip extends StatelessWidget {
  const _StoryOptionChip({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = StorybookThemeScope.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: theme.chipUnselectedBackgroundColor,
          borderRadius: theme.chipBorderRadius,
          border: Border.all(
            color: theme.chipBorderColor,
            width: theme.chipBorderWidth,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: theme.chipUnselectedTextColor,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

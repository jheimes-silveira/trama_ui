import 'package:trama_ui/trama_ui.dart';
import 'package:flutter/material.dart';

/// Faixa de categorias em árvore: nível raiz em orbs; níveis inferiores em
/// chips com expansão animada conforme o caminho de seleção interno.
///
/// [onSelectionChanged] recebe o caminho (raiz → folha) e o nó folha; com
/// caminho vazio, [leaf] é `null` (nenhuma categoria selecionada).
class TrCategories extends StatefulWidget {
  const TrCategories({
    required this.items,
    super.key,
    this.initialSelectionPath = const [],
    this.onSelectionChanged,
    this.padding,
    this.separatorWidth,
    this.enableSubCategories = true,
  });

  final List<TrCategoryModelView> items;

  /// Caminho inicial de índices; `[]` = nenhuma seleção na raiz.
  final List<int> initialSelectionPath;

  final void Function(List<int> path, TrCategoryModelView? leaf)?
  onSelectionChanged;

  final EdgeInsetsGeometry? padding;

  final double? separatorWidth;

  final bool enableSubCategories;

  @override
  State<TrCategories> createState() => _DSCategoriesState();
}

class _DSCategoriesState extends State<TrCategories> {
  static const double _rootRowHeight = 136;

  late List<int> _path;

  @override
  void initState() {
    super.initState();
    _path = _normalizeInitialPath(widget.initialSelectionPath);
  }

  @override
  void didUpdateWidget(TrCategories oldWidget) {
    super.didUpdateWidget(oldWidget);
    final rootsChanged =
        _rootIdsSignature(oldWidget.items) != _rootIdsSignature(widget.items);
    final initialChanged = !_listEquals(
      oldWidget.initialSelectionPath,
      widget.initialSelectionPath,
    );
    if (rootsChanged || initialChanged) {
      setState(
        () => _path = _normalizeInitialPath(widget.initialSelectionPath),
      );
    } else {
      final next = _clampPath(_path);
      if (!_listEquals(next, _path)) {
        setState(() => _path = next);
      }
    }
  }

  String _rootIdsSignature(List<TrCategoryModelView> list) {
    return list.map((e) => e.id).join('\u001e');
  }

  bool _listEquals(List<int> a, List<int> b) {
    if (a.length != b.length) {
      return false;
    }
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) {
        return false;
      }
    }
    return true;
  }

  List<int> _normalizeInitialPath(List<int> raw) {
    if (widget.items.isEmpty) {
      return [];
    }
    if (raw.isEmpty) {
      return [];
    }
    final out = <int>[];
    var list = widget.items;
    for (final i in raw) {
      if (i < 0 || i >= list.length) {
        break;
      }
      out.add(i);
      list = list[i].items;
    }
    return out;
  }

  List<int> _clampPath(List<int> path) {
    if (widget.items.isEmpty) {
      return [];
    }
    final out = <int>[];
    var list = widget.items;
    for (final i in path) {
      if (i < 0 || i >= list.length) {
        break;
      }
      out.add(i);
      list = list[i].items;
    }
    return out;
  }

  TrCategoryModelView? _nodeAt(List<int> prefix) {
    if (prefix.isEmpty) {
      return null;
    }
    var list = widget.items;
    TrCategoryModelView? node;
    for (final i in prefix) {
      if (i < 0 || i >= list.length) {
        return null;
      }
      node = list[i];
      list = node.items;
    }
    return node;
  }

  TrCategoryModelView? _leafAt(List<int> path) {
    if (path.isEmpty) {
      return null;
    }
    return _nodeAt(path);
  }

  void _emitSelection() {
    final path = List<int>.from(_path);
    final leaf = _leafAt(_path);
    widget.onSelectionChanged?.call(path, leaf);
  }

  void _onSelectRoot(int index) {
    if (index < 0 || index >= widget.items.length) {
      return;
    }
    if (_path.isNotEmpty && _path[0] == index) {
      setState(() => _path = []);
      _emitSelection();
      return;
    }
    setState(() => _path = [index]);
    _emitSelection();
  }

  void _onSelectSubLevel(int subRowIndex, int chipIndex) {
    final prefixLen = subRowIndex + 1;
    if (_path.length < prefixLen) {
      return;
    }
    final parentPrefix = _path.sublist(0, prefixLen);
    final parent = _nodeAt(parentPrefix);
    final children = parent?.items ?? [];
    if (chipIndex < 0 || chipIndex >= children.length) {
      return;
    }
    if (_path.length > subRowIndex + 1 && _path[subRowIndex + 1] == chipIndex) {
      setState(() => _path = _path.sublist(0, prefixLen));
      _emitSelection();
      return;
    }
    setState(() {
      _path = [..._path.sublist(0, prefixLen), chipIndex];
    });
    _emitSelection();
  }

  bool _subRowVisible(int subRowIndex) {
    if (_path.length <= subRowIndex) {
      return false;
    }
    final prefix = _path.sublist(0, subRowIndex + 1);
    final node = _nodeAt(prefix);
    return node != null && node.items.isNotEmpty;
  }

  List<TrCategoryModelView> _subRowChildren(int subRowIndex) {
    final prefix = _path.sublist(0, subRowIndex + 1);
    return _nodeAt(prefix)?.items ?? const [];
  }

  int? _selectedChipIndexForSubRow(int subRowIndex) {
    if (_path.length <= subRowIndex + 1) {
      return null;
    }
    return _path[subRowIndex + 1];
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    if (widget.items.isEmpty) {
      return const SizedBox.shrink();
    }

    var visibleSubRows = 0;
    for (var r = 0; r < _path.length; r++) {
      if (_subRowVisible(r)) {
        visibleSubRows++;
      } else {
        break;
      }
    }

    final padding =
        widget.padding ?? EdgeInsets.symmetric(horizontal: ds.spacing.md);
    final separatorWidth = widget.separatorWidth ?? ds.spacing.sm;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: _rootRowHeight,
          child: ListView.separated(
            padding: padding,
            scrollDirection: Axis.horizontal,
            itemCount: widget.items.length,
            separatorBuilder: (_, _) => SizedBox(width: separatorWidth),
            itemBuilder: (context, index) {
              final item = widget.items[index];
              final selected = _path.isNotEmpty && index == _path[0];
              return _DSCategoryOrb(
                model: item,
                selected: selected,
                onTap: () => _onSelectRoot(index),
              );
            },
          ),
        ),
        if (widget.enableSubCategories)
          for (var r = 0; r < visibleSubRows; r++)
            _AnimatedSubChipRow(
              visible: _subRowVisible(r),
              padding: padding,
              childrenModels: _subRowChildren(r),
              selectedIndex: _selectedChipIndexForSubRow(r),
              onSelect: (chipIndex) => _onSelectSubLevel(r, chipIndex),
            ),
      ],
    );
  }
}

class _AnimatedSubChipRow extends StatelessWidget {
  const _AnimatedSubChipRow({
    required this.visible,
    required this.padding,
    required this.childrenModels,
    required this.selectedIndex,
    required this.onSelect,
  });

  static const Duration _expandDuration = Duration(milliseconds: 300);

  final bool visible;
  final EdgeInsetsGeometry padding;
  final List<TrCategoryModelView> childrenModels;
  final int? selectedIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final expanded = visible && childrenModels.isNotEmpty;

    return AnimatedSize(
      duration: _expandDuration,
      curve: Curves.easeInOutCubic,
      alignment: Alignment.topCenter,
      child: expanded
          ? Padding(
              padding: EdgeInsets.only(
                top: ds.spacing.sm,
                left: ds.spacing.md,
                right: ds.spacing.md,
              ),
              child: TweenAnimationBuilder<double>(
                key: ValueKey(childrenModels.map((e) => e.id).join('\u001e')),
                tween: Tween(begin: 0, end: 1),
                duration: _expandDuration,
                curve: Curves.easeOutCubic,
                builder: (context, t, child) {
                  return Opacity(
                    opacity: t,
                    child: Transform.translate(
                      offset: Offset(0, (1 - t) * -6),
                      child: child,
                    ),
                  );
                },
                child: Wrap(
                  children: [
                    for (var i = 0; i < childrenModels.length; i++) ...[
                      if (i > 0) SizedBox(width: ds.spacing.xs),
                      _CategorySubChip(
                        model: childrenModels[i],
                        selected: selectedIndex == i,
                        onTap: () => onSelect(i),
                      ),
                    ],
                  ],
                ),
              ),
            )
          : const SizedBox(width: double.infinity),
    );
  }
}

class _CategorySubChip extends StatelessWidget {
  const _CategorySubChip({
    required this.model,
    required this.selected,
    required this.onTap,
  });

  final TrCategoryModelView model;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return ActionChip(
      label: Text(model.label),
      onPressed: onTap,
      side: BorderSide(
        color: selected ? ds.colors.primary : ds.colors.outlineVariant,
        width: selected ? 1.5 : 1,
      ),
      backgroundColor: selected
          ? ds.colors.primaryContainer.withValues(alpha: 0.55)
          : ds.colors.surfaceContainerHighest.withValues(alpha: 0.65),
      labelStyle: ds.typography.labelLarge.copyWith(
        fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
        color: selected ? ds.colors.onPrimaryContainer : ds.colors.onSurface,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: ds.spacing.xs,
        vertical: ds.spacing.xxs,
      ),
    );
  }
}

class _DSCategoryOrb extends StatelessWidget {
  const _DSCategoryOrb({
    required this.model,
    required this.selected,
    required this.onTap,
  });

  final TrCategoryModelView model;
  final bool selected;
  final VoidCallback onTap;

  static const double _outerSize = 73;
  static const double _innerRadius = 31;
  static const double _ringStroke = 1.5;
  static const double _ringGap = 2;
  static const double _columnWidth = 94;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    final labelStyle = ds.typography.labelLarge.copyWith(
      fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
      color: selected ? ds.colors.onSurface : ds.colors.onSurfaceVariant,
    );

    const innerDiameter = _innerRadius * 2;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: _columnWidth,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: _outerSize,
              width: _outerSize,
              child: Center(
                child: selected
                    ? _SelectedRingOrb(
                        innerRadius: _innerRadius,
                        ringStroke: _ringStroke,
                        ringGap: _ringGap,
                        ringColor: ds.colors.primary,
                        fillColor: ds.colors.onSurface,
                        child: _OrbCategoryImage(
                          imageUrl: model.imageUrl,
                          diameter: innerDiameter,
                        ),
                      )
                    : DecoratedBox(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: ds.colors.surfaceContainerHighest,
                          border: Border.all(
                            color: ds.colors.outlineVariant,
                          ),
                        ),
                        child: ClipOval(
                          child: SizedBox(
                            width: innerDiameter,
                            height: innerDiameter,
                            child: _OrbCategoryImage(
                              imageUrl: model.imageUrl,
                              diameter: innerDiameter,
                            ),
                          ),
                        ),
                      ),
              ),
            ),
            SizedBox(height: ds.spacing.xs),
            Text(
              model.label,
              style: labelStyle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _SelectedRingOrb extends StatelessWidget {
  const _SelectedRingOrb({
    required this.innerRadius,
    required this.ringStroke,
    required this.ringGap,
    required this.ringColor,
    required this.fillColor,
    required this.child,
  });

  final double innerRadius;
  final double ringStroke;
  final double ringGap;
  final Color ringColor;
  final Color fillColor;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final innerDiameter = innerRadius * 2;
    return Container(
      width: innerDiameter + 2 * (ringGap + ringStroke),
      height: innerDiameter + 2 * (ringGap + ringStroke),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: ringColor, width: ringStroke),
      ),
      padding: EdgeInsets.all(ringGap),
      child: ClipOval(
        child: ColoredBox(
          color: fillColor,
          child: SizedBox(
            width: innerDiameter,
            height: innerDiameter,
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Mesmo *empty state* e fade de rede que
/// [TrFadingNetworkProductImage] no grid de produto.
class _OrbCategoryImage extends StatelessWidget {
  const _OrbCategoryImage({
    required this.imageUrl,
    required this.diameter,
  });

  final String imageUrl;
  final double diameter;

  @override
  Widget build(BuildContext context) {
    final trimmed = imageUrl.trim();
    if (trimmed.isEmpty) {
      return TrProductImageEmpty(
        width: diameter,
        height: diameter,
      );
    }

    return TrFadingNetworkProductImage(
      key: ValueKey<String>(trimmed),
      imageUrl: trimmed,
      width: diameter,
      height: diameter,
      fit: BoxFit.cover,
    );
  }
}

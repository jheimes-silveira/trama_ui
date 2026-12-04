import 'dart:ui';

import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:flutter/material.dart';

enum TrBottomNavigationBarType {
  fixed,
  shifting;

  BottomNavigationBarType toFlutter() {
    return switch (this) {
      TrBottomNavigationBarType.fixed => BottomNavigationBarType.fixed,
      TrBottomNavigationBarType.shifting => BottomNavigationBarType.shifting,
    };
  }
}

class TrBottomNavigationBarItem {
  const TrBottomNavigationBarItem({
    required this.icon,
    required this.label,
    this.activeIcon,
    this.tooltip,
    this.backgroundColor,
  });

  final Widget icon;
  final String label;
  final Widget? activeIcon;
  final String? tooltip;
  final Color? backgroundColor;
}

class TrBottomNavigationBar extends StatelessWidget {
  const TrBottomNavigationBar({
    required this.items,
    required this.currentIndex,
    required this.onTap,
    super.key,
    this.type = TrBottomNavigationBarType.fixed,
    this.showSelectedLabels = true,
    this.showUnselectedLabels = true,
  });

  final List<TrBottomNavigationBarItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final TrBottomNavigationBarType type;
  final bool showSelectedLabels;
  final bool showUnselectedLabels;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: Colors.transparent,
        boxShadow: [
          BoxShadow(
            color: ds.colors.onSurface.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.vertical(
          top: ds.borderRadius.lg.topLeft,
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: ColoredBox(
            color: ds.colors.surface.withValues(alpha: 0.85),
            child: SafeArea(
              top: false,
              child: Theme(
                data: Theme.of(context).copyWith(
                  splashColor: ds.colors.splashColor,
                  highlightColor: ds.colors.highlightColor,
                ),
                child: BottomNavigationBar(
                  type: type.toFlutter(),
                  items: items
                      .map(
                        (item) => BottomNavigationBarItem(
                          icon: Padding(
                            padding: EdgeInsets.only(bottom: ds.spacing.xs),
                            child: item.icon,
                          ),
                          label: item.label,
                          activeIcon: Padding(
                            padding: EdgeInsets.only(bottom: ds.spacing.xs),
                            child: item.activeIcon ?? item.icon,
                          ),
                          tooltip: item.tooltip,
                          backgroundColor: item.backgroundColor,
                        ),
                      )
                      .toList(growable: false),
                  currentIndex: currentIndex,
                  onTap: onTap,
                  showSelectedLabels: showSelectedLabels,
                  showUnselectedLabels: showUnselectedLabels,
                  selectedItemColor: ds.colors.primary,
                  unselectedItemColor: ds.colors.onSurfaceVariant,
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  selectedLabelStyle: ds.typography.labelSmall.copyWith(
                    fontWeight: FontWeight.w600,
                    color: ds.colors.primary,
                  ),
                  unselectedLabelStyle: ds.typography.labelSmall.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

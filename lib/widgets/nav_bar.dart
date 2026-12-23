import 'dart:ui';
import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/responsive.dart';

class NavDestination {
  const NavDestination({required this.id, required this.label});
  final String id;
  final String label;
}

/// Minimal floating glassmorphic navigation bar with crisp scroll indicator.
class PortfolioNavBar extends StatelessWidget {
  const PortfolioNavBar({
    super.key,
    required this.destinations,
    required this.activeSectionId,
    required this.scrollProgress,
    required this.onNavigate,
    required this.onToggleTheme,
    required this.onOpenDrawer,
  });

  final List<NavDestination> destinations;
  final String activeSectionId;
  final double scrollProgress;
  final ValueChanged<String> onNavigate;
  final VoidCallback onToggleTheme;
  final VoidCallback onOpenDrawer;

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          decoration: BoxDecoration(
            color: context.bgColor.withValues(alpha: 0.84),
            border: Border(bottom: BorderSide(color: context.borderColor)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: ConstrainedBox(
                  constraints:
                      const BoxConstraints(maxWidth: Responsive.maxContentWidth),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: Responsive.horizontalPadding(context),
                      vertical: 14,
                    ),
                    child: Row(
                      children: [
                        // Minimal brand wordmark
                        MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: InkWell(
                            onTap: () => onNavigate('hero'),
                            borderRadius: BorderRadius.circular(8),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 9,
                                  height: 9,
                                  decoration: BoxDecoration(
                                    color: context.colors.primary,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  'KHURRAM.DEV',
                                  style: AppTheme.mono(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 1.1,
                                    color: context.primaryText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const Spacer(),
                        if (isDesktop) ...[
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 4),
                            decoration: BoxDecoration(
                              color: context.surfaceColor,
                              borderRadius: BorderRadius.circular(100),
                              border: Border.all(color: context.borderColor),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: destinations.map((item) {
                                final isActive = item.id == activeSectionId;
                                return _PillNavItem(
                                  label: item.label,
                                  isActive: isActive,
                                  onTap: () => onNavigate(item.id),
                                );
                              }).toList(),
                            ),
                          ),
                          const Spacer(),
                        ],
                        // Theme switch
                        MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: InkWell(
                            onTap: onToggleTheme,
                            borderRadius: BorderRadius.circular(100),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: context.surfaceColor,
                                borderRadius: BorderRadius.circular(100),
                                border: Border.all(color: context.borderColor),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    context.isDark
                                        ? Icons.wb_sunny_outlined
                                        : Icons.nightlight_outlined,
                                    size: 15,
                                    color: context.primaryText,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    context.isDark ? 'Light' : 'Dark',
                                    style: AppTheme.mono(
                                      fontSize: 11.5,
                                      color: context.primaryText,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        if (!isDesktop) ...[
                          const SizedBox(width: 8),
                          IconButton(
                            onPressed: onOpenDrawer,
                            icon: Icon(
                              Icons.menu_rounded,
                              color: context.primaryText,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: scrollProgress.clamp(0.0, 1.0),
                  child: Container(
                    height: 1.5,
                    color: context.colors.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PillNavItem extends StatefulWidget {
  const _PillNavItem({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  State<_PillNavItem> createState() => _PillNavItemState();
}

class _PillNavItemState extends State<_PillNavItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 7),
          decoration: BoxDecoration(
            color: widget.isActive
                ? context.colors.primary
                : Colors.transparent,
            borderRadius: BorderRadius.circular(100),
          ),
          child: Text(
            widget.label,
            style: context.texts.bodyMedium?.copyWith(
              fontSize: 13,
              fontWeight: widget.isActive ? FontWeight.w700 : FontWeight.w500,
              color: widget.isActive
                  ? context.colors.onPrimary
                  : (_hovered ? context.primaryText : context.secondaryText),
            ),
          ),
        ),
      ),
    );
  }
}

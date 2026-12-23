import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/responsive.dart';

/// Editorial numbered section header (e.g. "02 / CAPABILITIES").
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.index,
    required this.eyebrow,
    required this.title,
    this.subtitle,
  });

  final String index;
  final String eyebrow;
  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              index,
              style: AppTheme.mono(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: context.colors.primary,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Container(
                width: 22,
                height: 1,
                color: context.borderColor,
              ),
            ),
            Text(
              eyebrow.toUpperCase(),
              style: AppTheme.mono(
                fontSize: 11.5,
                letterSpacing: 1.4,
                color: context.secondaryText,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text(
          title,
          style: isMobile
              ? context.texts.headlineMedium
              : context.texts.displayMedium,
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Text(
              subtitle!,
              style: context.texts.bodyLarge,
            ),
          ),
        ],
      ],
    );
  }
}

/// Refined Bento / editorial card with hairline border and crisp hover response.
class BentoCard extends StatefulWidget {
  const BentoCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(24),
    this.borderRadius = 20,
    this.highlightBorder = false,
    this.backgroundColor,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final bool highlightBorder;
  final Color? backgroundColor;

  @override
  State<BentoCard> createState() => _BentoCardState();
}

class _BentoCardState extends State<BentoCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final borderColor = _hovered
        ? context.colors.primary.withValues(alpha: 0.55)
        : (widget.highlightBorder
            ? context.colors.primary.withValues(alpha: 0.3)
            : context.borderColor);

    return MouseRegion(
      cursor:
          widget.onTap != null ? SystemMouseCursors.click : MouseCursor.defer,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          transform: Matrix4.translationValues(0, _hovered ? -3 : 0, 0),
          padding: widget.padding,
          decoration: BoxDecoration(
            color: widget.backgroundColor ??
                (_hovered ? context.elevatedSurface : context.surfaceColor),
            borderRadius: BorderRadius.circular(widget.borderRadius),
            border: Border.all(color: borderColor, width: 1),
          ),
          child: widget.child,
        ),
      ),
    );
  }
}

/// Minimalist pill tag with subtle hover interactivity.
class MonoTag extends StatefulWidget {
  const MonoTag({
    super.key,
    required this.label,
    this.accent = false,
  });

  final String label;
  final bool accent;

  @override
  State<MonoTag> createState() => _MonoTagState();
}

class _MonoTagState extends State<MonoTag> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final active = widget.accent || _hovered;
    return MouseRegion(
      cursor: SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
        decoration: BoxDecoration(
          color: active
              ? context.colors.primary.withValues(alpha: 0.12)
              : context.elevatedSurface,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: active
                ? context.colors.primary.withValues(alpha: 0.42)
                : context.borderColor,
          ),
        ),
        child: Text(
          widget.label,
          style: AppTheme.mono(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: active ? context.colors.primary : context.secondaryText,
          ),
        ),
      ),
    );
  }
}

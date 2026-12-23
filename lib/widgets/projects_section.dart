import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/link_helper.dart';
import '../core/utils/responsive.dart';
import '../data/portfolio_data.dart';
import '../models/portfolio_models.dart';
import 'section_header.dart';

/// Projects Section featuring:
/// 1) 4 Flagship Visual Cards with real App Store / Play Store icons & screenshots
/// 2) Complete Filterable Archive Table of all 16 projects with real app icons
class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key});

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  ProjectCategory _category = ProjectCategory.all;

  static const _spotlightIds = [
    'ibookpos',
    'uow-pulse',
    'elemed',
    'impact-reporting',
  ];

  List<ProjectItem> get _spotlights => _spotlightIds
      .map((id) => PortfolioData.projects.firstWhere((p) => p.id == id))
      .toList();

  List<ProjectItem> get _filtered => _category == ProjectCategory.all
      ? PortfolioData.projects
      : PortfolioData.projects.where((p) => p.category == _category).toList();

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            index: '03',
            eyebrow: 'Flagship Case Studies',
            title: 'Production Systems & Live Apps.',
            subtitle:
                'Four core systems highlighting offline-first POS architecture, '
                'hardware printing, real-time telehealth, and live campus commerce. '
                'Click any project to inspect architecture & highlights.',
          ),
          const SizedBox(height: 36),

          // ── 2x2 Flagship Visual Grid ───────────────────────────────────────
          LayoutBuilder(
            builder: (context, constraints) {
              final cols = constraints.maxWidth >= 780 ? 2 : 1;
              const gap = 18.0;
              final cardWidth =
                  (constraints.maxWidth - (gap * (cols - 1))) / cols;

              return Wrap(
                spacing: gap,
                runSpacing: gap,
                children: List.generate(_spotlights.length, (i) {
                  final project = _spotlights[i];
                  return SizedBox(
                    width: cardWidth,
                    child: _SpotlightCard(
                      project: project,
                      onTap: () => _openDetailModal(context, project),
                    ),
                  );
                }),
              );
            },
          ),

          const SizedBox(height: 56),

          // ── Complete Archive Header + Filter Pills ─────────────────────────
          Text(
            'COMPLETE ARCHIVE',
            style: AppTheme.mono(
              fontSize: 11.5,
              letterSpacing: 1.3,
              color: context.colors.primary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'All ${PortfolioData.projects.length} Projects',
            style: context.texts.headlineMedium,
          ),
          const SizedBox(height: 6),
          Text(
            'Enterprise desktop POS systems are private client deployments; older client mobile apps may vary by regional store availability.',
            style: context.texts.bodyMedium?.copyWith(
              fontSize: 13,
              color: context.mutedText,
            ),
          ),
          const SizedBox(height: 16),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: ProjectCategory.values.map((cat) {
              final active = cat == _category;
              final count = cat == ProjectCategory.all
                  ? PortfolioData.projects.length
                  : PortfolioData.projects
                      .where((p) => p.category == cat)
                      .length;

              return MouseRegion(
                cursor: SystemMouseCursors.click,
                child: InkWell(
                  onTap: () => setState(() => _category = cat),
                  borderRadius: BorderRadius.circular(100),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: active
                          ? context.colors.primary
                          : context.surfaceColor,
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(
                        color: active
                            ? context.colors.primary
                            : context.borderColor,
                      ),
                    ),
                    child: Text(
                      '${cat.label} ($count)',
                      style: AppTheme.mono(
                        fontSize: 11.5,
                        fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                        color: active
                            ? context.colors.onPrimary
                            : context.secondaryText,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),

          // ── Editorial Archive Table with Real App Icons ────────────────────
          Container(
            decoration: BoxDecoration(
              color: context.surfaceColor,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: context.borderColor),
            ),
            child: Column(
              children: List.generate(_filtered.length, (index) {
                final project = _filtered[index];
                return _ArchiveRow(
                  project: project,
                  isLast: index == _filtered.length - 1,
                  onTap: () => _openDetailModal(context, project),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  void _openDetailModal(BuildContext context, ProjectItem project) {
    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: ctx.surfaceColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: ctx.borderColor),
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 660),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    _AppIconBadge(project: project, size: 52),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${project.company.toUpperCase()} • ${project.platforms.join(" / ").toUpperCase()}',
                            style: AppTheme.mono(
                              fontSize: 11,
                              color: ctx.colors.primary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(project.title, style: ctx.texts.headlineMedium),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(ctx).pop(),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Visual previews (clickable to open crisp full-screen lightbox)
                if (project.previewAsset != null) ...[
                  _ZoomableImageTile(
                    assetPath: project.previewAsset!,
                    fit: BoxFit.cover,
                    onTap: () => _openImageGallery(
                      ctx,
                      images: [project.previewAsset!],
                      initialIndex: 0,
                      title: project.title,
                    ),
                  ),
                  const SizedBox(height: 18),
                ] else if (project.screenshots.isNotEmpty) ...[
                  SizedBox(
                    height: 290,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: project.screenshots.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                      itemBuilder: (_, idx) => _ZoomableImageTile(
                        assetPath: project.screenshots[idx],
                        fit: BoxFit.contain,
                        onTap: () => _openImageGallery(
                          ctx,
                          images: project.screenshots,
                          initialIndex: idx,
                          title: project.title,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Click any screenshot to inspect full-size',
                    style: AppTheme.mono(
                      fontSize: 11,
                      color: ctx.mutedText,
                    ),
                  ),
                  const SizedBox(height: 14),
                ],

                Text(project.description, style: ctx.texts.bodyLarge),
                const SizedBox(height: 20),
                Text(
                  'ENGINEERING HIGHLIGHTS',
                  style: AppTheme.mono(
                    fontSize: 11,
                    letterSpacing: 1.1,
                    color: ctx.mutedText,
                  ),
                ),
                const SizedBox(height: 10),
                ...project.highlights.map(
                  (h) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 7),
                          child: Container(
                            width: 5,
                            height: 5,
                            decoration: BoxDecoration(
                              color: ctx.colors.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            h,
                            style: ctx.texts.bodyMedium?.copyWith(
                              color: ctx.primaryText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children:
                      project.techStack.map((t) => MonoTag(label: t)).toList(),
                ),
                if (project.playStoreUrl != null ||
                    project.appStoreUrl != null ||
                    project.githubUrl != null) ...[
                  const SizedBox(height: 22),
                  Divider(color: ctx.borderColor),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      if (project.playStoreUrl != null)
                        _LinkChipButton(
                          icon: FontAwesomeIcons.googlePlay,
                          label: 'Google Play',
                          onTap: () =>
                              LinkHelper.openUrl(ctx, project.playStoreUrl!),
                        ),
                      if (project.appStoreUrl != null)
                        _LinkChipButton(
                          icon: FontAwesomeIcons.appStoreIos,
                          label: 'App Store',
                          onTap: () =>
                              LinkHelper.openUrl(ctx, project.appStoreUrl!),
                        ),
                      if (project.githubUrl != null)
                        _LinkChipButton(
                          icon: FontAwesomeIcons.github,
                          label: 'GitHub Repo',
                          onTap: () =>
                              LinkHelper.openUrl(ctx, project.githubUrl!),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Renders the official App Store / Play Store icon when available,
/// or a clean fallback icon badge for desktop / open-source repos.
class _AppIconBadge extends StatelessWidget {
  const _AppIconBadge({required this.project, this.size = 44});

  final ProjectItem project;
  final double size;

  @override
  Widget build(BuildContext context) {
    if (project.iconAsset != null) {
      return Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(size * 0.24),
          border: Border.all(color: context.borderColor),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(size * 0.24 - 1),
          child: Image.asset(
            project.iconAsset!,
            fit: BoxFit.cover,
            filterQuality: FilterQuality.high,
          ),
        ),
      );
    }

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: context.colors.primary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(size * 0.24),
        border: Border.all(
          color: context.colors.primary.withValues(alpha: 0.3),
        ),
      ),
      child: Icon(
        project.icon,
        size: size * 0.5,
        color: context.colors.primary,
      ),
    );
  }
}

class _SpotlightCard extends StatelessWidget {
  const _SpotlightCard({
    required this.project,
    required this.onTap,
  });

  final ProjectItem project;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return BentoCard(
      onTap: onTap,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with real App Icon + Title + Arrow
          Row(
            children: [
              _AppIconBadge(project: project, size: 46),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      project.title,
                      style: context.texts.titleLarge,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${project.company} • ${project.platforms.join(" / ")}',
                      style: AppTheme.mono(
                        fontSize: 11,
                        color: context.colors.primary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_outward_rounded,
                size: 18,
                color: context.secondaryText,
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Real Screenshot Showcase Stage (high-quality + clickable lightbox)
          if (project.previewAsset != null)
            SizedBox(
              height: 240,
              width: double.infinity,
              child: _ZoomableImageTile(
                assetPath: project.previewAsset!,
                fit: BoxFit.cover,
                alignment: Alignment.topLeft,
                onTap: () => _openImageGallery(
                  context,
                  images: [project.previewAsset!],
                  initialIndex: 0,
                  title: project.title,
                ),
              ),
            )
          else if (project.screenshots.isNotEmpty)
            Container(
              height: 240,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: context.bgColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: context.borderColor),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var i = 0; i < project.screenshots.length; i++) ...[
                    Expanded(
                      child: _ZoomableImageTile(
                        assetPath: project.screenshots[i],
                        fit: BoxFit.contain,
                        showBorder: false,
                        onTap: () => _openImageGallery(
                          context,
                          images: project.screenshots,
                          initialIndex: i,
                          title: project.title,
                        ),
                      ),
                    ),
                    if (i < project.screenshots.length - 1)
                      const SizedBox(width: 10),
                  ],
                ],
              ),
            )
          else if (project.id == 'elemed')
            Container(
              height: 240,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: context.borderColor),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/apps/elemed_wordmark.png',
                    height: 68,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 18),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 8,
                    runSpacing: 8,
                    children: const [
                      _ElemedPill(
                        icon: Icons.person_outline_rounded,
                        label: 'Patient',
                      ),
                      _ElemedPill(
                        icon: Icons.medical_services_outlined,
                        label: 'Doctor',
                      ),
                      _ElemedPill(
                        icon: Icons.headset_mic_outlined,
                        label: 'Dispatcher',
                      ),
                      _ElemedPill(
                        icon: Icons.local_shipping_outlined,
                        label: 'Driver',
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'ZegoCloud HD Video  •  Live Ambulance GPS  •  Stripe  •  OneSignal',
                    textAlign: TextAlign.center,
                    style: AppTheme.mono(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF1E3A8A),
                    ),
                  ),
                ],
              ),
            ),

          const SizedBox(height: 16),
          Text(
            project.tagline,
            style: context.texts.titleMedium,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 6),
          Text(
            project.description,
            style: context.texts.bodyMedium,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 16),

          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: project.techStack
                .take(4)
                .map((t) => MonoTag(label: t))
                .toList(),
          ),

          if (project.playStoreUrl != null ||
              project.appStoreUrl != null ||
              project.githubUrl != null) ...[
            const SizedBox(height: 16),
            Divider(color: context.borderColor, height: 1),
            const SizedBox(height: 12),
            Wrap(
              spacing: 14,
              runSpacing: 8,
              children: [
                if (project.playStoreUrl != null)
                  _InlineStoreLink(
                    icon: FontAwesomeIcons.googlePlay,
                    label: 'Play Store',
                    onTap: () =>
                        LinkHelper.openUrl(context, project.playStoreUrl!),
                  ),
                if (project.appStoreUrl != null)
                  _InlineStoreLink(
                    icon: FontAwesomeIcons.appStoreIos,
                    label: 'App Store',
                    onTap: () =>
                        LinkHelper.openUrl(context, project.appStoreUrl!),
                  ),
                if (project.githubUrl != null)
                  _InlineStoreLink(
                    icon: FontAwesomeIcons.github,
                    label: 'GitHub',
                    onTap: () =>
                        LinkHelper.openUrl(context, project.githubUrl!),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _ArchiveRow extends StatefulWidget {
  const _ArchiveRow({
    required this.project,
    required this.isLast,
    required this.onTap,
  });

  final ProjectItem project;
  final bool isLast;
  final VoidCallback onTap;

  @override
  State<_ArchiveRow> createState() => _ArchiveRowState();
}

class _ArchiveRowState extends State<_ArchiveRow> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 16 : 22,
            vertical: 14,
          ),
          decoration: BoxDecoration(
            color: _hovered ? context.elevatedSurface : Colors.transparent,
            border: widget.isLast
                ? null
                : Border(bottom: BorderSide(color: context.borderColor)),
          ),
          child: isMobile
              ? Row(
                  children: [
                    _AppIconBadge(project: widget.project, size: 40),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.project.title,
                            style: context.texts.titleMedium,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            widget.project.tagline,
                            style: context.texts.bodyMedium,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.arrow_outward_rounded,
                      size: 16,
                      color: _hovered
                          ? context.colors.primary
                          : context.mutedText,
                    ),
                  ],
                )
              : Row(
                  children: [
                    _AppIconBadge(project: widget.project, size: 40),
                    const SizedBox(width: 14),
                    Expanded(
                      flex: 4,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.project.title,
                            style: context.texts.titleMedium?.copyWith(
                              color: _hovered
                                  ? context.colors.primary
                                  : context.primaryText,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            widget.project.tagline,
                            style: context.texts.bodyMedium,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      flex: 2,
                      child: Text(
                        widget.project.company,
                        style: AppTheme.mono(
                          fontSize: 11.5,
                          color: context.secondaryText,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        widget.project.platforms.join(' • '),
                        style: AppTheme.mono(
                          fontSize: 11.5,
                          color: context.mutedText,
                        ),
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (widget.project.playStoreUrl != null)
                          IconButton(
                            tooltip: 'Google Play',
                            onPressed: () => LinkHelper.openUrl(
                              context,
                              widget.project.playStoreUrl!,
                            ),
                            icon: Icon(
                              FontAwesomeIcons.googlePlay,
                              size: 14,
                              color: context.secondaryText,
                            ),
                          ),
                        if (widget.project.appStoreUrl != null)
                          IconButton(
                            tooltip: 'App Store',
                            onPressed: () => LinkHelper.openUrl(
                              context,
                              widget.project.appStoreUrl!,
                            ),
                            icon: Icon(
                              FontAwesomeIcons.appStoreIos,
                              size: 15,
                              color: context.secondaryText,
                            ),
                          ),
                        if (widget.project.githubUrl != null)
                          IconButton(
                            tooltip: 'GitHub',
                            onPressed: () => LinkHelper.openUrl(
                              context,
                              widget.project.githubUrl!,
                            ),
                            icon: Icon(
                              FontAwesomeIcons.github,
                              size: 15,
                              color: context.secondaryText,
                            ),
                          ),
                        const SizedBox(width: 4),
                        Icon(
                          Icons.arrow_outward_rounded,
                          size: 16,
                          color: _hovered
                              ? context.colors.primary
                              : context.mutedText,
                        ),
                      ],
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class _InlineStoreLink extends StatelessWidget {
  const _InlineStoreLink({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 3),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 13, color: context.colors.primary),
              const SizedBox(width: 6),
              Text(
                label,
                style: AppTheme.mono(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: context.primaryText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LinkChipButton extends StatelessWidget {
  const _LinkChipButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 14, color: context.colors.primary),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: context.primaryText,
        side: BorderSide(color: context.borderColor),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}

class _ElemedPill extends StatelessWidget {
  const _ElemedPill({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF4ED),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFFED7AA)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: const Color(0xFFEA580C)),
          const SizedBox(width: 5),
          Text(
            label,
            style: AppTheme.mono(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF9A3412),
            ),
          ),
        ],
      ),
    );
  }
}

/// High-quality clickable screenshot tile with subtle hover zoom icon.
class _ZoomableImageTile extends StatefulWidget {
  const _ZoomableImageTile({
    required this.assetPath,
    required this.onTap,
    this.fit = BoxFit.contain,
    this.alignment = Alignment.center,
    this.showBorder = true,
  });

  final String assetPath;
  final VoidCallback onTap;
  final BoxFit fit;
  final Alignment alignment;
  final bool showBorder;

  @override
  State<_ZoomableImageTile> createState() => _ZoomableImageTileState();
}

class _ZoomableImageTileState extends State<_ZoomableImageTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Container(
            decoration: widget.showBorder
                ? BoxDecoration(
                    border: Border.all(
                      color: _hovered
                          ? context.colors.primary.withValues(alpha: 0.6)
                          : context.borderColor,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  )
                : null,
            child: Stack(
              fit: StackFit.passthrough,
              alignment: Alignment.center,
              children: [
                Image.asset(
                  widget.assetPath,
                  fit: widget.fit,
                  alignment: widget.alignment,
                  filterQuality: FilterQuality.high,
                ),
                Positioned(
                  right: 8,
                  bottom: 8,
                  child: AnimatedOpacity(
                    opacity: _hovered ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 160),
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.65),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.zoom_in_rounded,
                        size: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Opens a smooth frosted-glass full-screen gallery lightbox with zoom & navigation.
void _openImageGallery(
  BuildContext context, {
  required List<String> images,
  required int initialIndex,
  required String title,
}) {
  showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Close screenshot viewer',
    barrierColor: Colors.black.withValues(alpha: 0.72),
    transitionDuration: const Duration(milliseconds: 280),
    pageBuilder: (ctx, animation, secondaryAnimation) {
      return _ImageGalleryLightbox(
        images: images,
        initialIndex: initialIndex,
        title: title,
      );
    },
    transitionBuilder: (ctx, animation, secondaryAnimation, child) {
      final curvedFade = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOut,
      );
      final curvedScale = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutBack,
        reverseCurve: Curves.easeInCubic,
      );
      return BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 10 * curvedFade.value,
          sigmaY: 10 * curvedFade.value,
        ),
        child: FadeTransition(
          opacity: curvedFade,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.88, end: 1.0).animate(curvedScale),
            child: child,
          ),
        ),
      );
    },
  );
}

class _ImageGalleryLightbox extends StatefulWidget {
  const _ImageGalleryLightbox({
    required this.images,
    required this.initialIndex,
    required this.title,
  });

  final List<String> images;
  final int initialIndex;
  final String title;

  @override
  State<_ImageGalleryLightbox> createState() => _ImageGalleryLightboxState();
}

class _ImageGalleryLightboxState extends State<_ImageGalleryLightbox> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  void _prev() {
    setState(() {
      _currentIndex =
          (_currentIndex - 1 + widget.images.length) % widget.images.length;
    });
  }

  void _next() {
    setState(() {
      _currentIndex = (_currentIndex + 1) % widget.images.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    final hasMultiple = widget.images.length > 1;

    return Center(
      child: Material(
        color: Colors.transparent,
        child: Container(
          constraints: BoxConstraints(
            maxWidth: screen.width * 0.90,
            maxHeight: screen.height * 0.90,
          ),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: context.surfaceColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: context.colors.primary.withValues(alpha: 0.35),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.4),
                blurRadius: 48,
                offset: const Offset(0, 20),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Top bar: title + counter + close
              Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.title,
                      style: context.texts.titleLarge,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (hasMultiple) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: context.elevatedSurface,
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(color: context.borderColor),
                      ),
                      child: Text(
                        '${_currentIndex + 1} / ${widget.images.length}',
                        style: AppTheme.mono(
                          fontSize: 12,
                          color: context.primaryText,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                  ],
                  IconButton(
                    tooltip: 'Close',
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Main zoomable HD image + optional Prev/Next arrows
              Flexible(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        color: context.bgColor,
                        child: InteractiveViewer(
                          minScale: 1.0,
                          maxScale: 3.5,
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 200),
                            child: Image.asset(
                              widget.images[_currentIndex],
                              key: ValueKey(widget.images[_currentIndex]),
                              fit: BoxFit.contain,
                              filterQuality: FilterQuality.high,
                            ),
                          ),
                        ),
                      ),
                    ),
                    if (hasMultiple) ...[
                      Positioned(
                        left: 10,
                        child: _GalleryNavButton(
                          icon: Icons.chevron_left_rounded,
                          onTap: _prev,
                        ),
                      ),
                      Positioned(
                        right: 10,
                        child: _GalleryNavButton(
                          icon: Icons.chevron_right_rounded,
                          onTap: _next,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Text(
                hasMultiple
                    ? 'Scroll or pinch to zoom  •  Use arrows to switch screenshots'
                    : 'Scroll or pinch to zoom',
                style: AppTheme.mono(fontSize: 11.5, color: context.mutedText),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GalleryNavButton extends StatelessWidget {
  const _GalleryNavButton({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.62),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.white, size: 24),
        ),
      ),
    );
  }
}

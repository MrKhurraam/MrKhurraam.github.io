import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/link_helper.dart';
import '../core/utils/responsive.dart';
import '../data/portfolio_data.dart';
import '../models/portfolio_models.dart';
import 'section_header.dart';

/// Clean two-column editorial career & education timeline.
class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            index: '04',
            eyebrow: 'Career & Education',
            title: 'Where I’ve Built.',
            subtitle:
                'Four years shipping production Flutter software across desktop POS, '
                'campus commerce, healthcare, and EdTech.',
          ),
          const SizedBox(height: 36),
          Container(
            decoration: BoxDecoration(
              color: context.surfaceColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: context.borderColor),
            ),
            child: Column(
              children: List.generate(PortfolioData.experience.length, (i) {
                final item = PortfolioData.experience[i];
                return _EditorialExperienceRow(
                  item: item,
                  isLast: i == PortfolioData.experience.length - 1,
                );
              }),
            ),
          ),
          const SizedBox(height: 36),
          const _CertificationsGrid(),
        ],
      ),
    );
  }
}

class _CertificationsGrid extends StatelessWidget {
  const _CertificationsGrid();

  static const _certs = [
    (
      title: 'Mobile App Development (Dart & Flutter)',
      issuer: 'PSEB — Pakistan Software Export Board',
      icon: Icons.verified_outlined,
    ),
    (
      title: 'Dart & Flutter: The Complete Developer’s Guide',
      issuer: 'Udemy',
      icon: Icons.workspace_premium_outlined,
    ),
    (
      title: 'Laravel REST APIs & Backend Development',
      issuer: 'WsCube Tech',
      icon: Icons.code_rounded,
    ),
    (
      title: 'Native Android App Development',
      issuer: 'Mobile Engineering Track',
      icon: Icons.android_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'CERTIFICATIONS & TRAINING',
          style: AppTheme.mono(
            fontSize: 11.5,
            letterSpacing: 1.3,
            color: context.colors.primary,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Courses & Credentials',
          style: context.texts.headlineMedium,
        ),
        const SizedBox(height: 18),
        LayoutBuilder(
          builder: (context, constraints) {
            final cols = constraints.maxWidth >= 760 ? 2 : 1;
            const gap = 14.0;
            final cardWidth =
                (constraints.maxWidth - (gap * (cols - 1))) / cols;

            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: _certs
                  .map(
                    (c) => SizedBox(
                      width: cardWidth,
                      child: BentoCard(
                        padding: const EdgeInsets.all(18),
                        borderRadius: 16,
                        child: Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: context.colors.primary
                                    .withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(11),
                              ),
                              child: Icon(
                                c.icon,
                                size: 20,
                                color: context.colors.primary,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    c.title,
                                    style: context.texts.titleMedium,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    c.issuer,
                                    style: context.texts.bodyMedium?.copyWith(
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            );
          },
        ),
      ],
    );
  }
}

class _EditorialExperienceRow extends StatelessWidget {
  const _EditorialExperienceRow({
    required this.item,
    required this.isLast,
  });

  final ExperienceItem item;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    final leftMeta = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item.period.toUpperCase(),
          style: AppTheme.mono(
            fontSize: 11.5,
            fontWeight: FontWeight.w700,
            color: context.colors.primary,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          item.company,
          style: context.texts.titleMedium,
        ),
        if (item.badge != null) ...[
          const SizedBox(height: 8),
          if (item.badgeUrl != null)
            MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () => LinkHelper.openUrl(context, item.badgeUrl!),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    MonoTag(label: '${item.badge!} ↗', accent: true),
                  ],
                ),
              ),
            )
          else
            MonoTag(label: item.badge!, accent: true),
        ],
      ],
    );

    final rightBody = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(item.role, style: context.texts.titleLarge),
        const SizedBox(height: 8),
        Text(item.summary, style: context.texts.bodyMedium),
        const SizedBox(height: 12),
        ...item.highlights.map(
          (h) => Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '—',
                  style: AppTheme.mono(
                    fontSize: 12,
                    color: context.colors.primary,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    h,
                    style: context.texts.bodyMedium?.copyWith(
                      color: context.primaryText,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );

    return Container(
      padding: EdgeInsets.all(isDesktop ? 28 : 20),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : Border(bottom: BorderSide(color: context.borderColor)),
      ),
      child: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 4, child: leftMeta),
                const SizedBox(width: 28),
                Expanded(flex: 8, child: rightBody),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                leftMeta,
                const SizedBox(height: 14),
                rightBody,
              ],
            ),
    );
  }
}

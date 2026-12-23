import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/link_helper.dart';
import '../core/utils/responsive.dart';
import '../data/portfolio_data.dart';
import 'section_header.dart';

/// Clean editorial Hero paired with a concise Developer Snapshot Card.
class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.onExploreProjects,
    required this.onContact,
  });

  final VoidCallback onExploreProjects;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final isMobile = Responsive.isMobile(context);

    return SectionContainer(
      verticalPadding: isMobile ? 28 : 52,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isDesktop)
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(flex: 12, child: _buildEditorialCopy(context)),
                const SizedBox(width: 52),
                const Expanded(flex: 9, child: _DeveloperSnapshotCard()),
              ],
            )
          else ...[
            _buildEditorialCopy(context),
            const SizedBox(height: 36),
            const _DeveloperSnapshotCard(),
          ],
          const SizedBox(height: 44),
          _ProductionGlanceStrip(onTapItem: onExploreProjects),
        ],
      ),
    );
  }

  Widget _buildEditorialCopy(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Live status pill
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: context.surfaceColor,
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: context.borderColor),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 7,
                height: 7,
                decoration: BoxDecoration(
                  color: context.colors.primary,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'AVAILABLE FOR REMOTE & GLOBAL ROLES',
                style: AppTheme.mono(
                  fontSize: 11,
                  letterSpacing: 1.0,
                  color: context.secondaryText,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 26),

        // Single-line Display Name
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text.rich(
            TextSpan(
              style: isMobile
                  ? context.texts.displayMedium?.copyWith(fontSize: 34)
                  : context.texts.displayLarge,
              children: [
                const TextSpan(text: PortfolioData.shortName),
                TextSpan(
                  text: '.',
                  style: TextStyle(color: context.colors.primary),
                ),
              ],
            ),
            maxLines: 1,
          ),
        ),
        const SizedBox(height: 18),

        // Crisp subtitle
        Text(
          'Senior Flutter Engineer specializing in production mobile apps, '
          'offline-first Windows POS systems, EFTPOS / Stripe / eWAY payments, '
          'GoDEX & ESC/POS hardware, and AI-assisted software delivery.',
          style: context.texts.bodyLarge?.copyWith(
            fontSize: isMobile ? 15.5 : 17.5,
            color: context.secondaryText,
          ),
        ),
        const SizedBox(height: 30),

        // Primary CTAs
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton(
              onPressed: onExploreProjects,
              style: FilledButton.styleFrom(
                backgroundColor: context.primaryText,
                foregroundColor: context.bgColor,
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Explore 16 Projects',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                  ),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_downward_rounded, size: 17),
                ],
              ),
            ),
            OutlinedButton(
              onPressed: onContact,
              style: OutlinedButton.styleFrom(
                foregroundColor: context.primaryText,
                side: BorderSide(color: context.borderColor, width: 1.2),
                padding:
                    const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.mail_outline_rounded,
                    size: 16,
                    color: context.colors.primary,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Get in Touch',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 34),

        // Clean inline links bar (including WhatsApp & Phone)
        Wrap(
          spacing: 18,
          runSpacing: 12,
          children: [
            _MinimalLink(
              icon: FontAwesomeIcons.whatsapp,
              label: 'WhatsApp',
              onTap: () =>
                  LinkHelper.openUrl(context, PortfolioData.whatsappUrl),
            ),
            _MinimalLink(
              icon: FontAwesomeIcons.github,
              label: 'GitHub',
              onTap: () => LinkHelper.openUrl(context, PortfolioData.githubUrl),
            ),
            _MinimalLink(
              icon: FontAwesomeIcons.linkedin,
              label: 'LinkedIn',
              onTap: () =>
                  LinkHelper.openUrl(context, PortfolioData.linkedInUrl),
            ),
            _MinimalLink(
              icon: Icons.copy_rounded,
              label: PortfolioData.email,
              onTap: () => LinkHelper.copyToClipboard(
                context,
                PortfolioData.email,
                message: 'Email copied: ${PortfolioData.email}',
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _MinimalLink extends StatefulWidget {
  const _MinimalLink({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  State<_MinimalLink> createState() => _MinimalLinkState();
}

class _MinimalLinkState extends State<_MinimalLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              widget.icon,
              size: 14,
              color: _hovered ? context.colors.primary : context.secondaryText,
            ),
            const SizedBox(width: 7),
            Text(
              widget.label,
              style: AppTheme.mono(
                fontSize: 12.5,
                color: _hovered ? context.primaryText : context.secondaryText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Concise, recruiter-friendly Developer Snapshot Card replacing the Hero toy.
class _DeveloperSnapshotCard extends StatelessWidget {
  const _DeveloperSnapshotCard();

  @override
  Widget build(BuildContext context) {
    return BentoCard(
      padding: const EdgeInsets.all(26),
      borderRadius: 22,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 60,
                height: 60,
                padding: const EdgeInsets.all(2.5),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: context.colors.primary,
                    width: 2,
                  ),
                ),
                child: ClipOval(
                  child: Image.asset(
                    PortfolioData.avatarAsset,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      PortfolioData.shortName,
                      style: context.texts.titleLarge,
                    ),
                    Text(
                      'Senior Flutter Developer',
                      style: AppTheme.mono(
                        fontSize: 12,
                        color: context.colors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Divider(color: context.borderColor, height: 1),
          const SizedBox(height: 18),
          const _SnapshotRow(
            icon: Icons.work_outline_rounded,
            label: 'Current Role',
            value: 'Impact IT Solutions (Desktop & Mobile)',
          ),
          const SizedBox(height: 12),
          const _SnapshotRow(
            icon: Icons.devices_rounded,
            label: 'Platforms',
            value: 'Android • iOS • Windows • Web',
          ),
          const SizedBox(height: 12),
          const _SnapshotRow(
            icon: Icons.payments_outlined,
            label: 'Payments & Real-Time',
            value: 'EFTPOS • Stripe • eWAY • Firebase • OneSignal',
          ),
          const SizedBox(height: 12),
          _SnapshotRow(
            icon: Icons.emoji_events_outlined,
            label: 'Recognition',
            value: 'Employee of the Year (Koderspoint)',
            onTap: () =>
                LinkHelper.openUrl(context, PortfolioData.koderspointAwardUrl),
          ),
          const SizedBox(height: 12),
          const _SnapshotRow(
            icon: Icons.phone_outlined,
            label: 'Direct Contact',
            value:
                '${PortfolioData.phone}\n${PortfolioData.email} • ${PortfolioData.secondaryEmail}',
          ),
          const SizedBox(height: 20),
          const Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              MonoTag(label: 'Flutter / Dart', accent: true),
              MonoTag(label: 'Node.js'),
              MonoTag(label: 'Laravel'),
              MonoTag(label: 'Firebase'),
              MonoTag(label: 'Stripe / EFTPOS'),
            ],
          ),
        ],
      ),
    );
  }
}

class _SnapshotRow extends StatelessWidget {
  const _SnapshotRow({
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final row = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Icon(icon, size: 16, color: context.colors.primary),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label.toUpperCase(),
                style: AppTheme.mono(
                  fontSize: 10,
                  letterSpacing: 1.0,
                  color: context.mutedText,
                ),
              ),
              const SizedBox(height: 2),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      value,
                      style: context.texts.bodyMedium?.copyWith(
                        color: onTap != null
                            ? context.colors.primary
                            : context.primaryText,
                        fontWeight:
                            onTap != null ? FontWeight.w600 : FontWeight.w500,
                        decoration: onTap != null
                            ? TextDecoration.underline
                            : TextDecoration.none,
                        decorationColor:
                            context.colors.primary.withValues(alpha: 0.5),
                      ),
                    ),
                  ),
                  if (onTap != null) ...[
                    const SizedBox(width: 4),
                    Icon(
                      Icons.arrow_outward_rounded,
                      size: 14,
                      color: context.colors.primary,
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ],
    );

    if (onTap == null) return row;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: row,
      ),
    );
  }
}

/// Compact, scannable above-the-fold strip giving an immediate glance at
/// real-world production capabilities without cluttering the Hero.
class _ProductionGlanceStrip extends StatelessWidget {
  const _ProductionGlanceStrip({required this.onTapItem});

  final VoidCallback onTapItem;

  static const _items = [
    (
      icon: Icons.credit_card_rounded,
      title: 'Payments & Gateways',
      detail: 'Stripe • eWAY • EFTPOS • Card & Cash',
    ),
    (
      icon: Icons.point_of_sale_rounded,
      title: 'POS & Hardware Printing',
      detail: 'Offline Mutex • GoDEX EZPL • ESC/POS',
    ),
    (
      icon: Icons.location_on_outlined,
      title: 'Maps & Live Tracking',
      detail: 'Google Maps • Ambulance GPS',
    ),
    (
      icon: Icons.video_call_outlined,
      title: 'Audio & Video Calling',
      detail: 'ZegoCloud HD • Realtime Chat',
    ),
    (
      icon: Icons.notifications_active_outlined,
      title: 'Push Notifications',
      detail: 'Firebase FCM • OneSignal • Alerts',
    ),
    (
      icon: Icons.sync_rounded,
      title: 'Real-Time & Backends',
      detail: 'Socket.IO • Node.js • Laravel',
    ),
    (
      icon: Icons.enhanced_encryption_outlined,
      title: 'Security & Encryption',
      detail: 'AES / SHA-256 • OAuth2 • Vaults',
    ),
    (
      icon: Icons.auto_awesome_outlined,
      title: 'AI-Assisted Engineering',
      detail: 'ChatGPT • Gemini • Coding Agents',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'BUILT IN PRODUCTION — AT A GLANCE',
          style: AppTheme.mono(
            fontSize: 11,
            letterSpacing: 1.2,
            color: context.mutedText,
          ),
        ),
        const SizedBox(height: 14),
        LayoutBuilder(
          builder: (context, constraints) {
            final cols = constraints.maxWidth >= 960
                ? 4
                : (constraints.maxWidth >= 560 ? 2 : 1);
            const gap = 12.0;
            final tileWidth =
                (constraints.maxWidth - (gap * (cols - 1))) / cols;

            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: _items
                  .map(
                    (item) => SizedBox(
                      width: tileWidth,
                      child: BentoCard(
                        onTap: onTapItem,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        borderRadius: 14,
                        child: Row(
                          children: [
                            Container(
                              width: 34,
                              height: 34,
                              decoration: BoxDecoration(
                                color: context.colors.primary
                                    .withValues(alpha: 0.11),
                                borderRadius: BorderRadius.circular(9),
                              ),
                              child: Icon(
                                item.icon,
                                size: 18,
                                color: context.colors.primary,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: context.texts.titleMedium?.copyWith(
                                      fontSize: 13.5,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    item.detail,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: context.texts.bodyMedium?.copyWith(
                                      fontSize: 12,
                                      color: context.mutedText,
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

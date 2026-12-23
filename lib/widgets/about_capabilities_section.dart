import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/link_helper.dart';
import '../core/utils/responsive.dart';
import '../data/portfolio_data.dart';
import 'section_header.dart';

/// Asymmetric Bento Grid combining personal story, key metrics/honors,
/// and 3 focused engineering capability pillars (Flutter/POS, Cryptography, AI/Backends).
class AboutCapabilitiesSection extends StatelessWidget {
  const AboutCapabilitiesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    return SectionContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            index: '01',
            eyebrow: 'About & Craft',
            title: 'Built for Real-World Production.',
            subtitle:
                'Cross-platform Flutter engineering across mobile apps, EFTPOS & '
                'Stripe payments, push notifications, and offline-first desktop systems.',
          ),
          const SizedBox(height: 36),

          // Row 1: Asymmetric 7/5 Bento Split (no IntrinsicHeight to prevent overflow)
          if (isDesktop)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 7, child: _buildStoryTile(context)),
                const SizedBox(width: 18),
                Expanded(flex: 5, child: _buildMetricsTile(context)),
              ],
            )
          else ...[
            _buildStoryTile(context),
            const SizedBox(height: 18),
            _buildMetricsTile(context),
          ],

          const SizedBox(height: 18),

          // Row 2: 3-Column Capability Bento
          LayoutBuilder(
            builder: (context, constraints) {
              final cols = constraints.maxWidth >= 900 ? 3 : 1;
              const gap = 18.0;
              final tileWidth =
                  (constraints.maxWidth - (gap * (cols - 1))) / cols;

              final pillars = [
                (
                  icon: Icons.layers_outlined,
                  eyebrow: 'FLUTTER, POS & HARDWARE',
                  title: 'Offline-First, EFTPOS & Printing',
                  body:
                      'Production Flutter apps across Android, iOS, Windows & Web — '
                      'built with Drift SQLite offline queues, mutex-safe concurrency, '
                      'EFTPOS / Stripe / eWAY payments, GoDEX EZPL label printers, '
                      'and 90k+ record performance tuning.',
                  tags: [
                    'Flutter',
                    'Drift SQLite',
                    'Mutex Sync',
                    'EFTPOS / Stripe',
                    'GoDEX EZPL',
                  ],
                ),
                (
                  icon: Icons.enhanced_encryption_outlined,
                  eyebrow: 'CRYPTOGRAPHY & SECURITY',
                  title: 'Encryption & Data Integrity',
                  body:
                      'Client-side encryption, SHA-256 & HMAC-SHA256 request signing, '
                      'encrypted local caches, FlutterSecureStorage token vaults, '
                      'OAuth2/JWT refresh interceptors, and role-based access control.',
                  tags: [
                    'SHA-256 / HMAC',
                    'Symmetric Cipher',
                    'Secure Storage',
                    'OAuth2 / JWT',
                    'RBAC',
                  ],
                ),
                (
                  icon: Icons.auto_awesome_outlined,
                  eyebrow: 'REAL-TIME, PUSH & AI WORKFLOWS',
                  title: 'Notifications, APIs & AI-Assisted Dev',
                  body:
                      'Real-time Socket.IO sync, Firebase FCM & OneSignal push '
                      'notifications, Node.js & Laravel integrations — plus AI-assisted '
                      'architecture, debugging & delivery using ChatGPT, Gemini & coding agents.',
                  tags: [
                    'Firebase FCM',
                    'OneSignal',
                    'Node.js / Laravel',
                    'ChatGPT & Gemini',
                    'Coding Agents',
                  ],
                ),
              ];

              return Wrap(
                spacing: gap,
                runSpacing: gap,
                children: pillars
                    .map(
                      (p) => SizedBox(
                        width: tileWidth,
                        child: BentoCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    p.icon,
                                    size: 20,
                                    color: context.colors.primary,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      p.eyebrow,
                                      style: AppTheme.mono(
                                        fontSize: 10.5,
                                        letterSpacing: 1.0,
                                        color: context.mutedText,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              Text(p.title, style: context.texts.titleLarge),
                              const SizedBox(height: 10),
                              Text(p.body, style: context.texts.bodyMedium),
                              const SizedBox(height: 18),
                              Wrap(
                                spacing: 6,
                                runSpacing: 6,
                                children: p.tags
                                    .map((t) => MonoTag(label: t))
                                    .toList(),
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
      ),
    );
  }

  Widget _buildStoryTile(BuildContext context) {
    return BentoCard(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'WHO I AM',
            style: AppTheme.mono(
              fontSize: 11,
              letterSpacing: 1.2,
              color: context.colors.primary,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            PortfolioData.aboutStory,
            style: context.texts.bodyLarge?.copyWith(
              color: context.primaryText.withValues(alpha: 0.88),
            ),
          ),
          const SizedBox(height: 20),
          const Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              MonoTag(label: 'Android', accent: true),
              MonoTag(label: 'iOS', accent: true),
              MonoTag(label: 'Windows Desktop', accent: true),
              MonoTag(label: 'Flutter Web', accent: true),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetricsTile(BuildContext context) {
    return BentoCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'BY THE NUMBERS',
            style: AppTheme.mono(
              fontSize: 11,
              letterSpacing: 1.2,
              color: context.mutedText,
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _MetricCell(
                  value: '4+',
                  label: 'Years Flutter',
                  accent: true,
                ),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: _MetricCell(
                  value: '15+',
                  label: 'Shipped Apps',
                ),
              ),
            ],
          ),
          Divider(color: context.borderColor, height: 28),
          const Row(
            children: [
              Expanded(
                child: _MetricCell(
                  value: '10+',
                  label: 'Live Store Apps',
                ),
              ),
              SizedBox(width: 14),
              Expanded(
                child: _MetricCell(
                  value: '4',
                  label: 'Platforms Shipped',
                  accent: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: InkWell(
              onTap: () => LinkHelper.openUrl(
                context,
                PortfolioData.koderspointAwardUrl,
              ),
              borderRadius: BorderRadius.circular(12),
              child: Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                decoration: BoxDecoration(
                  color: context.bgColor,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: context.colors.primary.withValues(alpha: 0.35),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.emoji_events_outlined,
                      size: 16,
                      color: context.colors.primary,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Employee of the Year • Koderspoint',
                        style: AppTheme.mono(
                          fontSize: 12,
                          color: context.primaryText,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'LinkedIn',
                      style: AppTheme.mono(
                        fontSize: 11.5,
                        color: context.colors.primary,
                      ),
                    ),
                    const SizedBox(width: 3),
                    Icon(
                      Icons.arrow_outward_rounded,
                      size: 14,
                      color: context.colors.primary,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricCell extends StatelessWidget {
  const _MetricCell({
    required this.value,
    required this.label,
    this.accent = false,
  });

  final String value;
  final String label;
  final bool accent;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: context.texts.displayMedium?.copyWith(
            fontSize: 36,
            color: accent ? context.colors.primary : context.primaryText,
          ),
        ),
        const SizedBox(height: 2),
        Text(label, style: context.texts.bodyMedium),
      ],
    );
  }
}

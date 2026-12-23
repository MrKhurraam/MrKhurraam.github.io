import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/responsive.dart';
import 'section_header.dart';

/// Concise, senior-level Tech Stack & Capabilities Matrix across 4 core domains.
class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  static const _groups = [
    (
      icon: Icons.flutter_dash_rounded,
      eyebrow: 'ARCHITECTURE & STATE',
      title: 'Flutter, State & Performance',
      skills: [
        'Dart 3 & Multi-Platform UI',
        'BLoC / Cubit & Provider',
        'Riverpod & GetX',
        'Clean Architecture & MVVM',
        'Dependency Injection (GetIt)',
        'GoRouter & Deep Linking',
        'Platform Channels & Isolates',
        'Localization (RTL / LTR)',
      ],
    ),
    (
      icon: Icons.dns_outlined,
      eyebrow: 'DATA, BACKENDS & RELEASES',
      title: 'Offline Sync, APIs & Telemetry',
      skills: [
        'Drift (SQLite) & Offline Queues',
        'Mutex & Concurrency Control',
        'Large Dataset Imports (90k+ Rows)',
        'Node.js & Laravel API Integration',
        'Firebase Auth, Firestore & Storage',
        'Crashlytics & Production Telemetry',
        'Unit & Widget Testing',
        'App Store & Play Store CI/CD',
      ],
    ),
    (
      icon: Icons.hub_outlined,
      eyebrow: 'PAYMENTS, REAL-TIME & HARDWARE',
      title: 'EFTPOS, Stripe & Live Integrations',
      skills: [
        'EFTPOS Servers & Terminals',
        'Stripe & eWAY Gateways',
        'Card, Cash & Split Tenders',
        'Socket.IO Multi-Terminal Sync',
        'Push Notification Pipelines (FCM / OneSignal)',
        'GoDEX Thermal Labels (EZPL / ZPL)',
        'ESC/POS Thermal & PDF Printing',
        'ZegoCloud Video & Google Maps GPS',
      ],
    ),
    (
      icon: Icons.verified_user_outlined,
      eyebrow: 'SECURITY & APPLIED AI',
      title: 'App Security & Vision APIs',
      skills: [
        'AES & Symmetric Payload Encryption',
        'SHA-256 & HMAC Request Signing',
        'Secure Local Token Storage',
        'OAuth2 & JWT Refresh Interceptors',
        'Role-Based Access Control (RBAC)',
        'PyTorch & Detecto ML Models',
        'Python Flask Vision APIs',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            index: '02',
            eyebrow: 'Tech Stack',
            title: 'Tools & Technologies.',
            subtitle:
                'Production-tested architectural capabilities across mobile apps, '
                'offline-first Windows POS systems, payments, and hardware.',
          ),
          const SizedBox(height: 32),
          LayoutBuilder(
            builder: (context, constraints) {
              final cols = constraints.maxWidth >= 760 ? 2 : 1;
              const gap = 18.0;
              final cardWidth =
                  (constraints.maxWidth - (gap * (cols - 1))) / cols;

              return Wrap(
                spacing: gap,
                runSpacing: gap,
                children: _groups
                    .map(
                      (g) => SizedBox(
                        width: cardWidth,
                        child: BentoCard(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    g.icon,
                                    size: 19,
                                    color: context.colors.primary,
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    g.eyebrow,
                                    style: AppTheme.mono(
                                      fontSize: 11,
                                      letterSpacing: 1.0,
                                      color: context.mutedText,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Text(g.title, style: context.texts.titleLarge),
                              const SizedBox(height: 16),
                              Wrap(
                                spacing: 7,
                                runSpacing: 7,
                                children: g.skills
                                    .map((s) => MonoTag(label: s))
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
}

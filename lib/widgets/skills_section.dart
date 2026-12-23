import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/responsive.dart';
import 'section_header.dart';

/// High-demand Flutter Developer Tech Stack & Skills Matrix across 4 core domains.
class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  static const _groups = [
    (
      icon: Icons.flutter_dash_rounded,
      eyebrow: 'CORE FLUTTER & ARCHITECTURE',
      title: 'Flutter, State & Performance',
      skills: [
        'Flutter (Android, iOS, Desktop, Web)',
        'Dart 3 & Null Safety',
        'BLoC / Cubit',
        'Riverpod',
        'Provider & GetX',
        'Clean Architecture & MVVM',
        'GetIt Dependency Injection',
        'GoRouter & Deep Linking',
        'Platform Channels (Native Android)',
        'Isolates & Async Streams',
        'Custom Animations & Responsive UI',
        'Localization (RTL / LTR)',
      ],
    ),
    (
      icon: Icons.dns_outlined,
      eyebrow: 'BACKENDS, DATABASES & DEVOPS',
      title: 'Node.js, Laravel, Cloud & CI/CD',
      skills: [
        'Node.js & Express APIs',
        'Laravel REST APIs & Admin Panels',
        'Firebase (Auth, Firestore, Storage)',
        'Python Flask REST APIs',
        'Drift (SQLite) Offline-First Sync',
        'Mutex & Concurrency Control',
        'connectivity_plus Network Queues',
        'Large Dataset Tuning (90k+ Rows)',
        'Hive & SharedPreferences',
        'MS SQL, MySQL & Oracle SQL',
        'Dio & Retry Interceptors',
        'Unit & Widget Testing',
        'GitHub Actions & App Store / Play CI/CD',
      ],
    ),
    (
      icon: Icons.hub_outlined,
      eyebrow: 'PAYMENTS, REAL-TIME & HARDWARE',
      title: 'EFTPOS, Stripe & Live Integrations',
      skills: [
        'EFTPOS Servers & Payment Terminals',
        'Stripe & eWAY Payment Gateways',
        'Card, Cash & Split Tender Checkout',
        'Socket.IO Multi-Terminal Sync',
        'Firebase FCM & OneSignal Push',
        'Awesome Notifications',
        'GoDEX DT2 Thermal Labels (EZPL / ZPL)',
        '58mm / 80mm ESC/POS Thermal Printing',
        'PDF & Barcode Generation',
        'ZegoCloud Audio/Video Calls',
        'Google Maps & Live GPS Tracking',
        'AdMob & In-App Purchases',
      ],
    ),
    (
      icon: Icons.verified_user_outlined,
      eyebrow: 'SECURITY, CRYPTOGRAPHY & AI',
      title: 'App Security & Applied AI',
      skills: [
        'AES & Symmetric Payload Encryption',
        'SHA-256 & HMAC Request Signing',
        'FlutterSecureStorage & Token Vaults',
        'OAuth2 & JWT Token Refresh',
        'Role-Based Access Control (RBAC)',
        'PyTorch & Detecto ML Models',
        'Computer Vision API Integration',
        'AI-Assisted Dev (ChatGPT, Gemini, Antigravity)',
        'Git, GitHub, GitLab & Bitbucket',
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
                'High-demand Flutter, Node.js, Laravel, real-time, and security '
                'skills proven across 15+ shipped mobile and desktop apps.',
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

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/link_helper.dart';
import '../core/utils/responsive.dart';
import '../data/portfolio_data.dart';

/// Bold editorial footer CTA with direct WhatsApp, Phone, Email, LinkedIn & GitHub.
class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return SectionContainer(
      verticalPadding: 56,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(color: context.borderColor),
          const SizedBox(height: 52),
          Text(
            '05 — CONTACT',
            style: AppTheme.mono(
              fontSize: 11.5,
              letterSpacing: 1.4,
              color: context.colors.primary,
            ),
          ),
          const SizedBox(height: 16),
          RichText(
            text: TextSpan(
              style: isMobile
                  ? context.texts.displayMedium?.copyWith(fontSize: 36)
                  : context.texts.displayLarge?.copyWith(fontSize: 54),
              children: [
                const TextSpan(text: 'Let’s build something\nworth shipping'),
                TextSpan(
                  text: '.',
                  style: TextStyle(color: context.colors.primary),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'Reach out directly via WhatsApp, email, or phone for Flutter mobile, '
            'desktop POS, or full-stack collaborations.',
            style: context.texts.bodyLarge,
          ),
          const SizedBox(height: 28),

          // Primary contact buttons (WhatsApp + Email + Phone + LinkedIn + GitHub)
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              FilledButton.icon(
                onPressed: () =>
                    LinkHelper.openUrl(context, PortfolioData.whatsappUrl),
                icon: const Icon(FontAwesomeIcons.whatsapp, size: 17),
                label: const Text('Chat on WhatsApp'),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.whatsapp,
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
                  textStyle: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              FilledButton.icon(
                onPressed: () => LinkHelper.openUrl(
                  context,
                  'mailto:${PortfolioData.email}?subject=Hello%20Khurram',
                ),
                icon: const Icon(Icons.mail_outline_rounded, size: 17),
                label: const Text(PortfolioData.email),
                style: FilledButton.styleFrom(
                  backgroundColor: context.primaryText,
                  foregroundColor: context.bgColor,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
                  textStyle: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              OutlinedButton.icon(
                onPressed: () => LinkHelper.openUrl(
                  context,
                  'mailto:${PortfolioData.secondaryEmail}?subject=Hello%20Khurram',
                ),
                icon: const Icon(Icons.alternate_email_rounded, size: 16),
                label: const Text(PortfolioData.secondaryEmail),
                style: OutlinedButton.styleFrom(
                  foregroundColor: context.primaryText,
                  side: BorderSide(color: context.borderColor),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              OutlinedButton.icon(
                onPressed: () => LinkHelper.copyToClipboard(
                  context,
                  PortfolioData.phone,
                  message: 'Phone copied: ${PortfolioData.phone}',
                ),
                icon: const Icon(Icons.phone_outlined, size: 16),
                label: const Text(PortfolioData.phone),
                style: OutlinedButton.styleFrom(
                  foregroundColor: context.primaryText,
                  side: BorderSide(color: context.borderColor),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              OutlinedButton.icon(
                onPressed: () =>
                    LinkHelper.openUrl(context, PortfolioData.linkedInUrl),
                icon: const Icon(FontAwesomeIcons.linkedin, size: 15),
                label: const Text('LinkedIn'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: context.primaryText,
                  side: BorderSide(color: context.borderColor),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              OutlinedButton.icon(
                onPressed: () =>
                    LinkHelper.openUrl(context, PortfolioData.githubUrl),
                icon: const Icon(FontAwesomeIcons.github, size: 15),
                label: const Text('GitHub'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: context.primaryText,
                  side: BorderSide(color: context.borderColor),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 52),
          Divider(color: context.borderColor),
          const SizedBox(height: 20),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: 24,
            runSpacing: 8,
            children: [
              Text(
                '© ${DateTime.now().year} ${PortfolioData.fullName}',
                style: AppTheme.mono(
                  fontSize: 11.5,
                  color: context.mutedText,
                ),
              ),
              Text(
                '${PortfolioData.phone}  •  ${PortfolioData.email}  •  ${PortfolioData.secondaryEmail}',
                style: AppTheme.mono(
                  fontSize: 11.5,
                  color: context.secondaryText,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

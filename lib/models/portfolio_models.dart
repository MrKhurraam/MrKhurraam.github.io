import 'package:flutter/material.dart';

enum ProjectCategory {
  all('All Projects'),
  desktopPos('Desktop & POS'),
  mobile('Mobile Apps'),
  aiOpenSource('AI & Open Source');

  const ProjectCategory(this.label);
  final String label;
}

class ProjectItem {
  const ProjectItem({
    required this.id,
    required this.title,
    required this.tagline,
    required this.description,
    required this.company,
    required this.category,
    required this.platforms,
    required this.techStack,
    required this.highlights,
    required this.accentColor,
    required this.icon,
    this.playStoreUrl,
    this.appStoreUrl,
    this.githubUrl,
    this.iconAsset,
    this.previewAsset,
    this.screenshots = const [],
    this.featured = false,
  });

  final String id;
  final String title;
  final String tagline;
  final String description;
  final String company;
  final ProjectCategory category;
  final List<String> platforms;
  final List<String> techStack;
  final List<String> highlights;
  final Color accentColor;
  final IconData icon;
  final String? playStoreUrl;
  final String? appStoreUrl;
  final String? githubUrl;
  final String? iconAsset;
  final String? previewAsset;
  final List<String> screenshots;
  final bool featured;
}

class CapabilityItem {
  const CapabilityItem({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.skills,
    required this.icon,
    required this.accentColor,
  });

  final String title;
  final String subtitle;
  final String description;
  final List<String> skills;
  final IconData icon;
  final Color accentColor;
}

class ExperienceItem {
  const ExperienceItem({
    required this.role,
    required this.company,
    required this.period,
    required this.summary,
    required this.highlights,
    required this.accentColor,
    this.badge,
    this.badgeUrl,
  });

  final String role;
  final String company;
  final String period;
  final String summary;
  final List<String> highlights;
  final Color accentColor;
  final String? badge;
  final String? badgeUrl;
}

class AchievementItem {
  const AchievementItem({
    required this.title,
    required this.detail,
    required this.icon,
    required this.accentColor,
  });

  final String title;
  final String detail;
  final IconData icon;
  final Color accentColor;
}

class ArchitectureBlueprint {
  const ArchitectureBlueprint({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.accentColor,
    required this.steps,
    required this.engineeringNote,
  });

  final String id;
  final String title;
  final String subtitle;
  final Color accentColor;
  final List<ArchitectureStep> steps;
  final String engineeringNote;
}

class ArchitectureStep {
  const ArchitectureStep({
    required this.label,
    required this.tech,
    required this.detail,
    required this.icon,
  });

  final String label;
  final String tech;
  final String detail;
  final IconData icon;
}

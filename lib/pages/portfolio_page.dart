import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../widgets/about_capabilities_section.dart';
import '../widgets/contact_section.dart';
import '../widgets/dot_grid_background.dart';
import '../widgets/experience_section.dart';
import '../widgets/hero_section.dart';
import '../widgets/nav_bar.dart';
import '../widgets/projects_section.dart';
import '../widgets/skills_section.dart';

/// Main responsive single-page portfolio with dot-grid canvas,
/// pill navigation bar, active section tracking, and smooth scroll.
class PortfolioPage extends StatefulWidget {
  const PortfolioPage({
    super.key,
    required this.onToggleTheme,
  });

  final VoidCallback onToggleTheme;

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final ScrollController _scrollController = ScrollController();

  final Map<String, GlobalKey> _sectionKeys = {
    'hero': GlobalKey(),
    'about': GlobalKey(),
    'skills': GlobalKey(),
    'projects': GlobalKey(),
    'experience': GlobalKey(),
    'contact': GlobalKey(),
  };

  static const List<NavDestination> _destinations = [
    NavDestination(id: 'about', label: 'About'),
    NavDestination(id: 'skills', label: 'Skills'),
    NavDestination(id: 'projects', label: 'Work'),
    NavDestination(id: 'experience', label: 'Career'),
    NavDestination(id: 'contact', label: 'Contact'),
  ];

  String _activeSection = 'hero';
  double _scrollProgress = 0.0;
  Offset? _pointerPosition;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final pos = _scrollController.position;
    final maxExtent = pos.maxScrollExtent;
    final progress =
        maxExtent > 0 ? (pos.pixels / maxExtent).clamp(0.0, 1.0) : 0.0;

    String current = 'hero';
    for (final entry in _sectionKeys.entries) {
      final ctx = entry.value.currentContext;
      if (ctx == null) continue;
      final box = ctx.findRenderObject() as RenderBox?;
      if (box == null) continue;
      final offsetY = box.localToGlobal(Offset.zero).dy;
      if (offsetY <= 180) {
        current = entry.key;
      }
    }

    if ((progress - _scrollProgress).abs() > 0.005 ||
        current != _activeSection) {
      setState(() {
        _scrollProgress = progress;
        _activeSection = current;
      });
    }
  }

  Future<void> _scrollToSection(String id) async {
    final key = _sectionKeys[id];
    final ctx = key?.currentContext;
    if (ctx == null) return;

    await Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 520),
      curve: Curves.easeOutCubic,
      alignment: 0.02,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      endDrawer: _buildMobileDrawer(context),
      body: MouseRegion(
        onHover: (event) => setState(() => _pointerPosition = event.position),
        onExit: (_) => setState(() => _pointerPosition = null),
        child: Stack(
          children: [
            Positioned.fill(
              child: IgnorePointer(
                child: DotGridBackground(
                  isDark: context.isDark,
                  pointer: _pointerPosition,
                ),
              ),
            ),
            Column(
              children: [
                PortfolioNavBar(
                  destinations: _destinations,
                  activeSectionId: _activeSection,
                  scrollProgress: _scrollProgress,
                  onNavigate: _scrollToSection,
                  onToggleTheme: widget.onToggleTheme,
                  onOpenDrawer: () =>
                      _scaffoldKey.currentState?.openEndDrawer(),
                ),
                Expanded(
                  child: SelectionArea(
                    child: SingleChildScrollView(
                      controller: _scrollController,
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        children: [
                          KeyedSubtree(
                            key: _sectionKeys['hero'],
                            child: HeroSection(
                              onExploreProjects: () =>
                                  _scrollToSection('projects'),
                              onContact: () => _scrollToSection('contact'),
                            ),
                          ),
                          KeyedSubtree(
                            key: _sectionKeys['about'],
                            child: const AboutCapabilitiesSection(),
                          ),
                          KeyedSubtree(
                            key: _sectionKeys['skills'],
                            child: const SkillsSection(),
                          ),
                          KeyedSubtree(
                            key: _sectionKeys['projects'],
                            child: const ProjectsSection(),
                          ),
                          KeyedSubtree(
                            key: _sectionKeys['experience'],
                            child: const ExperienceSection(),
                          ),
                          KeyedSubtree(
                            key: _sectionKeys['contact'],
                            child: const ContactSection(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMobileDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: context.surfaceColor,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'KHURRAM.DEV',
                    style: AppTheme.mono(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: context.colors.primary,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              Divider(color: context.borderColor),
              const SizedBox(height: 12),
              ..._destinations.map(
                (item) => ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  selected: item.id == _activeSection,
                  selectedTileColor:
                      context.colors.primary.withValues(alpha: 0.12),
                  title: Text(
                    item.label,
                    style: context.texts.titleMedium?.copyWith(
                      color: item.id == _activeSection
                          ? context.colors.primary
                          : context.primaryText,
                    ),
                  ),
                  onTap: () {
                    Navigator.of(context).pop();
                    _scrollToSection(item.id);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

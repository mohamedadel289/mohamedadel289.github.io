import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../data/portfolio_repository.dart';
import '../../models/portfolio_models.dart';
import '../../providers/portfolio_controller.dart';
import '../widgets/phone_mockup_widget.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = context.watch<PortfolioController>();
    final p = context.palette;
    final projects = ctrl.filteredProjects;
    final width = MediaQuery.sizeOf(context).width;

    final count = PortfolioRepository.featuredProjects.length;
    final filters = [
      ('all', ctrl.tr('All Apps ($count)', 'كل التطبيقات ($count)')),
      ('firebase', 'Firebase & Auth'),
      ('bloc', 'Bloc / MVVM'),
      ('rest', 'REST APIs'),
      ('media', '3D & Audio'),
    ];

    return Padding(
      key: ctrl.projectsKey,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 56),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1160),
          child: Column(
            children: [
              // Section Header
              Text(
                ctrl.tr('PORTFOLIO SHOWCASE', 'معرض الأعمال'),
                style: TextStyle(
                  color: p.accentCyan,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                ctrl.tr('Featured Mobile Applications', 'أبرز تطبيقات الموبايل'),
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: p.textPrimary,
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 10),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 700),
                child: Text(
                  ctrl.tr(
                    'Interactive showcase of cross-platform Flutter apps built with real authentication, cloud persistence, REST APIs, localization, and modular architectures. Tap the screen pills below each phone to switch screens.',
                    'عرض تفاعلي لتطبيقات Flutter مبنية بتسجيل دخول حقيقي، قواعد بيانات سحابية، REST APIs، وتعدد اللغات. اضغط على أزرار الشاشات أسفل كل هاتف لتبديل شاشات التطبيق الحقيقية.',
                  ),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: p.textSecondary,
                    fontSize: 15,
                    height: 1.6,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Filter Chips
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: filters.map((f) {
                  final active = ctrl.selectedFilter == f.$1;
                  return InkWell(
                    borderRadius: BorderRadius.circular(99),
                    onTap: () => ctrl.setFilter(f.$1),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        gradient: active
                            ? const LinearGradient(
                                colors: [Color(0xFF0284C7), Color(0xFF4F46E5)],
                              )
                            : null,
                        color: active ? null : p.cardBg,
                        borderRadius: BorderRadius.circular(99),
                        border: Border.all(
                          color: active ? Colors.transparent : p.borderSubtle,
                        ),
                      ),
                      child: Text(
                        f.$2,
                        style: TextStyle(
                          color: active ? Colors.white : p.textSecondary,
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 36),
              // Project Showcase Cards
              ...projects.map(
                (proj) => Padding(
                  padding: const EdgeInsets.only(bottom: 28),
                  child: _ProjectShowcaseCard(
                    project: proj,
                    isWide: width >= 900,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              _buildMiniAppsBox(context, ctrl, p, width >= 760),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMiniAppsBox(
    BuildContext context,
    PortfolioController ctrl,
    PortfolioPalette p,
    bool twoCols,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: p.cardBg,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: p.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 16,
            runSpacing: 12,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ctrl.tr(
                      'Additional Open-Source Flutter Mini-Apps',
                      'تطبيقات مصغرة إضافية مفتوحة المصدر',
                    ),
                    style: TextStyle(
                      color: p.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    ctrl.tr(
                      'Focused Dart & UI state practice repositories on GitHub.',
                      'مشاريع تدريبية إضافية بلغة Dart و Flutter على GitHub.',
                    ),
                    style: TextStyle(color: p.textSecondary, fontSize: 13.5),
                  ),
                ],
              ),
              OutlinedButton.icon(
                onPressed: () =>
                    ctrl.openExternalUrl(PortfolioRepository.githubReposUrl),
                icon: const Icon(Icons.open_in_new_rounded, size: 16),
                label: Text(
                  ctrl.tr(
                    'View All 10+ Public Repos',
                    'عرض كل المشاريع على GitHub',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          if (twoCols)
            Row(
              children: PortfolioRepository.miniApps
                  .map(
                    (app) => Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: _MiniAppTile(app: app),
                      ),
                    ),
                  )
                  .toList(),
            )
          else
            Column(
              children: PortfolioRepository.miniApps
                  .map(
                    (app) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _MiniAppTile(app: app),
                    ),
                  )
                  .toList(),
            ),
        ],
      ),
    );
  }
}

class _ProjectShowcaseCard extends StatelessWidget {
  final ProjectModel project;
  final bool isWide;

  const _ProjectShowcaseCard({required this.project, required this.isWide});

  @override
  Widget build(BuildContext context) {
    final ctrl = context.watch<PortfolioController>();
    final p = context.palette;
    final activeIdx = ctrl.activeScreenIndex(project.id);
    final safeIdx = activeIdx < project.screens.length ? activeIdx : 0;
    final activeScreen = project.screens[safeIdx];

    final mockup = PhoneMockupWidget(
      project: project,
      activeIndex: safeIdx,
      isAr: ctrl.isAr,
      onSelectScreen: (idx) => ctrl.setProjectScreen(project.id, idx),
    );

    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              project.period,
              style: TextStyle(
                color: p.accentCyan,
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 4),
              decoration: BoxDecoration(
                color: p.accentIndigo.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(99),
                border: Border.all(
                  color: p.accentIndigo.withValues(alpha: 0.32),
                ),
              ),
              child: Text(
                project.badge.of(ctrl.isAr),
                style: TextStyle(
                  color: p.accentIndigo,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          project.title.of(ctrl.isAr),
          style: TextStyle(
            color: p.textPrimary,
            fontSize: 24,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          project.summary.of(ctrl.isAr),
          style: TextStyle(
            color: p.textSecondary,
            fontSize: 15,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 16),
        ...project.highlights.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 9),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 3),
                  child: Icon(
                    Icons.arrow_right_rounded,
                    size: 20,
                    color: p.accentCyan,
                  ),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    item.of(ctrl.isAr),
                    style: TextStyle(
                      color: p.textPrimary,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 7,
          runSpacing: 7,
          children: project.tags
              .map(
                (t) => Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: p.pillBg,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: p.borderSubtle),
                  ),
                  child: Text(
                    t,
                    style: TextStyle(
                      color: p.textSecondary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF0284C7),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(11),
                ),
              ),
              onPressed: () => ctrl.openExternalUrl(project.repoUrl),
              icon: const Icon(Icons.open_in_new_rounded, size: 16),
              label: Text(
                ctrl.tr('View Code on GitHub', 'الكود على GitHub'),
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: p.textPrimary,
                side: BorderSide(color: p.borderSubtle),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(11),
                ),
              ),
              onPressed: () => PhoneMockupWidget.showFullScreenImage(
                context,
                assetPath: activeScreen.assetPath,
                caption:
                    '${project.title.of(ctrl.isAr)} — ${activeScreen.label.of(ctrl.isAr)}',
              ),
              icon: const Icon(Icons.zoom_out_map_rounded, size: 16),
              label: Text(
                ctrl.tr('Full Screen Preview', 'تكبير الشاشة'),
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ],
    );

    return Container(
      padding: EdgeInsets.all(isWide ? 32 : 20),
      decoration: BoxDecoration(
        color: p.cardBg,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: p.borderSubtle),
      ),
      child: isWide
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(width: 310, child: mockup),
                const SizedBox(width: 36),
                Expanded(child: details),
              ],
            )
          : Column(
              children: [
                mockup,
                const SizedBox(height: 24),
                details,
              ],
            ),
    );
  }
}

class _MiniAppTile extends StatelessWidget {
  final MiniAppModel app;

  const _MiniAppTile({required this.app});

  @override
  Widget build(BuildContext context) {
    final ctrl = context.watch<PortfolioController>();
    final p = context.palette;

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => ctrl.openExternalUrl(app.repoUrl),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: p.pillBg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: p.borderSubtle),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: p.cardBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(app.emoji, style: const TextStyle(fontSize: 22)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          app.title,
                          style: TextStyle(
                            color: p.textPrimary,
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.north_east_rounded,
                        size: 16,
                        color: p.accentCyan,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    app.description.of(ctrl.isAr),
                    style: TextStyle(
                      color: p.textSecondary,
                      fontSize: 13,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

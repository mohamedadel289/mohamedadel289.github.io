import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../data/portfolio_repository.dart';
import '../../providers/portfolio_controller.dart';

class GlassNavbar extends StatelessWidget {
  final VoidCallback onOpenMobileDrawer;

  const GlassNavbar({super.key, required this.onOpenMobileDrawer});

  @override
  Widget build(BuildContext context) {
    final ctrl = context.watch<PortfolioController>();
    final p = context.palette;
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= 920;

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          height: 74,
          decoration: BoxDecoration(
            color: p.bgPrimary.withValues(alpha: 0.78),
            border: Border(bottom: BorderSide(color: p.borderSubtle)),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    // Brand
                    InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => ctrl.scrollToSection(ctrl.topKey),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              gradient: const LinearGradient(
                                colors: [Color(0xFF0284C7), Color(0xFF4F46E5)],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: p.accentCyan.withValues(alpha: 0.35),
                                  blurRadius: 14,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            alignment: Alignment.center,
                            child: const Text(
                              'MA',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 14.5,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Mohamed Adel',
                                style: TextStyle(
                                  color: p.textPrimary,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 15,
                                ),
                              ),
                              Row(
                                children: [
                                  Icon(
                                    Icons.flutter_dash_rounded,
                                    size: 13,
                                    color: p.accentCyan,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    ctrl.tr(
                                      'Flutter Developer',
                                      'مطور تطبيقات Flutter',
                                    ),
                                    style: TextStyle(
                                      color: p.accentCyan,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 11.5,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    if (isDesktop) ...[
                      _NavLink(
                        label: ctrl.tr('Projects', 'المشاريع'),
                        onTap: () => ctrl.scrollToSection(ctrl.projectsKey),
                      ),
                      _NavLink(
                        label: ctrl.tr('Architecture', 'المعمارية'),
                        onTap: () => ctrl.scrollToSection(ctrl.architectureKey),
                      ),
                      _NavLink(
                        label: ctrl.tr('Skills', 'المهارات'),
                        onTap: () => ctrl.scrollToSection(ctrl.skillsKey),
                      ),
                      _NavLink(
                        label: ctrl.tr('Education & Certs', 'التعليم والشهادات'),
                        onTap: () => ctrl.scrollToSection(ctrl.credentialsKey),
                      ),
                      _NavLink(
                        label: ctrl.tr('Contact', 'تواصل معي'),
                        onTap: () => ctrl.scrollToSection(ctrl.contactKey),
                      ),
                      const SizedBox(width: 12),
                    ],
                    // Language Toggle
                    _PillActionBtn(
                      onTap: ctrl.toggleLocale,
                      tooltip: 'Switch Language (EN / عربي)',
                      child: Text(
                        ctrl.isAr ? 'EN' : 'عربي',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 12.5,
                          color: p.textPrimary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Theme Toggle
                    _PillActionBtn(
                      onTap: ctrl.toggleTheme,
                      tooltip: 'Toggle Dark / Light Theme',
                      child: Icon(
                        ctrl.isDark
                            ? Icons.wb_sunny_outlined
                            : Icons.nightlight_round,
                        size: 18,
                        color: p.textPrimary,
                      ),
                    ),
                    if (isDesktop) ...[
                      const SizedBox(width: 10),
                      FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFF0284C7),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(11),
                          ),
                        ),
                        onPressed: () => ctrl.openExternalUrl(
                          PortfolioRepository.cvRelativeUrl,
                        ),
                        icon: const Icon(Icons.download_rounded, size: 17),
                        label: Text(
                          ctrl.tr('Resume PDF', 'تحميل الـ CV'),
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ] else ...[
                      const SizedBox(width: 6),
                      IconButton(
                        onPressed: onOpenMobileDrawer,
                        icon: Icon(Icons.menu_rounded, color: p.textPrimary),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _NavLink({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        foregroundColor: p.textSecondary,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
      child: Text(
        label,
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5),
      ),
    );
  }
}

class _PillActionBtn extends StatelessWidget {
  final VoidCallback onTap;
  final String tooltip;
  final Widget child;

  const _PillActionBtn({
    required this.onTap,
    required this.tooltip,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Tooltip(
      message: tooltip,
      child: InkWell(
        borderRadius: BorderRadius.circular(99),
        onTap: onTap,
        child: Container(
          height: 38,
          padding: const EdgeInsets.symmetric(horizontal: 13),
          decoration: BoxDecoration(
            color: p.pillBg,
            borderRadius: BorderRadius.circular(99),
            border: Border.all(color: p.borderSubtle),
          ),
          alignment: Alignment.center,
          child: child,
        ),
      ),
    );
  }
}

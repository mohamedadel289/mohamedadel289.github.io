import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../data/portfolio_repository.dart';
import '../../providers/portfolio_controller.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  void _copyEmail(BuildContext context, PortfolioController ctrl) {
    Clipboard.setData(const ClipboardData(text: PortfolioRepository.email));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        width: 420,
        backgroundColor: const Color(0xFF0F172A),
        content: Text(
          ctrl.tr(
            'Email copied: ${PortfolioRepository.email}',
            'تم نسخ الإيميل: ${PortfolioRepository.email}',
          ),
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = context.watch<PortfolioController>();
    final p = context.palette;
    final width = MediaQuery.sizeOf(context).width;
    final isWide = width >= 940;

    return Padding(
      key: ctrl.topKey,
      padding: const EdgeInsets.fromLTRB(20, 44, 20, 56),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1160),
          child: Column(
            children: [
              if (isWide)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 12,
                      child: _buildTextContent(context, ctrl, p),
                    ),
                    const SizedBox(width: 40),
                    Expanded(
                      flex: 9,
                      child: _buildProfileCard(context, ctrl, p),
                    ),
                  ],
                )
              else
                Column(
                  children: [
                    _buildTextContent(context, ctrl, p),
                    const SizedBox(height: 32),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 420),
                      child: _buildProfileCard(context, ctrl, p),
                    ),
                  ],
                ),
              const SizedBox(height: 44),
              _buildStatsStrip(context, ctrl, p, width),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextContent(
    BuildContext context,
    PortfolioController ctrl,
    PortfolioPalette p,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Live Status Pill + Built with Flutter Web Badge
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              decoration: BoxDecoration(
                color: p.accentEmerald.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(99),
                border: Border.all(
                  color: p.accentEmerald.withValues(alpha: 0.35),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: p.accentEmerald,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      ctrl.tr(
                        'Available for Junior Flutter Roles • Relocation & Remote',
                        'متاح لوظائف Junior Flutter • الانتقال أو العمل عن بُعد',
                      ),
                      style: TextStyle(
                        color: p.accentEmerald,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: p.accentCyan.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(99),
                border: Border.all(color: p.borderStrong),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.flutter_dash_rounded,
                    size: 15,
                    color: p.accentCyan,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    ctrl.tr('Built with Flutter Web', 'مبني بـ Flutter Web'),
                    style: TextStyle(
                      color: p.accentCyan,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          ctrl.tr('Hi, I’m Mohamed Adel —', 'أهلاً، أنا محمد عادل —'),
          style: TextStyle(
            color: p.textSecondary,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [Color(0xFF38BDF8), Color(0xFF6366F1), Color(0xFFA855F7)],
          ).createShader(bounds),
          child: Text(
            ctrl.tr(
              'Building Clean, Scalable Flutter Apps for Android, iOS & Web.',
              'أبني تطبيقات عصرية وقابلة للتوسع لـ Android و iOS والويب بـ Flutter.',
            ),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 40,
              height: 1.18,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.6,
            ),
          ),
        ),
        const SizedBox(height: 18),
        Text(
          ctrl.tr(
            'Junior Flutter Developer with a B.Sc. in Computers & Artificial Intelligence. I craft responsive cross-platform applications backed by clean MVVM & Repository architectures, Bloc/Cubit & Provider state management, RESTful APIs, and Firebase — accelerated by disciplined AI-assisted engineering.',
            'مطور تطبيقات Flutter حاصل على بكالوريوس الحاسبات والذكاء الاصطناعي. أطور تطبيقات متجاوبة بمعمارية نظيفة (MVVM & Repository Pattern) وإدارة حالة عبر Bloc/Cubit و Provider مع ربط REST APIs وخدمات Firebase، مدعوماً بأدوات الذكاء الاصطناعي مع مراجعة واختبار دقيق للكود.',
          ),
          style: TextStyle(
            color: p.textSecondary,
            fontSize: 16,
            height: 1.65,
          ),
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF0284C7),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 18,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
              onPressed: () => ctrl.scrollToSection(ctrl.projectsKey),
              icon: const Icon(Icons.phone_iphone_rounded, size: 19),
              label: Text(
                ctrl.tr('Explore Mobile Apps', 'استعرض التطبيقات'),
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
            ),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: p.textPrimary,
                side: BorderSide(color: p.borderStrong),
                backgroundColor: p.cardBg,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 18,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
              onPressed: () =>
                  ctrl.openExternalUrl(PortfolioRepository.cvRelativeUrl),
              icon: const Icon(Icons.description_outlined, size: 19),
              label: Text(
                ctrl.tr('View / Download CV', 'عرض / تحميل الـ CV'),
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            _SocialChip(
              icon: Icons.code_rounded,
              label: 'github.com/mohamedadel289',
              onTap: () => ctrl.openExternalUrl(PortfolioRepository.githubUrl),
            ),
            _SocialChip(
              icon: Icons.work_outline_rounded,
              label: 'LinkedIn',
              onTap: () =>
                  ctrl.openExternalUrl(PortfolioRepository.linkedinUrl),
            ),
            _SocialChip(
              icon: Icons.copy_rounded,
              label: ctrl.tr('Copy Email', 'نسخ الإيميل'),
              onTap: () => _copyEmail(context, ctrl),
            ),
            _SocialChip(
              icon: Icons.chat_bubble_outline_rounded,
              label: 'WhatsApp (@mohamedadel8887)',
              onTap: () =>
                  ctrl.openExternalUrl(PortfolioRepository.whatsappUrl),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProfileCard(
    BuildContext context,
    PortfolioController ctrl,
    PortfolioPalette p,
  ) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: p.cardBg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: p.borderSubtle),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 36,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: Column(
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    'assets/profile/mohamed-navy.jpg',
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                  ),
                  const Positioned(
                    top: 12,
                    left: 12,
                    child: _FloatingBadge(
                      dotColor: Color(0xFF38BDF8),
                      text: 'Flutter & Dart',
                    ),
                  ),
                  const Positioned(
                    top: 12,
                    right: 12,
                    child: _FloatingBadge(
                      dotColor: Color(0xFFA855F7),
                      text: 'Bloc / Cubit & MVVM',
                    ),
                  ),
                  const Positioned(
                    bottom: 12,
                    left: 12,
                    child: _FloatingBadge(
                      dotColor: Color(0xFFF59E0B),
                      text: 'Firebase & REST APIs',
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Mohamed Adel Abdelelaty',
                        style: TextStyle(
                          color: p.textPrimary,
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        ctrl.tr(
                          'B.Sc. Computers & AI • Qena, Egypt',
                          'بكالوريوس حاسبات وذكاء اصطناعي • قنا، مصر',
                        ),
                        style: TextStyle(
                          color: p.textSecondary,
                          fontSize: 12.5,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: p.accentCyan.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(99),
                    border: Border.all(color: p.borderStrong),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.verified_rounded,
                        size: 14,
                        color: p.accentCyan,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        ctrl.tr('Military: Completed', 'الخدمة العسكرية: مكتملة'),
                        style: TextStyle(
                          color: p.accentCyan,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsStrip(
    BuildContext context,
    PortfolioController ctrl,
    PortfolioPalette p,
    double width,
  ) {
    final items = [
      (
        '5+',
        ctrl.tr('Featured Flutter Apps', 'تطبيقات Flutter متكاملة'),
      ),
      (
        'Top Achiever',
        ctrl.tr('Route Flutter Diploma (2026)', 'من أوائل دبلومة Route (2026)'),
      ),
      (
        'MVVM & Bloc',
        ctrl.tr('Clean Layered Architecture', 'معمارية برمجية نظيفة'),
      ),
      (
        'AR / EN + Themes',
        ctrl.tr('Full l10n & Dark/Light UI', 'دعم كامل للعربية والوضع الليلي'),
      ),
    ];

    final isDesktop = width >= 840;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 22),
      decoration: BoxDecoration(
        color: p.cardBg,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: p.borderSubtle),
      ),
      child: isDesktop
          ? Row(
              children: items
                  .map(
                    (it) => Expanded(
                      child: _StatTile(value: it.$1, label: it.$2),
                    ),
                  )
                  .toList(),
            )
          : Wrap(
              spacing: 24,
              runSpacing: 18,
              children: items
                  .map(
                    (it) => SizedBox(
                      width: width >= 540 ? (width - 120) / 2 : double.infinity,
                      child: _StatTile(value: it.$1, label: it.$2),
                    ),
                  )
                  .toList(),
            ),
    );
  }
}

class _SocialChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _SocialChip({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return InkWell(
      borderRadius: BorderRadius.circular(99),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: p.cardBg,
          borderRadius: BorderRadius.circular(99),
          border: Border.all(color: p.borderSubtle),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: p.accentCyan),
            const SizedBox(width: 7),
            Text(
              label,
              style: TextStyle(
                color: p.textSecondary,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FloatingBadge extends StatelessWidget {
  final Color dotColor;
  final String text;

  const _FloatingBadge({required this.dotColor, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xD90B1121),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: Colors.white.withValues(alpha: 0.16)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final String value;
  final String label;

  const _StatTile({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [Color(0xFF38BDF8), Color(0xFF6366F1)],
          ).createShader(bounds),
          child: Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        const SizedBox(height: 3),
        Text(
          label,
          style: TextStyle(
            color: p.textSecondary,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

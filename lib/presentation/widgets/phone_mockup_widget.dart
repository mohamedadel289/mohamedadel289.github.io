import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../models/portfolio_models.dart';

class PhoneMockupWidget extends StatelessWidget {
  final ProjectModel project;
  final int activeIndex;
  final bool isAr;
  final ValueChanged<int> onSelectScreen;

  const PhoneMockupWidget({
    super.key,
    required this.project,
    required this.activeIndex,
    required this.isAr,
    required this.onSelectScreen,
  });

  static void showFullScreenImage(
    BuildContext context, {
    required String assetPath,
    required String caption,
  }) {
    showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.88),
      builder: (ctx) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(20),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: InteractiveViewer(
                        minScale: 0.8,
                        maxScale: 3.5,
                        child: Image.asset(
                          assetPath,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    caption,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
              Positioned(
                top: 0,
                right: 0,
                child: IconButton.filled(
                  style: IconButton.styleFrom(
                    backgroundColor: const Color(0xFF1E293B),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () => Navigator.of(ctx).pop(),
                  icon: const Icon(Icons.close_rounded),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final safeIdx =
        activeIndex < project.screens.length ? activeIndex : 0;
    final activeScreen = project.screens[safeIdx];
    final caption =
        '${project.title.of(isAr)} — ${activeScreen.label.of(isAr)}';

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Realistic Mobile Phone Frame
        MouseRegion(
          cursor: SystemMouseCursors.zoomIn,
          child: GestureDetector(
            onTap: () => showFullScreenImage(
              context,
              assetPath: activeScreen.assetPath,
              caption: caption,
            ),
            child: Container(
              width: 246,
              height: 505,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFF090D16),
                borderRadius: BorderRadius.circular(38),
                border: Border.all(
                  color: const Color(0xFF2B394F),
                  width: 3,
                ),
                boxShadow: [
                  BoxShadow(
                    color: p.accentCyan.withValues(alpha: 0.16),
                    blurRadius: 40,
                    offset: const Offset(0, 18),
                  ),
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.55),
                    blurRadius: 25,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 280),
                      child: Image.asset(
                        activeScreen.assetPath,
                        key: ValueKey(activeScreen.assetPath),
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                      ),
                    ),
                    if (activeScreen.overlay != null)
                      _MoviesOverlayWidget(
                        overlay: activeScreen.overlay!,
                        isAr: isAr,
                      ),
                    // Dynamic Island Notch
                    Align(
                      alignment: Alignment.topCenter,
                      child: Container(
                        margin: const EdgeInsets.only(top: 7),
                        width: 72,
                        height: 18,
                        decoration: BoxDecoration(
                          color: const Color(0xFF04060B),
                          borderRadius: BorderRadius.circular(99),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.08),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        // Interactive Screen Switcher Pills
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 6,
          runSpacing: 6,
          children: List.generate(project.screens.length, (idx) {
            final scr = project.screens[idx];
            final selected = idx == safeIdx;
            return InkWell(
              borderRadius: BorderRadius.circular(99),
              onTap: () => onSelectScreen(idx),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: selected
                      ? p.accentCyan.withValues(alpha: 0.16)
                      : p.pillBg,
                  borderRadius: BorderRadius.circular(99),
                  border: Border.all(
                    color: selected ? p.borderStrong : p.borderSubtle,
                  ),
                ),
                child: Text(
                  scr.label.of(isAr),
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: selected ? p.accentCyan : p.textSecondary,
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _MoviesOverlayWidget extends StatelessWidget {
  final ScreenOverlayInfo overlay;
  final bool isAr;

  const _MoviesOverlayWidget({required this.overlay, required this.isAr});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 24, 14, 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF080B14).withValues(alpha: 0.12),
            const Color(0xFF080B14).withValues(alpha: 0.68),
            const Color(0xFF080B14).withValues(alpha: 0.96),
          ],
          stops: const [0.0, 0.56, 1.0],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: const Color(0xFFF59E0B),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              overlay.badge,
              style: const TextStyle(
                color: Color(0xFF090D16),
                fontSize: 10,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            overlay.title.of(isAr),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w800,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            overlay.description.of(isAr),
            style: const TextStyle(
              color: Color(0xFFCBD5E1),
              fontSize: 11,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 7),
            decoration: BoxDecoration(
              color: const Color(0xFFF59E0B),
              borderRadius: BorderRadius.circular(9),
            ),
            alignment: Alignment.center,
            child: Text(
              overlay.cta.of(isAr),
              style: const TextStyle(
                color: Color(0xFF090D16),
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

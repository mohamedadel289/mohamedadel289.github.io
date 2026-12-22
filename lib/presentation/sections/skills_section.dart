import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../data/portfolio_repository.dart';
import '../../providers/portfolio_controller.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = context.watch<PortfolioController>();
    final p = context.palette;
    final width = MediaQuery.sizeOf(context).width;

    int columns = 1;
    if (width >= 1020) {
      columns = 3;
    } else if (width >= 680) {
      columns = 2;
    }

    return Padding(
      key: ctrl.skillsKey,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 64),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1160),
          child: Column(
            children: [
              Text(
                ctrl.tr('TECHNICAL TOOLKIT', 'المهارات التقنية'),
                style: TextStyle(
                  color: p.accentCyan,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                ctrl.tr('Skills & Technologies', 'التقنيات والأدوات'),
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: p.textPrimary,
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 36),
              LayoutBuilder(
                builder: (context, constraints) {
                  final spacing = 18.0;
                  final cardWidth = columns == 1
                      ? constraints.maxWidth
                      : (constraints.maxWidth - (spacing * (columns - 1))) /
                          columns;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: PortfolioRepository.skillCategories.map((cat) {
                      return SizedBox(
                        width: cardWidth,
                        child: Container(
                          padding: const EdgeInsets.all(22),
                          decoration: BoxDecoration(
                            color: p.cardBg,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: p.borderSubtle),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                cat.emoji,
                                style: const TextStyle(fontSize: 26),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                cat.title.of(ctrl.isAr),
                                style: TextStyle(
                                  color: p.textPrimary,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 14),
                              Wrap(
                                spacing: 7,
                                runSpacing: 7,
                                children: cat.skills.map((sk) {
                                  return Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: p.pillBg,
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(color: p.borderSubtle),
                                    ),
                                    child: Text(
                                      sk,
                                      style: TextStyle(
                                        color: p.textSecondary,
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

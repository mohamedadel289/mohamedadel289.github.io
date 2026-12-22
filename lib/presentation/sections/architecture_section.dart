import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../providers/portfolio_controller.dart';

class ArchitectureSection extends StatelessWidget {
  const ArchitectureSection({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = context.watch<PortfolioController>();
    final p = context.palette;
    final isWide = MediaQuery.sizeOf(context).width >= 900;

    return Container(
      key: ctrl.architectureKey,
      width: double.infinity,
      decoration: BoxDecoration(
        color: p.bgSecondary,
        border: Border.symmetric(
          horizontal: BorderSide(color: p.borderSubtle),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 64),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1160),
          child: Column(
            children: [
              Text(
                ctrl.tr('HOW I ENGINEER APPS', 'أسلوبي في هندسة التطبيقات'),
                style: TextStyle(
                  color: p.accentCyan,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                ctrl.tr(
                  'Clean Architecture & AI-Assisted Workflow',
                  'المعمارية النظيفة والتطوير المدعوم بالذكاء الاصطناعي',
                ),
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: p.textPrimary,
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 10),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: Text(
                  ctrl.tr(
                    'I prioritize readable, decoupled Dart code where UI stays reactive and business/data layers remain easy to test, swap, and maintain.',
                    'أركز على كتابة كود Dart مفصول الطبقات وسهل الصيانة والاختبار بحيث تبقى الواجهة سريعة ومنطق البيانات منظماً.',
                  ),
                  textAlign: TextAlign.center,
                  style: TextStyle(color: p.textSecondary, fontSize: 15),
                ),
              ),
              const SizedBox(height: 36),
              if (isWide)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _buildLayersCard(ctrl, p)),
                    const SizedBox(width: 24),
                    Expanded(child: _buildAiCard(ctrl, p)),
                  ],
                )
              else
                Column(
                  children: [
                    _buildLayersCard(ctrl, p),
                    const SizedBox(height: 20),
                    _buildAiCard(ctrl, p),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLayersCard(PortfolioController ctrl, PortfolioPalette p) {
    final layers = [
      (
        '01 • Presentation Layer',
        ctrl.tr(
          'Responsive Screens, Reusable Widgets, l10n (AR/EN) & Themes',
          'واجهات متجاوبة، Widgets قابلة لإعادة الاستخدام، تعدد اللغات والثيمات',
        ),
      ),
      (
        '02 • State & ViewModels',
        ctrl.tr(
          'Bloc / Cubit (flutter_bloc) & Provider ChangeNotifiers',
          'إدارة الحالة عبر Bloc / Cubit و Provider ViewModels',
        ),
      ),
      (
        '03 • Repository Contract',
        ctrl.tr(
          'Abstract Repository & Data-Source Decoupling',
          'فصل مصادر البيانات عبر Abstract Repository & Data-Source',
        ),
      ),
      (
        '04 • Remote & Local Data',
        ctrl.tr(
          'REST APIs (Dio / HTTP) • Firebase Auth & Firestore • SharedPreferences',
          'REST APIs (Dio / HTTP) • Firebase Auth & Firestore • SharedPreferences',
        ),
      ),
    ];

    return Container(
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: p.cardBg,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: p.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            ctrl.tr(
              'FLUTTER APPLICATION ARCHITECTURE',
              'معمارية تطبيقات FLUTTER',
            ),
            style: TextStyle(
              color: p.accentCyan,
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            ctrl.tr(
              'MVVM + Repository & Abstract Data-Source',
              'نمط MVVM + Repository & Abstract Data-Source',
            ),
            style: TextStyle(
              color: p.textPrimary,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            ctrl.tr(
              'Rather than coupling widgets directly to HTTP calls or Firebase SDKs, I structure features into clear layers so switching data sources stays effortless.',
              'بدلاً من ربط الواجهات مباشرة بطلبات الشبكة أو Firebase، أقسم كل ميزة إلى طبقات واضحة تسهل التوسع وتبديل مصادر البيانات.',
            ),
            style: TextStyle(
              color: p.textSecondary,
              fontSize: 14,
              height: 1.55,
            ),
          ),
          const SizedBox(height: 20),
          ...List.generate(layers.length, (i) {
            final item = layers[i];
            return Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(
                    color: p.pillBg,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: p.borderSubtle),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.$1,
                        style: TextStyle(
                          color: p.accentCyan,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        item.$2,
                        style: TextStyle(
                          color: p.textPrimary,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                if (i < layers.length - 1)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 18,
                      color: p.accentCyan,
                    ),
                  ),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildAiCard(PortfolioController ctrl, PortfolioPalette p) {
    final steps = [
      (
        '1',
        ctrl.tr(
          'Architect First, Prompt Precisely',
          'تصميم المعمارية أولاً ثم التوجيه الدقيق',
        ),
        ctrl.tr(
          'Define folder structure, state contracts, and edge cases before generating boilerplate or models.',
          'تحديد هيكل الملفات والحالات المتوقعة قبل توليد الكود المبدئي أو الـ Models.',
        ),
      ),
      (
        '2',
        ctrl.tr(
          'Line-by-Line Code Review & Refactoring',
          'مراجعة الكود سطراً بسطر (Code Review)',
        ),
        ctrl.tr(
          'Audit generated Dart code for null-safety, widget rebuild performance, and OOP Clean Code standards.',
          'فحص Null-Safety وأداء إعادة بناء الـ Widgets والالتزام بمعايير Clean Code.',
        ),
      ),
      (
        '3',
        ctrl.tr(
          'Security & Edge-Case Verification',
          'التحقق من الأمان والحالات الاستثنائية',
        ),
        ctrl.tr(
          'Verify Firestore owner-only rules, offline/fallback states (like Geolocator city fallbacks), and RTL/LTR layouts.',
          'اختبار قواعد حماية Firestore، وحالات انقطاع الموقع أو الشبكة، وتناسق واجهات RTL/LTR.',
        ),
      ),
    ];

    const tools = [
      'Cursor',
      'GitHub Copilot',
      'Claude Code',
      'Gemini',
      'Prompt Engineering',
    ];

    return Container(
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: p.cardBg,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: p.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            ctrl.tr('MODERN DEVELOPER VELOCITY', 'إنتاجية المطور الحديث'),
            style: TextStyle(
              color: p.accentCyan,
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            ctrl.tr(
              'Disciplined AI-Assisted Engineering',
              'استخدام احترافي منضبط لأدوات الذكاء الاصطناعي',
            ),
            style: TextStyle(
              color: p.textPrimary,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            ctrl.tr(
              'I leverage Cursor, GitHub Copilot, Claude Code, and Gemini daily to ship faster — while maintaining strict ownership over every line in the codebase.',
              'أستخدم Cursor و Copilot و Claude Code و Gemini يومياً لتسريع الإنجاز، مع مراجعة واختبار وإعادة هيكلة كل سطر كود بنفسي.',
            ),
            style: TextStyle(
              color: p.textSecondary,
              fontSize: 14,
              height: 1.55,
            ),
          ),
          const SizedBox(height: 22),
          ...steps.map(
            (st) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(9),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF0284C7), Color(0xFF4F46E5)],
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      st.$1,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 13,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          st.$2,
                          style: TextStyle(
                            color: p.textPrimary,
                            fontWeight: FontWeight.w800,
                            fontSize: 14.5,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          st.$3,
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
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 7,
            runSpacing: 7,
            children: tools
                .map(
                  (t) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: p.accentCyan.withValues(alpha: 0.11),
                      borderRadius: BorderRadius.circular(99),
                      border: Border.all(color: p.borderStrong),
                    ),
                    child: Text(
                      t,
                      style: TextStyle(
                        color: p.accentCyan,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

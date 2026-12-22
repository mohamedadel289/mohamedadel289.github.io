import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../data/portfolio_repository.dart';
import '../../providers/portfolio_controller.dart';
import '../widgets/phone_mockup_widget.dart';

class CredentialsSection extends StatelessWidget {
  const CredentialsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = context.watch<PortfolioController>();
    final p = context.palette;
    final isWide = MediaQuery.sizeOf(context).width >= 900;

    return Container(
      key: ctrl.credentialsKey,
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
                ctrl.tr(
                  'ACADEMIC & PROFESSIONAL CREDENTIALS',
                  'المؤهلات الأكاديمية والمهنية',
                ),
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
                  'Education & Certifications',
                  'التعليم والشهادات المعتمدة',
                ),
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: p.textPrimary,
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 36),
              if (isWide)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 10, child: _buildDegreeCard(ctrl, p)),
                    const SizedBox(width: 24),
                    Expanded(
                      flex: 11,
                      child: _buildCertificateCard(context, ctrl, p),
                    ),
                  ],
                )
              else
                Column(
                  children: [
                    _buildDegreeCard(ctrl, p),
                    const SizedBox(height: 20),
                    _buildCertificateCard(context, ctrl, p),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDegreeCard(PortfolioController ctrl, PortfolioPalette p) {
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '2019 – 2024',
                style: TextStyle(
                  color: p.accentCyan,
                  fontWeight: FontWeight.w800,
                  fontSize: 13.5,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: p.pillBg,
                  borderRadius: BorderRadius.circular(99),
                  border: Border.all(color: p.borderSubtle),
                ),
                child: Text(
                  ctrl.tr('Bachelor’s Degree', 'درجة البكالوريوس'),
                  style: TextStyle(
                    color: p.textSecondary,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            ctrl.tr(
              'Bachelor of Computers and Artificial Intelligence',
              'بكالوريوس الحاسبات والذكاء الاصطناعي',
            ),
            style: TextStyle(
              color: p.textPrimary,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            ctrl.tr(
              'Medical Informatics Department • Capital University',
              'قسم المعلوماتية الطبية • جامعة العاصمة (Capital University)',
            ),
            style: TextStyle(
              color: p.accentCyan,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            ctrl.tr(
              'Solid academic foundation in Object-Oriented Programming, Data Structures, Algorithms, Software Engineering, Databases, and Artificial Intelligence concepts.',
              'تأسيس أكاديمي قوي في البرمجة كائنية التوجه (OOP)، هياكل البيانات، الخوارزميات، هندسة البرمجيات، قواعد البيانات، والذكاء الاصطناعي.',
            ),
            style: TextStyle(
              color: p.textSecondary,
              fontSize: 14,
              height: 1.55,
            ),
          ),
          const SizedBox(height: 18),
          Divider(color: p.borderSubtle),
          const SizedBox(height: 12),
          _MetaLine(
            label: ctrl.tr('Military Service:', 'الخدمة العسكرية:'),
            value: ctrl.tr('Completed', 'مكتملة (أدى الخدمة)'),
          ),
          const SizedBox(height: 8),
          _MetaLine(
            label: ctrl.tr('Languages:', 'اللغات:'),
            value: ctrl.tr(
              'Arabic (Native) • English (Upper-Intermediate)',
              'العربية (اللغة الأم) • الإنجليزية (فوق المتوسط)',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCertificateCard(
    BuildContext context,
    PortfolioController ctrl,
    PortfolioPalette p,
  ) {
    const certAsset = 'assets/cert/route-flutter-certificate.png';
    const certCaption =
        'Route Academy — Flutter Development Diploma (Top Achiever Certificate)';

    return Container(
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: p.cardBg,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: p.borderStrong),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '2026',
                style: TextStyle(
                  color: p.accentCyan,
                  fontWeight: FontWeight.w800,
                  fontSize: 13.5,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: p.accentAmber.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(99),
                  border: Border.all(
                    color: p.accentAmber.withValues(alpha: 0.4),
                  ),
                ),
                child: Text(
                  ctrl.tr('★ Top Achiever Award', '★ جائزة التفوق والأوائل'),
                  style: TextStyle(
                    color: p.accentAmber,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            ctrl.tr(
              'Flutter Development Diploma — Route Academy',
              'دبلومة تطوير تطبيقات Flutter — Route Academy',
            ),
            style: TextStyle(
              color: p.textPrimary,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            ctrl.tr(
              'Certificate of Achievement for Outstanding Performance',
              'شهادة تقدير للأداء المتميز والترتيب ضمن أوائل الدبلومة',
            ),
            style: TextStyle(
              color: p.accentCyan,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            ctrl.tr(
              'Awarded for ranking among the top achievers in the diploma after building multiple production-structured mobile applications using Flutter, Dart, Bloc/Cubit, MVVM, REST APIs, and Firebase.',
              'حصلت على شهادة التفوق ضمن أوائل الدفعة بعد بناء عدة تطبيقات متكاملة باستخدام Flutter و Dart و Bloc/Cubit و MVVM و REST APIs و Firebase.',
            ),
            style: TextStyle(
              color: p.textSecondary,
              fontSize: 14,
              height: 1.55,
            ),
          ),
          const SizedBox(height: 18),
          Divider(color: p.borderSubtle),
          const SizedBox(height: 14),
          Wrap(
            spacing: 16,
            runSpacing: 14,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              MouseRegion(
                cursor: SystemMouseCursors.zoomIn,
                child: GestureDetector(
                  onTap: () => PhoneMockupWidget.showFullScreenImage(
                    context,
                    assetPath: certAsset,
                    caption: certCaption,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: SizedBox(
                      width: 170,
                      height: 115,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.asset(certAsset, fit: BoxFit.cover),
                          Align(
                            alignment: Alignment.bottomCenter,
                            child: Container(
                              width: double.infinity,
                              color: Colors.black.withValues(alpha: 0.72),
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Text(
                                ctrl.tr('Click to Enlarge', 'اضغط للتكبير'),
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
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
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF0284C7),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () => PhoneMockupWidget.showFullScreenImage(
                      context,
                      assetPath: certAsset,
                      caption: certCaption,
                    ),
                    icon: const Icon(Icons.visibility_outlined, size: 17),
                    label: Text(
                      ctrl.tr('Preview Certificate', 'معاينة الشهادة'),
                    ),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: () => ctrl.openExternalUrl(
                      PortfolioRepository.certificateDriveUrl,
                    ),
                    icon: const Icon(Icons.verified_outlined, size: 17),
                    label: Text(
                      ctrl.tr(
                        'Verify on Google Drive',
                        'التحقق عبر Google Drive',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetaLine extends StatelessWidget {
  final String label;
  final String value;

  const _MetaLine({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return RichText(
      text: TextSpan(
        style: TextStyle(fontSize: 13.5, color: p.textSecondary),
        children: [
          TextSpan(
            text: '$label ',
            style: TextStyle(
              color: p.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
          TextSpan(text: value),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../data/portfolio_repository.dart';
import '../../providers/portfolio_controller.dart';

class ContactFooterSection extends StatefulWidget {
  const ContactFooterSection({super.key});

  @override
  State<ContactFooterSection> createState() => _ContactFooterSectionState();
}

class _ContactFooterSectionState extends State<ContactFooterSection> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _subjectCtrl = TextEditingController();
  final _msgCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _subjectCtrl.dispose();
    _msgCtrl.dispose();
    super.dispose();
  }

  void _sendViaEmail(PortfolioController ctrl) {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final name = _nameCtrl.text.trim();
    final subject = _subjectCtrl.text.trim();
    final msg = _msgCtrl.text.trim();

    final uri = Uri(
      scheme: 'mailto',
      path: PortfolioRepository.email,
      queryParameters: {
        'subject': '$subject — from $name',
        'body': '$msg\n\n— $name',
      },
    );
    ctrl.openExternalUrl(uri.toString());
  }

  void _sendViaWhatsApp(PortfolioController ctrl) {
    final name = _nameCtrl.text.trim().isEmpty
        ? 'Recruiter'
        : _nameCtrl.text.trim();
    final subject = _subjectCtrl.text.trim().isEmpty
        ? 'Flutter Developer Opportunity'
        : _subjectCtrl.text.trim();
    final msg = _msgCtrl.text.trim().isEmpty
        ? 'Hi Mohamed, I viewed your Flutter Web portfolio and would like to connect.'
        : _msgCtrl.text.trim();

    final text = '*$subject*\nFrom: $name\n\n$msg';
    final separator = PortfolioRepository.whatsappUrl.contains('?') ? '&' : '?';
    final url =
        '${PortfolioRepository.whatsappUrl}${separator}text=${Uri.encodeComponent(text)}';
    ctrl.openExternalUrl(url);
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = context.watch<PortfolioController>();
    final p = context.palette;
    final isWide = MediaQuery.sizeOf(context).width >= 900;

    return Column(
      key: ctrl.contactKey,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 64),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1160),
              child: Container(
                padding: EdgeInsets.all(isWide ? 36 : 22),
                decoration: BoxDecoration(
                  color: p.cardBg,
                  borderRadius: BorderRadius.circular(26),
                  border: Border.all(color: p.borderSubtle),
                ),
                child: isWide
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 11, child: _buildInfo(ctrl, p)),
                          const SizedBox(width: 32),
                          Expanded(flex: 10, child: _buildForm(ctrl, p)),
                        ],
                      )
                    : Column(
                        children: [
                          _buildInfo(ctrl, p),
                          const SizedBox(height: 28),
                          _buildForm(ctrl, p),
                        ],
                      ),
              ),
            ),
          ),
        ),
        // Footer
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          decoration: BoxDecoration(
            border: Border(top: BorderSide(color: p.borderSubtle)),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1160),
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 16,
                runSpacing: 12,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.flutter_dash_rounded,
                        size: 18,
                        color: p.accentCyan,
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          ctrl.tr(
                            '© ${DateTime.now().year} Mohamed Adel Abdelelaty • Built with Flutter Web',
                            '© ${DateTime.now().year} محمد عادل عبدالعاطي • مبني بالكامل بـ Flutter Web',
                          ),
                          style: TextStyle(
                            color: p.textSecondary,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Wrap(
                    spacing: 16,
                    children: [
                      TextButton(
                        onPressed: () =>
                            ctrl.openExternalUrl(PortfolioRepository.githubUrl),
                        child: const Text('GitHub'),
                      ),
                      TextButton(
                        onPressed: () => ctrl.openExternalUrl(
                          PortfolioRepository.linkedinUrl,
                        ),
                        child: const Text('LinkedIn'),
                      ),
                      TextButton(
                        onPressed: () => ctrl.openExternalUrl(
                          PortfolioRepository.cvRelativeUrl,
                        ),
                        child: Text(ctrl.tr('Resume PDF', 'الـ CV')),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInfo(PortfolioController ctrl, PortfolioPalette p) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          ctrl.tr('LET’S WORK TOGETHER', 'لنتواصل ونعمل معاً'),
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
            'Ready to Join Your Mobile Team',
            'جاهز للانضمام لفريق تطوير الموبايل لديكم',
          ),
          style: TextStyle(
            color: p.textPrimary,
            fontSize: 28,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          ctrl.tr(
            'Looking for a motivated Junior Flutter Developer who writes clean architecture, ships polished UIs, and collaborates smoothly with Git feature-branch workflows? Reach out anytime!',
            'تبحث عن مطور Junior Flutter شغوف يكتب كوداً نظيفاً ويبني واجهات متقنة ويعمل بسلاسة مع فرق Git؟ تواصل معي في أي وقت!',
          ),
          style: TextStyle(
            color: p.textSecondary,
            fontSize: 14.5,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 22),
        _ChannelTile(
          icon: Icons.mail_outline_rounded,
          label: ctrl.tr('Email', 'البريد الإلكتروني'),
          value: PortfolioRepository.email,
          onTap: () =>
              ctrl.openExternalUrl('mailto:${PortfolioRepository.email}'),
        ),
        const SizedBox(height: 10),
        _ChannelTile(
          icon: Icons.chat_outlined,
          label: ctrl.tr('Phone / WhatsApp', 'الهاتف / واتساب'),
          value: PortfolioRepository.phoneDisplay,
          forceLtr: true,
          onTap: () => ctrl.openExternalUrl(PortfolioRepository.whatsappUrl),
        ),
        const SizedBox(height: 10),
        _ChannelTile(
          icon: Icons.work_outline_rounded,
          label: 'LinkedIn',
          value: 'linkedin.com/in/mohamed-adel-abdel-elaty',
          onTap: () => ctrl.openExternalUrl(PortfolioRepository.linkedinUrl),
        ),
        const SizedBox(height: 10),
        _ChannelTile(
          icon: Icons.location_on_outlined,
          label: ctrl.tr('Location & Mobility', 'الموقع وإمكانية الانتقال'),
          value: ctrl.tr(
            'Qena, Egypt • Open to Relocation (Cairo / Alex / Gulf) & Remote',
            'قنا، مصر • متاح للانتقال (القاهرة / الإسكندرية / الخليج) والعمل عن بُعد',
          ),
        ),
      ],
    );
  }

  Widget _buildForm(PortfolioController ctrl, PortfolioPalette p) {
    InputDecoration fieldDeco(String label, String hint) {
      return InputDecoration(
        labelText: label,
        hintText: hint,
        filled: true,
        fillColor: p.bgPrimary,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: p.borderSubtle),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: p.borderSubtle),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: p.pillBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: p.borderSubtle),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              ctrl.tr('Send a Quick Message', 'أرسل رسالة سريعة'),
              style: TextStyle(
                color: p.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nameCtrl,
              decoration: fieldDeco(
                ctrl.tr('Your Name / Company', 'الاسم / الشركة'),
                ctrl.tr('e.g., Ahmed — Tech Lead', 'مثال: أحمد — Tech Lead'),
              ),
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? ctrl.tr('Required', 'مطلوب')
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _subjectCtrl,
              decoration: fieldDeco(
                ctrl.tr('Opportunity / Subject', 'المسمى الوظيفي / الموضوع'),
                ctrl.tr('Junior Flutter Developer Role', 'فرصة عمل Flutter'),
              ),
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? ctrl.tr('Required', 'مطلوب')
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _msgCtrl,
              maxLines: 4,
              decoration: fieldDeco(
                ctrl.tr('Message', 'الرسالة'),
                ctrl.tr(
                  'Hi Mohamed, we would love to schedule an interview...',
                  'أهلاً محمد، نود تحديد موعد مقابلة عمل...',
                ),
              ),
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? ctrl.tr('Required', 'مطلوب')
                  : null,
            ),
            const SizedBox(height: 16),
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
                  ),
                  onPressed: () => _sendViaEmail(ctrl),
                  icon: const Icon(Icons.send_rounded, size: 16),
                  label: Text(
                    ctrl.tr('Send via Email', 'إرسال عبر الإيميل'),
                  ),
                ),
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                  onPressed: () => _sendViaWhatsApp(ctrl),
                  icon: const Icon(Icons.chat_bubble_outline_rounded, size: 16),
                  label: Text(
                    ctrl.tr('Send via WhatsApp', 'إرسال عبر واتساب'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ChannelTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;
  final bool forceLtr;

  const _ChannelTile({
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
    this.forceLtr = false,
  });

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: p.pillBg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: p.borderSubtle),
        ),
        child: Row(
          children: [
            Icon(icon, color: p.accentCyan, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(color: p.textSecondary, fontSize: 12),
                  ),
                  Directionality(
                    textDirection:
                        forceLtr ? TextDirection.ltr : Directionality.of(context),
                    child: Text(
                      value,
                      style: TextStyle(
                        color: p.textPrimary,
                        fontWeight: FontWeight.w700,
                        fontSize: 13.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (onTap != null)
              Icon(Icons.north_east_rounded, size: 15, color: p.textSecondary),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'data/portfolio_repository.dart';
import 'presentation/sections/architecture_section.dart';
import 'presentation/sections/contact_footer_section.dart';
import 'presentation/sections/credentials_section.dart';
import 'presentation/sections/hero_section.dart';
import 'presentation/sections/projects_section.dart';
import 'presentation/sections/skills_section.dart';
import 'presentation/widgets/glass_navbar.dart';
import 'providers/portfolio_controller.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (_) => PortfolioController(),
      child: const MohamedAdelPortfolioApp(),
    ),
  );
}

class MohamedAdelPortfolioApp extends StatelessWidget {
  const MohamedAdelPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = context.watch<PortfolioController>();

    return MaterialApp(
      title: 'Mohamed Adel Abdelelaty | Flutter Developer',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ctrl.themeMode,
      locale: ctrl.locale,
      supportedLocales: const [
        Locale('en'),
        Locale('ar'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: const PortfolioHomeScreen(),
    );
  }
}

class PortfolioHomeScreen extends StatefulWidget {
  const PortfolioHomeScreen({super.key});

  @override
  State<PortfolioHomeScreen> createState() => _PortfolioHomeScreenState();
}

class _PortfolioHomeScreenState extends State<PortfolioHomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final ctrl = context.watch<PortfolioController>();
    final p = context.palette;

    return Scaffold(
      key: _scaffoldKey,
      endDrawer: _buildMobileDrawer(context, ctrl, p),
      body: Stack(
        children: [
          // Ambient Background Glows
          Positioned(
            top: -140,
            left: -100,
            child: IgnorePointer(
              child: Container(
                width: 420,
                height: 420,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      p.accentCyan.withValues(alpha: 0.14),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -160,
            right: -100,
            child: IgnorePointer(
              child: Container(
                width: 460,
                height: 460,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      p.accentIndigo.withValues(alpha: 0.13),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
          // Main Scrollable Content
          Column(
            children: [
              GlassNavbar(
                onOpenMobileDrawer: () =>
                    _scaffoldKey.currentState?.openEndDrawer(),
              ),
              const Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      HeroSection(),
                      ProjectsSection(),
                      ArchitectureSection(),
                      SkillsSection(),
                      CredentialsSection(),
                      ContactFooterSection(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMobileDrawer(
    BuildContext context,
    PortfolioController ctrl,
    PortfolioPalette p,
  ) {
    void navTo(GlobalKey key) {
      Navigator.of(context).pop();
      Future.delayed(
        const Duration(milliseconds: 220),
        () => ctrl.scrollToSection(key),
      );
    }

    return Drawer(
      backgroundColor: p.bgSecondary,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Mohamed Adel',
                style: TextStyle(
                  color: p.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                ctrl.tr('Flutter Developer', 'مطور تطبيقات Flutter'),
                style: TextStyle(color: p.accentCyan, fontSize: 13),
              ),
              const SizedBox(height: 20),
              ListTile(
                leading: const Icon(Icons.apps_rounded),
                title: Text(ctrl.tr('Projects', 'المشاريع')),
                onTap: () => navTo(ctrl.projectsKey),
              ),
              ListTile(
                leading: const Icon(Icons.account_tree_rounded),
                title: Text(ctrl.tr('Architecture', 'المعمارية')),
                onTap: () => navTo(ctrl.architectureKey),
              ),
              ListTile(
                leading: const Icon(Icons.bolt_rounded),
                title: Text(ctrl.tr('Skills', 'المهارات')),
                onTap: () => navTo(ctrl.skillsKey),
              ),
              ListTile(
                leading: const Icon(Icons.school_outlined),
                title: Text(ctrl.tr('Education & Certs', 'التعليم والشهادات')),
                onTap: () => navTo(ctrl.credentialsKey),
              ),
              ListTile(
                leading: const Icon(Icons.mail_outline_rounded),
                title: Text(ctrl.tr('Contact', 'تواصل معي')),
                onTap: () => navTo(ctrl.contactKey),
              ),
              const Spacer(),
              FilledButton.icon(
                onPressed: () =>
                    ctrl.openExternalUrl(PortfolioRepository.cvRelativeUrl),
                icon: const Icon(Icons.download_rounded),
                label: Text(ctrl.tr('Resume PDF', 'تحميل الـ CV')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

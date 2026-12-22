import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/portfolio_repository.dart';
import '../models/portfolio_models.dart';

class PortfolioController extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.dark;
  Locale _locale = const Locale('en');
  String _selectedFilter = 'all';
  final Map<String, int> _activeScreenByProject = {};

  final GlobalKey topKey = GlobalKey();
  final GlobalKey projectsKey = GlobalKey();
  final GlobalKey architectureKey = GlobalKey();
  final GlobalKey skillsKey = GlobalKey();
  final GlobalKey credentialsKey = GlobalKey();
  final GlobalKey contactKey = GlobalKey();

  ThemeMode get themeMode => _themeMode;
  Locale get locale => _locale;
  bool get isDark => _themeMode == ThemeMode.dark;
  bool get isAr => _locale.languageCode == 'ar';
  String get selectedFilter => _selectedFilter;

  String tr(String en, String ar) => isAr ? ar : en;

  void toggleTheme() {
    _themeMode = isDark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }

  void toggleLocale() {
    _locale = isAr ? const Locale('en') : const Locale('ar');
    notifyListeners();
  }

  void setFilter(String filter) {
    if (_selectedFilter == filter) return;
    _selectedFilter = filter;
    notifyListeners();
  }

  int activeScreenIndex(String projectId) =>
      _activeScreenByProject[projectId] ?? 0;

  void setProjectScreen(String projectId, int index) {
    if (_activeScreenByProject[projectId] == index) return;
    _activeScreenByProject[projectId] = index;
    notifyListeners();
  }

  List<ProjectModel> get filteredProjects {
    if (_selectedFilter == 'all') {
      return PortfolioRepository.featuredProjects;
    }
    return PortfolioRepository.featuredProjects
        .where((p) => p.categories.contains(_selectedFilter))
        .toList();
  }

  void scrollToSection(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 550),
        curve: Curves.easeOutCubic,
      );
    }
  }

  Future<void> openExternalUrl(String url) async {
    final uri = Uri.parse(url);
    await launchUrl(uri, mode: LaunchMode.platformDefault);
  }
}

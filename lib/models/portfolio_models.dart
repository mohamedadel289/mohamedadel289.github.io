import 'package:flutter/material.dart';

class LocalizedText {
  final String en;
  final String ar;

  const LocalizedText({required this.en, required this.ar});

  String of(bool isAr) => isAr ? ar : en;
}

class ScreenOverlayInfo {
  final String badge;
  final LocalizedText title;
  final LocalizedText description;
  final LocalizedText cta;

  const ScreenOverlayInfo({
    required this.badge,
    required this.title,
    required this.description,
    required this.cta,
  });
}

class AppScreenItem {
  final LocalizedText label;
  final String assetPath;
  final Color statusBarColor;
  final Color bottomBarColor;
  final bool darkStatusIcons;
  final BoxFit imageFit;
  final ScreenOverlayInfo? overlay;

  const AppScreenItem({
    required this.label,
    required this.assetPath,
    this.statusBarColor = const Color(0xFF0E1117),
    this.bottomBarColor = const Color(0xFF0E1117),
    this.darkStatusIcons = false,
    this.imageFit = BoxFit.fill,
    this.overlay,
  });
}

class ProjectModel {
  final String id;
  final List<String> categories;
  final String period;
  final String repoUrl;
  final LocalizedText badge;
  final LocalizedText title;
  final LocalizedText summary;
  final List<LocalizedText> highlights;
  final List<String> tags;
  final List<AppScreenItem> screens;

  const ProjectModel({
    required this.id,
    required this.categories,
    required this.period,
    required this.repoUrl,
    required this.badge,
    required this.title,
    required this.summary,
    required this.highlights,
    required this.tags,
    required this.screens,
  });
}

class MiniAppModel {
  final String title;
  final String repoUrl;
  final String emoji;
  final LocalizedText description;

  const MiniAppModel({
    required this.title,
    required this.repoUrl,
    required this.emoji,
    required this.description,
  });
}

class SkillCategoryModel {
  final String emoji;
  final LocalizedText title;
  final List<String> skills;

  const SkillCategoryModel({
    required this.emoji,
    required this.title,
    required this.skills,
  });
}

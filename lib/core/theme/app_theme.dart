import 'package:flutter/material.dart';

@immutable
class PortfolioPalette extends ThemeExtension<PortfolioPalette> {
  final Color bgPrimary;
  final Color bgSecondary;
  final Color cardBg;
  final Color pillBg;
  final Color borderSubtle;
  final Color borderStrong;
  final Color textPrimary;
  final Color textSecondary;
  final Color accentCyan;
  final Color accentIndigo;
  final Color accentEmerald;
  final Color accentAmber;

  const PortfolioPalette({
    required this.bgPrimary,
    required this.bgSecondary,
    required this.cardBg,
    required this.pillBg,
    required this.borderSubtle,
    required this.borderStrong,
    required this.textPrimary,
    required this.textSecondary,
    required this.accentCyan,
    required this.accentIndigo,
    required this.accentEmerald,
    required this.accentAmber,
  });

  static const dark = PortfolioPalette(
    bgPrimary: Color(0xFF060913),
    bgSecondary: Color(0xFF0B1121),
    cardBg: Color(0xFF0F172A),
    pillBg: Color(0xFF1E293B),
    borderSubtle: Color(0x2694A3B8),
    borderStrong: Color(0x6638BDF8),
    textPrimary: Color(0xFFF8FAFC),
    textSecondary: Color(0xFF94A3B8),
    accentCyan: Color(0xFF38BDF8),
    accentIndigo: Color(0xFF6366F1),
    accentEmerald: Color(0xFF10B981),
    accentAmber: Color(0xFFF59E0B),
  );

  static const light = PortfolioPalette(
    bgPrimary: Color(0xFFF8FAFC),
    bgSecondary: Color(0xFFEEF2F9),
    cardBg: Color(0xFFFFFFFF),
    pillBg: Color(0xFFF1F5F9),
    borderSubtle: Color(0x1A0F172A),
    borderStrong: Color(0x660284C7),
    textPrimary: Color(0xFF0F172A),
    textSecondary: Color(0xFF475569),
    accentCyan: Color(0xFF0284C7),
    accentIndigo: Color(0xFF4F46E5),
    accentEmerald: Color(0xFF059669),
    accentAmber: Color(0xFFD97706),
  );

  @override
  PortfolioPalette copyWith({
    Color? bgPrimary,
    Color? bgSecondary,
    Color? cardBg,
    Color? pillBg,
    Color? borderSubtle,
    Color? borderStrong,
    Color? textPrimary,
    Color? textSecondary,
    Color? accentCyan,
    Color? accentIndigo,
    Color? accentEmerald,
    Color? accentAmber,
  }) {
    return PortfolioPalette(
      bgPrimary: bgPrimary ?? this.bgPrimary,
      bgSecondary: bgSecondary ?? this.bgSecondary,
      cardBg: cardBg ?? this.cardBg,
      pillBg: pillBg ?? this.pillBg,
      borderSubtle: borderSubtle ?? this.borderSubtle,
      borderStrong: borderStrong ?? this.borderStrong,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      accentCyan: accentCyan ?? this.accentCyan,
      accentIndigo: accentIndigo ?? this.accentIndigo,
      accentEmerald: accentEmerald ?? this.accentEmerald,
      accentAmber: accentAmber ?? this.accentAmber,
    );
  }

  @override
  PortfolioPalette lerp(ThemeExtension<PortfolioPalette>? other, double t) {
    if (other is! PortfolioPalette) return this;
    return PortfolioPalette(
      bgPrimary: Color.lerp(bgPrimary, other.bgPrimary, t)!,
      bgSecondary: Color.lerp(bgSecondary, other.bgSecondary, t)!,
      cardBg: Color.lerp(cardBg, other.cardBg, t)!,
      pillBg: Color.lerp(pillBg, other.pillBg, t)!,
      borderSubtle: Color.lerp(borderSubtle, other.borderSubtle, t)!,
      borderStrong: Color.lerp(borderStrong, other.borderStrong, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      accentCyan: Color.lerp(accentCyan, other.accentCyan, t)!,
      accentIndigo: Color.lerp(accentIndigo, other.accentIndigo, t)!,
      accentEmerald: Color.lerp(accentEmerald, other.accentEmerald, t)!,
      accentAmber: Color.lerp(accentAmber, other.accentAmber, t)!,
    );
  }
}

class AppTheme {
  static ThemeData get darkTheme {
    const p = PortfolioPalette.dark;
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Cairo',
      brightness: Brightness.dark,
      scaffoldBackgroundColor: p.bgPrimary,
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFF38BDF8),
        secondary: Color(0xFF6366F1),
        surface: Color(0xFF0F172A),
      ),
      extensions: const [p],
    );
  }

  static ThemeData get lightTheme {
    const p = PortfolioPalette.light;
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Cairo',
      brightness: Brightness.light,
      scaffoldBackgroundColor: p.bgPrimary,
      colorScheme: const ColorScheme.light(
        primary: Color(0xFF0284C7),
        secondary: Color(0xFF4F46E5),
        surface: Color(0xFFFFFFFF),
      ),
      extensions: const [p],
    );
  }
}

extension PaletteContext on BuildContext {
  PortfolioPalette get palette =>
      Theme.of(this).extension<PortfolioPalette>() ?? PortfolioPalette.dark;
}

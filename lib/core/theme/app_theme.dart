import 'package:flutter/material.dart';

// app tokens
@immutable
class AppTokens extends ThemeExtension<AppTokens> {
  const AppTokens({
    required this.unreadSurface,
    required this.unreadAccent,
    required this.readSurface,
    required this.border,
    required this.skeleton,
    required this.primaryText,
    required this.solidAccent,
    required this.onSolidAccent,
    required this.badge,
    required this.onBadge,
    required this.chipBg,
    required this.chipBorder,
    required this.chipText,
    required this.newPillBg,
    required this.newPillFg,
    required this.classesContainer,
    required this.classesIcon,
    required this.generalContainer,
    required this.generalIcon,
    required this.successContainer,
    required this.successIcon,
    required this.snackbarBg,
    required this.snackbarFg,
    required this.snackbarAction,
  });

  final Color unreadSurface;
  final Color unreadAccent;
  final Color readSurface;
  final Color border;
  final Color skeleton;
  final Color primaryText; // AA cyan
  final Color solidAccent; // accent fill
  final Color onSolidAccent;
  final Color badge; // unread count badge
  final Color onBadge;
  final Color chipBg; // filter pill
  final Color chipBorder;
  final Color chipText;
  final Color newPillBg; // soft "New" cue
  final Color newPillFg;
  final Color classesContainer; // classes tile
  final Color classesIcon;
  final Color generalContainer; // general tile
  final Color generalIcon;
  final Color successContainer; // caught-up state
  final Color successIcon;
  final Color snackbarBg;
  final Color snackbarFg;
  final Color snackbarAction;

  final double xs = 4;
  final double sm = 8;
  final double md = 16;
  final double lg = 24;
  final double radius = 14;

  @override
  AppTokens copyWith() => this;

  @override
  AppTokens lerp(ThemeExtension<AppTokens>? other, double t) =>
      t < 0.5 || other is! AppTokens ? this : other;
}

extension TokensX on BuildContext {
  AppTokens get tokens => Theme.of(this).extension<AppTokens>()!;
}

abstract final class AppTheme {
  static const _cyan = Color(0xFF0891B2);
  static const _deepCyan = Color(0xFF0E7490); // AA color
  static const _tint = Color(0xFFE6F6FA);
  static const _ink = Color(0xFF0F2530);
  static const _danger = Color(0xFFE5484D);
  static const _badgeLight = Color(0xFFD23B47); // badge red
  static const _amber = Color(0xFFFFB224);
  static const _slate = Color(0xFF55676F);

  static final _lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: _deepCyan,
    onPrimary: Colors.white,
    primaryContainer: _tint,
    onPrimaryContainer: _ink,
    secondary: _deepCyan,
    onSecondary: Colors.white,
    error: _danger,
    onError: Colors.white,
    errorContainer: const Color(0xFFFCE7E8),
    onErrorContainer: _ink,
    surface: Colors.white,
    onSurface: _ink,
    onSurfaceVariant: _slate,
    outlineVariant: _ink.withValues(alpha: 0.12),
  );

  static const _lightTokens = AppTokens(
    unreadSurface: Color(0xFFEDF8FB),
    unreadAccent: _cyan,
    readSurface: Color(0xFFF8FAFB),
    border: Color(0xFFE6ECF0),
    skeleton: Color(0xFFE3E9EE),
    primaryText: _deepCyan,
    solidAccent: _deepCyan,
    onSolidAccent: Colors.white,
    badge: _badgeLight,
    onBadge: Colors.white,
    chipBg: Colors.white,
    chipBorder: Color(0xFFE3EAEF),
    chipText: _slate,
    newPillBg: Color(0xFFDDF2F8),
    newPillFg: _cyan,
    classesContainer: Color(0xFFF1EDFE),
    classesIcon: Color(0xFF6D5CE7),
    generalContainer: Color(0xFFFDF4E3),
    generalIcon: Color(0xFFB7791F),
    successContainer: Color(0xFFE4F7EC),
    successIcon: Color(0xFF16A34A),
    snackbarBg: _ink,
    snackbarFg: Colors.white,
    snackbarAction: _amber,
  );

  static final _darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: const Color(0xFF22B8D6),
    onPrimary: _ink,
    primaryContainer: const Color(0xFF14404F),
    onPrimaryContainer: _tint,
    secondary: const Color(0xFF22B8D6),
    onSecondary: _ink,
    error: const Color(0xFFFF6B70),
    onError: _ink,
    errorContainer: const Color(0xFF4A2327),
    onErrorContainer: _tint,
    surface: _ink,
    onSurface: _tint,
    onSurfaceVariant: const Color(0xFF9DB2BE),
    outlineVariant: _tint.withValues(alpha: 0.14),
  );

  static const _darkTokens = AppTokens(
    unreadSurface: Color(0xFF113B48),
    unreadAccent: Color(0xFF22B8D6),
    readSurface: Color(0xFF122B36),
    border: Color(0xFF234451),
    skeleton: Color(0xFF244553),
    primaryText: Color(0xFF5BD3EA),
    solidAccent: Color(0xFF22B8D6),
    onSolidAccent: _ink,
    badge: Color(0xFFFF6B70),
    onBadge: _ink,
    chipBg: Color(0xFF122E3A),
    chipBorder: Color(0xFF2A4A58),
    chipText: Color(0xFF9DB2BE),
    newPillBg: Color(0xFF103C4A),
    newPillFg: Color(0xFF5BD3EA),
    classesContainer: Color(0xFF2B2A4A),
    classesIcon: Color(0xFFA5B4FC),
    generalContainer: Color(0xFF4A3416),
    generalIcon: Color(0xFFFBBF24),
    successContainer: Color(0xFF14392B),
    successIcon: Color(0xFF34D399),
    snackbarBg: Color(0xFF2B4D5C),
    snackbarFg: Colors.white,
    snackbarAction: _amber,
  );

  static ThemeData light() => _build(_lightScheme, _lightTokens);
  static ThemeData dark() => _build(_darkScheme, _darkTokens);

  static ThemeData _build(ColorScheme cs, AppTokens t) {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: cs,
      scaffoldBackgroundColor: cs.surface,
      extensions: [t],
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: t.snackbarBg,
        contentTextStyle: TextStyle(color: t.snackbarFg),
        actionTextColor: t.snackbarAction,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(t.radius),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: t.solidAccent,
          foregroundColor: t.onSolidAccent,
          minimumSize: Size(0, 38),
          padding: EdgeInsets.symmetric(horizontal: 22),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: const TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.1,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: t.primaryText),
      ),
    );
    return base.copyWith(textTheme: base.textTheme.merge(_typeScale));
  }

  // type scale
  static const _typeScale = TextTheme(
    headlineSmall: TextStyle(
      fontSize: 24,
      height: 1.33,
      letterSpacing: 0,
    ),
    titleMedium: TextStyle(
      fontSize: 16,
      height: 1.5,
      letterSpacing: 0.15,
    ),
    titleSmall: TextStyle(
      fontSize: 14,
      height: 1.43,
      letterSpacing: 0.1,
    ),
    bodyMedium: TextStyle(
      fontSize: 14,
      height: 1.43,
      letterSpacing: 0.25,
    ),
    bodySmall: TextStyle(
      fontSize: 12,
      height: 1.33,
      letterSpacing: 0.4,
    ),
    labelLarge: TextStyle(
      fontSize: 14,
      height: 1.43,
      letterSpacing: 0.1,
    ),
    labelSmall: TextStyle(
      fontSize: 11,
      height: 1.45,
      letterSpacing: 0.5,
    ),
  );
}

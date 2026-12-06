import 'package:material_ui/material_ui.dart';

class AppTheme {
  static const Color green = Color(0xFF43D99A);
  static const Color babyBlue = Color(0xFF83DDF2);

  // DARK THEME
  static ThemeData get dark => _build(
        brightness: Brightness.dark,
        background: const Color(0xFF071412),
        surface: const Color(0xFF102522),
        foreground: const Color(0xFFF1F8F6),
        muted: const Color(0xFF9BB5B1),
      );

  // LIGHT THEME
  static ThemeData get light => _build(
        brightness: Brightness.light,
        background: const Color(0xFFF5FAF8),
        surface: Colors.white,
        foreground: const Color(0xFF123D32),
        muted: const Color(0xFF66817A),
      );

  static ThemeData _build({
    required Brightness brightness,
    required Color background,
    required Color surface,
    required Color foreground,
    required Color muted,
  }) {
    final scheme = ColorScheme.fromSeed(
      seedColor: green,
      brightness: brightness,
      primary: green,
      secondary: babyBlue,
      surface: surface,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,

      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: foreground,
        elevation: 0,
        centerTitle: false,
      ),

      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
        ),
      ),

      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        indicatorColor: green.withValues(alpha: 0.18),
        labelTextStyle: WidgetStateProperty.all(
          TextStyle(
            fontWeight: FontWeight.w600,
            color: muted,
          ),
        ),
      ),

      textTheme: ThemeData(
        brightness: brightness,
      ).textTheme.apply(
        bodyColor: foreground,
        displayColor: foreground,
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        hintStyle: TextStyle(color: muted),
        prefixIconColor: babyBlue,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

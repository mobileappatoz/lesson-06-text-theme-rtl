import 'package:material_ui/material_ui.dart';

/// الثيم مرة واحدة للتطبيق كله: ألوان، خطوط، وأشكال الأزرار والمدخلات.
class AppTheme {
  const AppTheme._();

  static const Color seed = Color(0xFF2FD3C6);

  static ThemeData light() => _base(Brightness.light);

  static ThemeData dark() => _base(Brightness.dark);

  static ThemeData _base(Brightness brightness) {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: brightness),
      textTheme: const TextTheme(
        displayLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
        titleMedium: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        bodySmall: TextStyle(fontSize: 14, height: 1.5),
      ),
      fontFamily: 'Cairo',
      fontFamilyFallback: const ['Roboto'],
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(minimumSize: const Size(120, 48)),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
      ),
    );
  }
}

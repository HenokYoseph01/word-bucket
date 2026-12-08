import 'package:flutter/material.dart';

enum AppPalette {
  classicInk,
  forestJournal,
  sepiaLibrary,
  plumNotebook,
  midnightBlue,
  cobaltGlow,
  monochromePaper,
  rosePetal,
  matchaHoney,
  cherryInk,
  hotPink,
  lilacEvening,
  pressedFlowers,
  moonlitLagoon,
}

extension AppPaletteDetails on AppPalette {
  String get label => switch (this) {
    AppPalette.classicInk => 'Classic Ink',
    AppPalette.forestJournal => 'Forest Journal',
    AppPalette.sepiaLibrary => 'Sepia Library',
    AppPalette.plumNotebook => 'Plum Notebook',
    AppPalette.midnightBlue => 'Midnight Blue',
    AppPalette.cobaltGlow => 'Cobalt Glow',
    AppPalette.monochromePaper => 'Monochrome Paper',
    AppPalette.rosePetal => 'Rose Petal',
    AppPalette.matchaHoney => 'Matcha & Honey',
    AppPalette.lilacEvening => 'Lilac Evening',
    AppPalette.cherryInk => 'Cherry Ink',
    AppPalette.hotPink => 'Hot Pink',
    AppPalette.pressedFlowers => 'Pressed Flowers',
    AppPalette.moonlitLagoon => 'Moonlit Lagoon',
  };

  Color get seed => switch (this) {
    AppPalette.classicInk => const Color(0xFF203A43),
    AppPalette.forestJournal => const Color(0xFF315B45),
    AppPalette.sepiaLibrary => const Color(0xFF6B4932),
    AppPalette.plumNotebook => const Color(0xFF65445F),
    AppPalette.midnightBlue => const Color(0xFF354B6B),
    AppPalette.cobaltGlow => const Color(0xFF2457D6),
    AppPalette.monochromePaper => const Color(0xFF111111),
    AppPalette.rosePetal => const Color(0xFFA75A7A),
    AppPalette.matchaHoney => const Color(0xFF9CA764),
    AppPalette.lilacEvening => const Color(0xFF4D3E6B),
    AppPalette.cherryInk => const Color(0xFFD9143F),
    AppPalette.hotPink => const Color(0xFFE60073),
    AppPalette.pressedFlowers => const Color(0xFF473469),
    AppPalette.moonlitLagoon => const Color(0xFF294380),
  };

  Color get accent => switch (this) {
    AppPalette.classicInk => const Color(0xFFF4C95D),
    AppPalette.forestJournal => const Color(0xFFC79A45),
    AppPalette.sepiaLibrary => const Color(0xFFB7793F),
    AppPalette.plumNotebook => const Color(0xFFD09A5B),
    AppPalette.midnightBlue => const Color(0xFF8FAED1),
    AppPalette.cobaltGlow => const Color(0xFF67A7FF),
    AppPalette.monochromePaper => const Color(0xFF777777),
    AppPalette.rosePetal => const Color(0xFFE7A5B8),
    AppPalette.matchaHoney => const Color(0xFFF1E8C7),
    AppPalette.lilacEvening => const Color(0xFF8DAEC3),
    AppPalette.cherryInk => const Color(0xFFFF526F),
    AppPalette.hotPink => const Color(0xFFFF4FA3),
    AppPalette.pressedFlowers => const Color(0xFFF79EB1),
    AppPalette.moonlitLagoon => const Color(0xFF69D2CD),
  };

  Color get lightPaper => switch (this) {
    AppPalette.classicInk => const Color(0xFFFFFBF3),
    AppPalette.forestJournal => const Color(0xFFFBF8ED),
    AppPalette.sepiaLibrary => const Color(0xFFFFF5DF),
    AppPalette.plumNotebook => const Color(0xFFFFF7FA),
    AppPalette.midnightBlue => const Color(0xFFF6F8FC),
    AppPalette.cobaltGlow => const Color(0xFFF6F8FC),
    AppPalette.monochromePaper => const Color(0xFFFFFFFF),
    AppPalette.rosePetal => const Color(0xFFFFF5F8),
    AppPalette.matchaHoney => const Color(0xFFFCFAEF),
    AppPalette.lilacEvening => const Color(0xFFFCFCE2),
    AppPalette.cherryInk => const Color(0xFFFFF8F3),
    AppPalette.hotPink => const Color(0xFFFFF7FB),
    AppPalette.pressedFlowers => const Color(0xFFF2E7D2),
    AppPalette.moonlitLagoon => const Color(0xFFF1F6CE),
  };

  Color get darkPaper => switch (this) {
    AppPalette.classicInk => const Color(0xFF111A1D),
    AppPalette.forestJournal => const Color(0xFF121C17),
    AppPalette.sepiaLibrary => const Color(0xFF211813),
    AppPalette.plumNotebook => const Color(0xFF20171F),
    AppPalette.midnightBlue => const Color(0xFF111821),
    AppPalette.cobaltGlow => const Color(0xFF111821),
    AppPalette.monochromePaper => const Color(0xFF000000),
    AppPalette.rosePetal => const Color(0xFF21151B),
    AppPalette.matchaHoney => const Color(0xFF1B1D13),
    AppPalette.lilacEvening => const Color(0xFF222433),
    AppPalette.cherryInk => const Color(0xFF180C11),
    AppPalette.hotPink => const Color(0xFF080308),
    AppPalette.pressedFlowers => const Color(0xFF2A171D),
    AppPalette.moonlitLagoon => const Color(0xFF071F28),
  };

  List<Color> get previewColors => switch (this) {
    AppPalette.classicInk => const [
      Color(0xFFFFFBF3),
      Color(0xFF203A43),
      Color(0xFFF4C95D),
    ],
    AppPalette.forestJournal => const [
      Color(0xFFFBF8ED),
      Color(0xFF315B45),
      Color(0xFFC79A45),
    ],
    AppPalette.sepiaLibrary => const [
      Color(0xFFFFF5DF),
      Color(0xFF6B4932),
      Color(0xFFB7793F),
    ],
    AppPalette.plumNotebook => const [
      Color(0xFFFFF7FA),
      Color(0xFF65445F),
      Color(0xFFD09A5B),
    ],
    AppPalette.midnightBlue => const [
      Color(0xFFF6F8FC),
      Color(0xFF354B6B),
      Color(0xFF8FAED1),
    ],
    AppPalette.cobaltGlow => const [
      Color(0xFFF6F8FC),
      Color(0xFF2457D6),
      Color(0xFF67A7FF),
    ],
    AppPalette.monochromePaper => const [
      Color(0xFFFFFFFF),
      Color(0xFF111111),
      Color(0xFF777777),
    ],
    AppPalette.rosePetal => const [
      Color(0xFFFFF5F8),
      Color(0xFFA75A7A),
      Color(0xFFE7A5B8),
    ],
    AppPalette.matchaHoney => const [
      Color(0xFFF1E8C7),
      Color(0xFF9CA764),
      Color(0xFFFCFAEF),
    ],
    AppPalette.lilacEvening => const [
      Color(0xFF81749C),
      Color(0xFF4D3E6B),
      Color(0xFF8DAEC3),
      Color(0xFFC5DFE0),
      Color(0xFFFCFCE2),
    ],
    AppPalette.cherryInk => const [
      Color(0xFFFFF8F3),
      Color(0xFFFFD0D6),
      Color(0xFFFF526F),
      Color(0xFFD9143F),
      Color(0xFF180C11),
    ],
    AppPalette.hotPink => const [
      Color(0xFFFFF7FB),
      Color(0xFFFFD3E4),
      Color(0xFFFF4FA3),
      Color(0xFFE60073),
      Color(0xFF080308),
    ],
    AppPalette.pressedFlowers => const [
      Color(0xFFF2E7D2),
      Color(0xFFF79EB1),
      Color(0xFFAE8FBA),
      Color(0xFF4C5E91),
      Color(0xFF473469),
    ],
    AppPalette.moonlitLagoon => const [
      Color(0xFF0D0F36),
      Color(0xFF294380),
      Color(0xFF69D2CD),
      Color(0xFFB9F1D6),
      Color(0xFFF1F6CE),
    ],
  };

  String get collectionLabel => switch (this) {
    AppPalette.lilacEvening ||
    AppPalette.pressedFlowers ||
    AppPalette.moonlitLagoon => 'Robi Pack',
    _ => 'WordBucket Original',
  };

  bool get isRobiPack => collectionLabel == 'Robi Pack';
}

ThemeData buildWordBucketTheme({AppPalette palette = AppPalette.classicInk}) {
  return _buildTheme(Brightness.light, palette);
}

ThemeData buildWordBucketDarkTheme({
  AppPalette palette = AppPalette.classicInk,
}) {
  return _buildTheme(Brightness.dark, palette);
}

ThemeData _buildTheme(Brightness brightness, AppPalette palette) {
  final dark = brightness == Brightness.dark;
  final monochrome = palette == AppPalette.monochromePaper;
  final paper = dark ? palette.darkPaper : palette.lightPaper;
  final baseScheme = ColorScheme.fromSeed(
    seedColor: palette.seed,
    brightness: brightness,
    surface: paper,
    dynamicSchemeVariant: monochrome
        ? DynamicSchemeVariant.monochrome
        : DynamicSchemeVariant.tonalSpot,
  );
  var scheme = baseScheme.copyWith(
    tertiary: palette.accent,
    onTertiary:
        ThemeData.estimateBrightnessForColor(palette.accent) == Brightness.dark
        ? Colors.white
        : Colors.black,
    tertiaryContainer: Color.alphaBlend(
      palette.accent.withValues(alpha: dark ? 0.28 : 0.24),
      paper,
    ),
    onTertiaryContainer: baseScheme.onSurface,
  );
  if (monochrome) {
    scheme = scheme.copyWith(
      primary: dark ? Colors.white : Colors.black,
      onPrimary: dark ? Colors.black : Colors.white,
      primaryContainer: dark
          ? const Color(0xFF2E2E2E)
          : const Color(0xFFE2E2E2),
      onPrimaryContainer: dark ? Colors.white : Colors.black,
      secondary: dark ? const Color(0xFFD0D0D0) : const Color(0xFF333333),
      onSecondary: dark ? Colors.black : Colors.white,
      secondaryContainer: dark
          ? const Color(0xFF333333)
          : const Color(0xFFE2E2E2),
      onSecondaryContainer: dark ? Colors.white : const Color(0xFF111111),
    );
  }
  if (palette == AppPalette.cherryInk) {
    scheme = scheme.copyWith(
      primary: dark ? const Color(0xFFFF5874) : const Color(0xFFC90E36),
      onPrimary: dark ? const Color(0xFF45000F) : Colors.white,
      primaryContainer: dark
          ? const Color(0xFF650F28)
          : const Color(0xFFFFD5DB),
      onPrimaryContainer: dark
          ? const Color(0xFFFFD9DE)
          : const Color(0xFF680017),
      secondary: dark ? const Color(0xFFE2A4AD) : const Color(0xFF7A5057),
      onSecondary: dark ? const Color(0xFF2D151A) : Colors.white,
      tertiary: dark ? const Color(0xFFFF8294) : const Color(0xFFE3264F),
      onTertiary: dark ? const Color(0xFF4A0715) : Colors.white,
      tertiaryContainer: dark
          ? const Color(0xFF511D29)
          : const Color(0xFFFFD0D6),
      onTertiaryContainer: dark
          ? const Color(0xFFFFD9DF)
          : const Color(0xFF680017),
    );
  }
  if (palette == AppPalette.hotPink) {
    scheme = scheme.copyWith(
      primary: dark ? const Color(0xFFFF4FA3) : const Color(0xFFE00070),
      onPrimary: dark ? const Color(0xFF3B001D) : Colors.white,
      primaryContainer: dark
          ? const Color(0xFF58002D)
          : const Color(0xFFFFD7E6),
      onPrimaryContainer: dark
          ? const Color(0xFFFFD9E7)
          : const Color(0xFF65002A),
      secondary: dark ? const Color(0xFFE7A7C0) : const Color(0xFF805461),
      onSecondary: dark ? const Color(0xFF3A1B25) : Colors.white,
      tertiary: dark ? const Color(0xFFFF85BC) : const Color(0xFFFF1686),
      onTertiary: dark ? const Color(0xFF4D1028) : Colors.white,
      tertiaryContainer: dark
          ? const Color(0xFF441125)
          : const Color(0xFFFFD3E4),
      onTertiaryContainer: dark
          ? const Color(0xFFFFD9E7)
          : const Color(0xFF65002A),
    );
  }
  if (palette == AppPalette.cobaltGlow) {
    scheme = scheme.copyWith(
      primary: dark ? const Color(0xFF72A9FF) : const Color(0xFF2457D6),
      onPrimary: dark ? const Color(0xFF001B45) : Colors.white,
      primaryContainer: dark
          ? const Color(0xFF173B78)
          : const Color(0xFFDCE6FF),
      onPrimaryContainer: dark
          ? const Color(0xFFD9E6FF)
          : const Color(0xFF082B72),
      secondary: dark ? const Color(0xFFADC6EB) : const Color(0xFF526681),
      onSecondary: dark ? const Color(0xFF172B46) : Colors.white,
      tertiary: dark ? const Color(0xFF67A7FF) : const Color(0xFF3478EE),
      onTertiary: dark ? const Color(0xFF002552) : Colors.white,
      tertiaryContainer: dark
          ? const Color(0xFF18395F)
          : const Color(0xFFD6E6FF),
      onTertiaryContainer: dark
          ? const Color(0xFFD7E8FF)
          : const Color(0xFF052A61),
    );
  }
  if (dark && palette == AppPalette.lilacEvening) {
    scheme = scheme.copyWith(
      primary: const Color(0xFFB8A9D6),
      onPrimary: const Color(0xFF282037),
      primaryContainer: const Color(0xFF463B5E),
      onPrimaryContainer: const Color(0xFFE9DFFF),
      secondary: const Color(0xFFAEBACD),
      onSecondary: const Color(0xFF202631),
      tertiary: const Color(0xFF8DAEC3),
      onTertiary: const Color(0xFF102731),
      tertiaryContainer: const Color(0xFF304B5A),
      onTertiaryContainer: const Color(0xFFD7F0FF),
    );
  }
  if (dark && palette == AppPalette.pressedFlowers) {
    scheme = scheme.copyWith(
      primary: const Color(0xFFEE9DB0),
      onPrimary: const Color(0xFF3A1420),
      primaryContainer: const Color(0xFF652B3C),
      onPrimaryContainer: const Color(0xFFFFD9E0),
      secondary: const Color(0xFFD2B0B8),
      onSecondary: const Color(0xFF321A21),
      tertiary: const Color(0xFFAE8FBA),
      onTertiary: const Color(0xFF2F2035),
      tertiaryContainer: const Color(0xFF4C3853),
      onTertiaryContainer: const Color(0xFFF4DBFC),
    );
  }
  if (dark && palette == AppPalette.moonlitLagoon) {
    scheme = scheme.copyWith(
      primary: const Color(0xFF69D2CD),
      onPrimary: const Color(0xFF003735),
      primaryContainer: const Color(0xFF155653),
      onPrimaryContainer: const Color(0xFFB9FFF9),
      secondary: const Color(0xFF9DC9C1),
      onSecondary: const Color(0xFF0A2D2C),
      tertiary: const Color(0xFFB9F1D6),
      onTertiary: const Color(0xFF12372B),
      tertiaryContainer: const Color(0xFF315849),
      onTertiaryContainer: const Color(0xFFD5FFE9),
    );
  }
  final raisedSurface = Color.alphaBlend(
    dark
        ? scheme.primary.withValues(alpha: 0.08)
        : Colors.white.withValues(alpha: 0.72),
    paper,
  );
  final snackBarSurface = Color.alphaBlend(
    scheme.primary.withValues(alpha: dark ? 0.16 : 0.08),
    raisedSurface,
  );

  return ThemeData(
    colorScheme: scheme,
    useMaterial3: true,
    scaffoldBackgroundColor: paper,
    fontFamily: 'HankenGrotesk',
    textTheme: _editorialTextTheme(brightness),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(48, 48),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
        textStyle: const TextStyle(
          fontFamily: 'HankenGrotesk',
          fontWeight: FontWeight.w700,
          fontSize: 16,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(48, 48),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        side: BorderSide(color: scheme.outline),
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      color: raisedSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(5),
        side: BorderSide(color: scheme.outlineVariant),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: raisedSurface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: scheme.outlineVariant),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: scheme.outlineVariant),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Color.alphaBlend(
        scheme.primary.withValues(alpha: dark ? 0.06 : 0.025),
        paper,
      ),
      indicatorColor: monochrome ? scheme.primary : scheme.primaryContainer,
      iconTheme: monochrome
          ? WidgetStateProperty.resolveWith((states) {
              final selected = states.contains(WidgetState.selected);
              return IconThemeData(
                color: selected ? scheme.onPrimary : scheme.onSurfaceVariant,
              );
            })
          : null,
      labelTextStyle: monochrome
          ? WidgetStateProperty.resolveWith((states) {
              final selected = states.contains(WidgetState.selected);
              return TextStyle(
                color: selected ? scheme.primary : scheme.onSurfaceVariant,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              );
            })
          : null,
      elevation: 0,
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: paper,
      surfaceTintColor: Colors.transparent,
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: snackBarSurface,
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(
          color: scheme.primary.withValues(alpha: dark ? 0.55 : 0.38),
        ),
      ),
      insetPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      contentTextStyle: TextStyle(
        color: scheme.onSurface,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.35,
      ),
      actionTextColor: scheme.primary,
      disabledActionTextColor: scheme.onSurfaceVariant,
    ),
  );
}

TextTheme _editorialTextTheme(Brightness brightness) {
  final base =
      (brightness == Brightness.dark
              ? Typography.material2021().white
              : Typography.material2021().black)
          .apply(fontFamily: 'HankenGrotesk');
  TextStyle? heading(TextStyle? style) => style?.copyWith(
    fontFamily: 'Fraunces',
    fontWeight: FontWeight.w600,
    letterSpacing: -0.6,
  );
  return base.copyWith(
    displayLarge: heading(base.displayLarge),
    displayMedium: heading(base.displayMedium),
    displaySmall: heading(base.displaySmall),
    headlineLarge: heading(base.headlineLarge),
    headlineMedium: heading(base.headlineMedium),
    headlineSmall: heading(base.headlineSmall),
    titleLarge: heading(base.titleLarge),
    bodyLarge: base.bodyLarge?.copyWith(height: 1.5),
    bodyMedium: base.bodyMedium?.copyWith(height: 1.45),
  );
}

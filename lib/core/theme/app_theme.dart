import 'package:flutter/material.dart';

import 'design_tokens.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData get coreTheme {
    return ThemeData(
      useMaterial3: true,
      fontFamily: DesignTokens.fontFamily,
      colorScheme: ColorScheme.fromSeed(
        seedColor: DesignTokens.neutralPrimary,
        surface: DesignTokens.neutralSurface,
      ),
      cardTheme: CardTheme(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
        ),
      ),
    );
  }

  static ThemeData get partyAccentTheme {
    return coreTheme.copyWith(
      colorScheme: coreTheme.colorScheme.copyWith(
        primary: DesignTokens.partyAccent,
      ),
    );
  }
}

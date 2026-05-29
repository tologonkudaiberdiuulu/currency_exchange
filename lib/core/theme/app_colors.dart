import 'package:flutter/material.dart';

abstract final class AppColors {
  static const primary = Color(0xFF24389C);
  static const onPrimary = Color(0xFFFFFFFF);
  static const primaryContainer = Color(0xFF3F51B5);
  static const onPrimaryContainer = Color(0xFFCACFFF);
  static const primaryFixedDim = Color(0xFFBAC3FF);
  static const inversePrimary = Color(0xFFBAC3FF);

  static const secondary = Color(0xFF5C5D72);
  static const onSecondary = Color(0xFFFFFFFF);
  static const secondaryContainer = Color(0xFFDBDBF4);
  static const onSecondaryContainer = Color(0xFF5E5F74);

  static const tertiary = Color(0xFF004C44);
  static const onTertiary = Color(0xFFFFFFFF);
  static const tertiaryContainer = Color(0xFF00665C);
  static const onTertiaryContainer = Color(0xFF8FE1D4);
  static const tertiaryFixed = Color(0xFF9FF2E4);
  static const onTertiaryFixedVariant = Color(0xFF005048);

  static const error = Color(0xFFBA1A1A);
  static const onError = Color(0xFFFFFFFF);
  static const errorContainer = Color(0xFFFFDAD6);
  static const onErrorContainer = Color(0xFF93000A);

  static const background = Color(0xFFFBF8FE);
  static const surface = Color(0xFFFBF8FE);
  static const surfaceDim = Color(0xFFDCD9DE);
  static const surfaceBright = Color(0xFFFBF8FE);
  static const surfaceContainerLowest = Color(0xFFFFFFFF);
  static const surfaceContainerLow = Color(0xFFF6F2F8);
  static const surfaceContainer = Color(0xFFF0EDF2);
  static const surfaceContainerHigh = Color(0xFFEAE7ED);
  static const surfaceContainerHighest = Color(0xFFE4E1E7);
  static const surfaceVariant = Color(0xFFE4E1E7);

  static const onBackground = Color(0xFF1B1B1F);
  static const onSurface = Color(0xFF1B1B1F);
  static const onSurfaceVariant = Color(0xFF454652);
  static const outline = Color(0xFF757684);
  static const outlineVariant = Color(0xFFC5C5D4);
  static const inverseSurface = Color(0xFF303034);
  static const inverseOnSurface = Color(0xFFF3F0F5);
  static const surfaceTint = Color(0xFF4355B9);

  static const success = tertiaryContainer;
  static const onSuccess = onTertiary;
  static const warning = Color(0xFF8A5300);
  static const onWarning = Color(0xFFFFFFFF);
  static const warningContainer = Color(0xFFFFDDB3);
  static const onWarningContainer = Color(0xFF2B1700);
}

import 'package:flutter/material.dart';
import 'package:reeepo/core/theme/app_gradients.dart';
import 'package:reeepo/core/theme/theme.dart';
import 'package:reeepo/l10n/app_localizations.dart';
import 'package:reeepo/l10n/app_localizations_en.dart';

extension BuildContextEX on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  LinearGradient get primaryGradient {
    final isDarkMode = Theme.of(this).brightness == Brightness.dark;
    return isDarkMode
        ? AppGradients.darkPrimaryGradient
        : AppGradients.primaryGradient;
  }

  TextThemeWrapper get textTheme =>
      TextThemeWrapper.wrap(Theme.of(this).textTheme);
  AppLocalizations get l10n {
    final localizations = AppLocalizations.of(this);
    if (localizations != null) {
      return localizations;
    }
    // Fallback to English if localizations not found
    return AppLocalizationsEn();
  }
}

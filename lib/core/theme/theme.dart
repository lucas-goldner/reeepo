import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:reeepo/core/theme/app_gradients.dart';

class AppTheme {
  static const Color _primaryColor = Color(0xFFf28550);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: const ColorScheme.light(primary: _primaryColor),
      extensions: [GradientThemeExtension(AppGradients.primaryGradient)],
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(primary: _primaryColor),
      extensions: [GradientThemeExtension(AppGradients.darkPrimaryGradient)],
    );
  }
}

class GradientThemeExtension extends ThemeExtension<GradientThemeExtension> {
  GradientThemeExtension(this.primaryGradient);

  final LinearGradient primaryGradient;

  @override
  ThemeExtension<GradientThemeExtension> copyWith({
    LinearGradient? primaryGradient,
  }) {
    return GradientThemeExtension(primaryGradient ?? this.primaryGradient);
  }

  @override
  ThemeExtension<GradientThemeExtension> lerp(
    ThemeExtension<GradientThemeExtension>? other,
    double t,
  ) {
    if (other is! GradientThemeExtension) {
      return this;
    }
    return this;
  }
}

extension AppGradientExtension on ThemeData {
  LinearGradient get primaryGradient {
    return extension<GradientThemeExtension>()?.primaryGradient ??
        AppGradients.primaryGradient;
  }
}

/// Wrapper class of [TextTheme] with null safe access.
@immutable
class TextThemeWrapper with Diagnosticable {
  const TextThemeWrapper.wrap(this.rawValue);

  /// The raw text theme value.
  final TextTheme rawValue;

  /// Largest of the display styles.
  ///
  /// As the largest text on the screen, display styles are reserved for short,
  /// important text or numerals. They work best on large screens.
  TextStyle get displayLarge => rawValue.displayLarge!;

  /// Middle size of the display styles.
  ///
  /// As the largest text on the screen, display styles are reserved for short,
  /// important text or numerals. They work best on large screens.
  TextStyle get displayMedium => rawValue.displayMedium!;

  /// Smallest of the display styles.
  ///
  /// As the largest text on the screen, display styles are reserved for short,
  /// important text or numerals. They work best on large screens.
  TextStyle get displaySmall => rawValue.displaySmall!;

  /// Largest of the headline styles.
  ///
  /// Headline styles are smaller than display styles. They're best-suited for
  /// short, high-emphasis text on smaller screens.
  TextStyle get headlineLarge => rawValue.headlineLarge!;

  /// Middle size of the headline styles.
  ///
  /// Headline styles are smaller than display styles. They're best-suited for
  /// short, high-emphasis text on smaller screens.
  TextStyle get headlineMedium => rawValue.headlineMedium!;

  /// Smallest of the headline styles.
  ///
  /// Headline styles are smaller than display styles. They're best-suited for
  /// short, high-emphasis text on smaller screens.
  TextStyle get headlineSmall => rawValue.headlineSmall!;

  /// Largest of the title styles.
  ///
  /// Titles are smaller than headline styles and should be used for shorter,
  /// medium-emphasis text.
  TextStyle get titleLarge => rawValue.titleLarge!;

  /// Middle size of the title styles.
  ///
  /// Titles are smaller than headline styles and should be used for shorter,
  /// medium-emphasis text.
  TextStyle get titleMedium => rawValue.titleMedium!;

  /// Smallest of the title styles.
  ///
  /// Titles are smaller than headline styles and should be used for shorter,
  /// medium-emphasis text.
  TextStyle get titleSmall => rawValue.titleSmall!;

  /// Largest of the body styles.
  ///
  /// Body styles are used for longer passages of text.
  TextStyle get bodyLarge => rawValue.bodyLarge!;

  /// Middle size of the body styles.
  ///
  /// Body styles are used for longer passages of text.
  ///
  /// The default text style for [Material].
  TextStyle get bodyMedium => rawValue.bodyMedium!;

  /// Smallest of the body styles.
  ///
  /// Body styles are used for longer passages of text.
  TextStyle get bodySmall => rawValue.bodySmall!;

  /// Largest of the label styles.
  ///
  /// Label styles are smaller, utilitarian styles, used for areas of the UI
  /// such as text inside of components or very small supporting text in the
  /// content body, like captions.
  ///
  /// Used for text on [ElevatedButton], [TextButton] and [OutlinedButton].
  TextStyle get labelLarge => rawValue.labelLarge!;

  /// Middle size of the label styles.
  ///
  /// Label styles are smaller, utilitarian styles, used for areas of the UI
  /// such as text inside of components or very small supporting text in the
  /// content body, like captions.
  TextStyle get labelMedium => rawValue.labelMedium!;

  /// Smallest of the label styles.
  ///
  /// Label styles are smaller, utilitarian styles, used for areas of the UI
  /// such as text inside of components or very small supporting text in the
  /// content body, like captions.
  TextStyle get labelSmall => rawValue.labelSmall!;
}

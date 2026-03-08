import 'package:flutter/material.dart';

class AppGradients {
  static LinearGradient get primaryGradient {
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.centerRight,
      colors: [
        Color(0xFF8fd4d6),
        Color(0xFF9bd5d4),
        Color(0xFFa8d8d4),
        Color(0xFFb5dad4),
        Color(0xFFc2dcd5),
        Color(0xFFd2e3d6),
        Color(0xFFdae1d6),
        Color(0xFFe1dfd5),
        Color(0xFFe8dbd4),
        Color(0xFFedd4d0),
        Color(0xFFf0cac5),
        Color(0xFFf1c3bc),
        Color(0xFFf2b8ae),
      ],
      stops: [
        0.0,
        0.08,
        0.16,
        0.25,
        0.35,
        0.5,
        0.62,
        0.72,
        0.8,
        0.85,
        0.88,
        0.91,
        1.0,
      ],
    );
  }

  static LinearGradient get darkPrimaryGradient {
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.centerRight,
      colors: [
        Color(0xFF1a1a1a),
        Color(0xFF1d1d1d),
        Color(0xFF202020),
        Color(0xFF232323),
        Color(0xFF262626),
        Color(0xFF292929),
        Color(0xFF2c2c2c),
        Color(0xFF2f2f2f),
        Color(0xFF323232),
      ],
      stops: [0.0, 0.12, 0.25, 0.38, 0.5, 0.62, 0.75, 0.88, 1.0],
    );
  }
}

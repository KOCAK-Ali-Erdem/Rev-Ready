import 'package:material_ui/material_ui.dart';

import 'colors.dart';
import 'sizes.dart';
import 'texts.dart';

OutlineInputBorder _fieldBorder(Color color) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(kCardRadius),
    borderSide: BorderSide(color: color, width: kCardBorderWidth),
  );
}

final ThemeData kAppTheme = ThemeData(
  fontFamily: kFontFamily,
  colorScheme: const ColorScheme.dark(
    primary: kAccent,
    surface: kCard,
    error: kDanger,
  ),
  inputDecorationTheme: InputDecorationThemeData(
    filled: true,
    fillColor: kCard,
    labelStyle: kBodyText,
    hintStyle: kBodyText,
    contentPadding: const EdgeInsets.all(kPaddingM),
    enabledBorder: _fieldBorder(kCardBorder),
    focusedBorder: _fieldBorder(kSelectedBorder),
    errorBorder: _fieldBorder(kDanger),
    focusedErrorBorder: _fieldBorder(kDanger),
  ),
  snackBarTheme: const SnackBarThemeData(
    backgroundColor: kSelected,
    contentTextStyle: kTileLabel,
    behavior: SnackBarBehavior.floating,
  ),
);

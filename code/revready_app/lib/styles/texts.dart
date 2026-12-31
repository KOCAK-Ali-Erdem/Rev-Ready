import 'package:material_ui/material_ui.dart';

import 'colors.dart';

const String kFontFamily = 'Funnel Display';

// Titles
const TextStyle kScreenTitle = TextStyle(
  color: kText,
  fontSize: 28,
  height: 1.15,
  fontWeight: FontWeight.bold,
);

const TextStyle kCardTitle = TextStyle(
  color: kText,
  fontSize: 18,
  fontWeight: FontWeight.w500,
);

// Body
const TextStyle kBodyText = TextStyle(color: kTextLight, fontSize: 17);

const TextStyle kCardSubtitle = TextStyle(color: kTextLight, fontSize: 14);

const TextStyle kFieldText = TextStyle(color: kText, fontSize: 17);

// Buttons don't inherit the theme font
const TextStyle kButtonText = TextStyle(
  fontFamily: kFontFamily,
  fontSize: 15,
  fontWeight: FontWeight.bold,
);

// Small text
const TextStyle kTileLabel = TextStyle(color: kText, fontSize: 13);

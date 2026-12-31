import 'package:material_ui/material_ui.dart';

import 'colors.dart';

const String kFontFamily = 'Funnel Display';

// Titles
const TextStyle kScreenTitle = TextStyle(
  color: kText,
  fontSize: 32,
  height: 1.15,
  fontWeight: FontWeight.bold,
);

const TextStyle kCardTitle = TextStyle(
  color: kText,
  fontSize: 20,
  fontWeight: FontWeight.w500,
);

// Body
const TextStyle kBodyText = TextStyle(color: kTextLight, fontSize: 20);

const TextStyle kCardSubtitle = TextStyle(color: kTextLight, fontSize: 16);

const TextStyle kFieldText = TextStyle(color: kText, fontSize: 17);

// Buttons don't inherit the theme font
const TextStyle kButtonText = TextStyle(
  fontFamily: kFontFamily,
  fontSize: 17,
  fontWeight: FontWeight.bold,
);

// Bike page tiles
const TextStyle kBigNumber = TextStyle(color: kText, fontSize: 36);

const TextStyle kTileLabel = TextStyle(color: kText, fontSize: 14);

const TextStyle kTileTitle = TextStyle(color: kText, fontSize: 23);

const TextStyle kTileHint = TextStyle(color: kTextLight, fontSize: 14);

const TextStyle kSmallHint = TextStyle(color: kTextLight, fontSize: 11);

const TextStyle kTileUnit = TextStyle(color: kText, fontSize: 16);

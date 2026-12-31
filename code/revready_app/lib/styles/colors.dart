import 'package:material_ui/material_ui.dart';

// Background Fade
const Color kBackground = Color(0xFF070708);
const Color kBackgroundEnd = Color(0xFF18181B);

const LinearGradient kBackgroundGradient = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [kBackground, kBackgroundEnd],
);

// Cards
const Color kCard = Color(0xFF1A1A1D);
const Color kCardBorder = Color(0xFF323236);

// Selected Card
const Color kSelected = Color(0xFF2E2E33);
const Color kSelectedBorder = Color(0xFFD0D0D6);

// NavBar
const Color kNavBar = Color(0xFF232326);
const Color kNavBarSelected = Color(0xFF424247);

// Red
const Color kPrimary = Color(0xFFD93C43);
const Color kPrimaryDark = Color(0xFF96262D);
const Color kAccent = Color(0xFFE8575D);

// Texts
const Color kText = Color(0xFFFFFFFF);
const Color kTextLight = Color(0xFF9B9BA0);

// States
const Color kSuccess = Color(0xFF4CB963);
const Color kWarning = Color(0xFFF58A1F);
const Color kReward = Color(0xFFFFC53D);
const Color kDanger = Color(0xFFFF5C6C);
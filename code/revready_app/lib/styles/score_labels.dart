import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/models/bike_score.dart';
import 'package:revready_app/styles/colors.dart';

Color scoreColor(int score) {
  if (score >= kGoodScore) return kSuccess;
  return score >= kHalfScore ? kWarning : kDanger;
}

String scoreText(int score, AppLocalizations texts) {
  if (score >= kGoodScore) return texts.scoreGood;
  return score >= kHalfScore ? texts.scoreMedium : texts.scoreLow;
}

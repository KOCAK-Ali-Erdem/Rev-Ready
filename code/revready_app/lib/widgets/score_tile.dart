import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/styles/score_labels.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_card.dart';
import 'package:revready_app/widgets/score_ring.dart';

class ScoreTile extends StatelessWidget {
  const ScoreTile({super.key, required this.score, required this.onTap});

  final int? score; // null while loading
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;
    final score = this.score;

    return AppCard(
      height: kTileHeight,
      onTap: onTap,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(
          children: [
            Row(
              children: [
                ScoreRing(
                  score: score,
                  size: kScoreSize,
                  stroke: kScoreStroke,
                  child: Text('${score ?? '–'}', style: kTileTitle),
                ),
                const SizedBox(width: kPaddingM),
                Text(texts.scoreLabel, style: kTileTitle),
              ],
            ),
            if (score != null) ...[
              const SizedBox(height: kPaddingS),
              Text(scoreText(score, texts), style: kTileHint),
            ],
          ],
        ),
      ),
    );
  }
}

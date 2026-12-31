import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_card.dart';

const int kMaxScore = 100;

class ScoreTile extends StatelessWidget {
  const ScoreTile({super.key, this.score});

  final int? score; // null if not calculated yet

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return AppCard(
      height: kTileHeight,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(
          children: [
            Row(
              children: [
                SizedBox.square(
                  dimension: kScoreSize,
                  child: Stack(
                    alignment: Alignment.center,
                    fit: StackFit.expand,
                    children: [
                      CircularProgressIndicator(
                        value: (score ?? 0) / kMaxScore,
                        color: kSuccess,
                        backgroundColor: kCardBorder,
                        strokeWidth: kScoreStroke,
                      ),
                      Center(child: Text('${score ?? '–'}', style: kTileTitle)),
                    ],
                  ),
                ),
                const SizedBox(width: kPaddingM),
                Text(texts.scoreLabel, style: kTileTitle),
              ],
            ),
            if (score == null) ...[
              const SizedBox(height: kPaddingS),
              Text(texts.scoreMissing, style: kTileHint),
            ],
          ],
        ),
      ),
    );
  }
}

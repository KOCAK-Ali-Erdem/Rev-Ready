import 'package:material_ui/material_ui.dart';
import 'package:revready_app/models/bike_score.dart';
import 'package:revready_app/styles/score_labels.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';

class ScoreBar extends StatelessWidget {
  const ScoreBar({super.key, required this.label, required this.score});

  final String label;
  final int score;

  @override
  Widget build(BuildContext context) {
    final color = scoreColor(score);

    return Padding(
      padding: const EdgeInsets.all(kPaddingS),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: Text(label, style: kCardTitle)),
              Text('$score', style: kCardTitle),
            ],
          ),
          const SizedBox(height: kPaddingS),
          LinearProgressIndicator(
            value: score / kMaxScore,
            minHeight: kBarHeight,
            color: color,
            backgroundColor: color.withValues(alpha: kBarOpacity),
            borderRadius: BorderRadius.circular(kRoundRadius),
          ),
        ],
      ),
    );
  }
}

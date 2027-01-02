import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/score_ring.dart';

class MatchRing extends StatelessWidget {
  const MatchRing({super.key, required this.score, this.size = kMatchSize});

  final int score;
  final double size;

  @override
  Widget build(BuildContext context) {
    return ScoreRing(
      score: score,
      size: size,
      stroke: kMatchStroke,
      child: Text('$score %', style: kTileLabel),
    );
  }
}

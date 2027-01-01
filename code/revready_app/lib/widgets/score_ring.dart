import 'package:material_ui/material_ui.dart';
import 'package:revready_app/models/bike_score.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/score_labels.dart';

class ScoreRing extends StatelessWidget {
  const ScoreRing({
    super.key,
    required this.score,
    required this.size,
    required this.stroke,
    required this.child,
  });

  final int? score; // null while loading
  final double size;
  final double stroke;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final value = score ?? 0;

    return SizedBox.square(
      dimension: size,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CircularProgressIndicator(
            value: value / kMaxScore,
            color: scoreColor(value),
            backgroundColor: kCardBorder,
            strokeWidth: stroke,
            strokeAlign: CircularProgressIndicator.strokeAlignInside,
            strokeCap: StrokeCap.round,
          ),
          Center(child: child),
        ],
      ),
    );
  }
}

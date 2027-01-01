import 'package:material_ui/material_ui.dart';
import 'package:revready_app/models/mileage_stats.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_card.dart';
import 'package:revready_app/widgets/chart_grid.dart';

class LineChart extends StatelessWidget {
  const LineChart({super.key, required this.title, required this.points});

  final String title;
  final List<MileagePoint> points; // oldest first

  @override
  Widget build(BuildContext context) {
    final first = points.first;
    final last = points.last;
    final top = roundUp(last.km);
    final duration = last.date.difference(first.date).inMinutes;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: kTileUnit),
          const SizedBox(height: kPaddingM),
          ChartGrid(
            top: top,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SizedBox(
                  height: kBarMaxHeight,
                  width: double.infinity,
                  child: CustomPaint(
                    painter: LinePainter([
                      for (final point in points)
                        Offset(
                          duration == 0
                              ? 0
                              : point.date.difference(first.date).inMinutes /
                                    duration,
                          point.km / top,
                        ),
                    ]),
                  ),
                ),
                SizedBox(
                  height: kBarLabelHeight,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('${first.date.year}', style: kTileHint),
                      if (last.date.year != first.date.year)
                        Text('${last.date.year}', style: kTileHint),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class LinePainter extends CustomPainter {
  LinePainter(this.ratios);

  // From 0 to 1: dx is the date, dy is the mileage
  final List<Offset> ratios;

  @override
  void paint(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = kAccent
      ..strokeWidth = kChartLineWidth;
    final areaPaint = Paint()
      ..color = kAccent.withValues(alpha: kChartAreaOpacity);

    // y = 0 is at the top of the canvas
    final points = [
      for (final ratio in ratios)
        Offset(ratio.dx * size.width, (1 - ratio.dy) * size.height),
    ];

    // The area under the line
    final area = Path()
      ..addPolygon([...points, Offset(points.last.dx, size.height)], true);
    canvas.drawPath(area, areaPaint);

    for (int i = 0; i < points.length - 1; i++) {
      canvas.drawLine(points[i], points[i + 1], linePaint);
    }
    for (final point in points) {
      canvas.drawCircle(point, kChartDotRadius, linePaint);
    }
    // The current mileage is white
    canvas.drawCircle(points.last, kChartDotRadius, Paint()..color = kText);
  }

  @override
  bool shouldRepaint(LinePainter oldDelegate) => oldDelegate.ratios != ratios;
}

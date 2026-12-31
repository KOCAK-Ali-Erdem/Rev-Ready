import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';

// Flutter has no dashed border, so we draw it
class DashedBorder extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = kNavBarSelected
      ..style = PaintingStyle.stroke
      ..strokeWidth = kCardBorderWidth;

    final border = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Offset.zero & size,
          const Radius.circular(kCardRadius),
        ),
      );

    canvas.drawPath(border, Paint()..color = kCard);

    for (final line in border.computeMetrics()) {
      double start = 0;
      while (start < line.length) {
        canvas.drawPath(line.extractPath(start, start + kDashLength), paint);
        start += kDashLength + kDashGap;
      }
    }
  }

  @override
  bool shouldRepaint(DashedBorder oldDelegate) => false;
}

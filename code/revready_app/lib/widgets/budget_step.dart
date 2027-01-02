import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/models/bike_match.dart';
import 'package:revready_app/models/finder_answers.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/finder_labels.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_card.dart';
import 'package:revready_app/widgets/step_title.dart';

const int kMinBudget = 1000;
const int kBudgetStep = 500;
const int kTickCount = 15; // one per 1000 €
const int kBigTickEvery = 5;

class BudgetStep extends StatelessWidget {
  const BudgetStep({
    super.key,
    required this.budget,
    required this.onChanged,
    required this.condition,
    required this.onConditionChanged,
  });

  final int budget;
  final ValueChanged<int> onChanged;
  final BikeCondition condition;
  final ValueChanged<BikeCondition> onConditionChanged;

  // The angle of the finger gives the budget
  void _updateBudget(Offset finger, double width) {
    final x = finger.dx - width / 2;
    final y = width / 2 - finger.dy;
    final angle = atan2(max(y, 0), x); // from pi (left) to 0 (right)
    final ratio = 1 - angle / pi;
    final steps = (ratio * kMaxBudget / kBudgetStep).round();
    onChanged(max(steps * kBudgetStep, kMinBudget));
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return ListView(
      children: [
        StepTitle(title: texts.budgetTitle, text: texts.budgetText),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;

            return GestureDetector(
              onTapDown: (details) =>
                  _updateBudget(details.localPosition, width),
              onHorizontalDragUpdate: (details) =>
                  _updateBudget(details.localPosition, width),
              onVerticalDragUpdate: (details) =>
                  _updateBudget(details.localPosition, width),
              child: CustomPaint(
                painter: BudgetPainter(budget / kMaxBudget),
                child: SizedBox(
                  height: width / 2 + kGaugeStroke / 2,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(formatEuros(budget, texts), style: kYearSelected),
                      Text(
                        budget == kMaxBudget
                            ? texts.budgetNoLimit
                            : texts.budgetMaximum,
                        style: kCardSubtitle,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
        const SizedBox(height: kPaddingS),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(formatEuros(0, texts), style: kTileHint),
            Text(formatEuros(kMaxBudget, texts), style: kTileHint),
          ],
        ),
        const SizedBox(height: kPaddingM),
        Text(texts.conditionTitle, style: kCardTitle),
        const SizedBox(height: kPaddingS),
        Row(
          spacing: kPaddingS,
          children: [
            for (final value in BikeCondition.values)
              Expanded(
                child: AppCard(
                  isSelected: value == condition,
                  onTap: () => onConditionChanged(value),
                  child: Center(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        conditionName(value, texts),
                        style: kTileUnit,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class BudgetPainter extends CustomPainter {
  BudgetPainter(this.ratio);

  final double ratio; // from 0 to 1

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.width / 2);
    final radius = (size.width - kGaugeStroke) / 2;
    final circle = Rect.fromCircle(center: center, radius: radius);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = kGaugeStroke
      ..strokeCap = StrokeCap.round;

    // An arc starts at the left (pi) and turns clockwise
    canvas.drawArc(circle, pi, pi, false, paint..color = kCardBorder);
    canvas.drawArc(circle, pi, pi * ratio, false, paint..color = kPrimary);

    final tickPaint = Paint()
      ..color = kNavBarSelected
      ..strokeWidth = kMarkWidth;
    final tickStart = radius - kGaugeStroke / 2 - kTickGap;
    for (int i = 0; i <= kTickCount; i++) {
      final isBig = i % kBigTickEvery == 0;
      final tickEnd = tickStart - (isBig ? kBigTickLength : kTickLength);
      final tickAngle = pi + pi * i / kTickCount;
      final direction = Offset(cos(tickAngle), sin(tickAngle));
      canvas.drawLine(
        center + direction * tickStart,
        center + direction * tickEnd,
        tickPaint,
      );
    }

    final angle = pi + pi * ratio;
    final end = center + Offset(cos(angle), sin(angle)) * radius;
    canvas.drawCircle(end, kGaugeHandleRadius, Paint()..color = kPrimaryDark);
    canvas.drawCircle(end, kGaugeHandleRadius / 2, Paint()..color = kAccent);
  }

  @override
  bool shouldRepaint(BudgetPainter oldDelegate) => oldDelegate.ratio != ratio;
}

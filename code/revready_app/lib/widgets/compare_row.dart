import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';

// The best of the two values is green
class CompareRow extends StatelessWidget {
  const CompareRow({
    super.key,
    required this.label,
    required this.left,
    required this.right,
    required this.format,
    this.isLowBest = true,
  });

  final String label;
  final num? left; // null if unknown
  final num? right;
  final String Function(int value) format;
  final bool isLowBest;

  bool _isBest(num? value, num? other) {
    if (value == null || other == null) return false;
    return isLowBest ? value < other : value > other;
  }

  Widget _buildValue(num? value, num? other) {
    return Expanded(
      flex: 2,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerRight,
        child: Text(
          value == null ? '-' : format(value.round()),
          style: _isBest(value, other)
              ? kTileUnit.copyWith(color: kSuccess)
              : kTileUnit,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: kPaddingS),
      child: Row(
        children: [
          Expanded(flex: 3, child: Text(label, style: kCardSubtitle)),
          _buildValue(left, right),
          const SizedBox(width: kPaddingM),
          _buildValue(right, left),
        ],
      ),
    );
  }
}

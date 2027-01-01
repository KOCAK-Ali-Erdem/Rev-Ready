import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/widgets/stat_card.dart';

class StatRow extends StatelessWidget {
  const StatRow({super.key, required this.left, required this.right});

  final StatCard left;
  final StatCard right;

  @override
  Widget build(BuildContext context) {
    // Both cards take the height of the tallest one
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: left),
          const SizedBox(width: kPaddingS),
          Expanded(child: right),
        ],
      ),
    );
  }
}

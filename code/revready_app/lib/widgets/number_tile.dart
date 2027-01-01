import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_card.dart';

class NumberTile extends StatelessWidget {
  const NumberTile({
    super.key,
    required this.number,
    required this.label,
    this.dotColor = kSuccess,
    this.onTap,
  });

  final int? number; // null while loading
  final String label;
  final Color dotColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      height: kTileHeight,
      onTap: onTap,
      // Shrinks on small screens
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Keeps the number centered
                const SizedBox(width: kStatusDotSize),
                Text('${number ?? '–'}', style: kBigNumber),
                Container(
                  width: kStatusDotSize,
                  height: kStatusDotSize,
                  decoration: BoxDecoration(
                    color: dotColor,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
            const SizedBox(height: kPaddingS),
            Text(label, style: kTileLabel, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';

class ReasonRow extends StatelessWidget {
  const ReasonRow({
    super.key,
    required this.title,
    required this.text,
    required this.isGood,
  });

  final String title;
  final String text;
  final bool isGood;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: kPaddingS),
      child: Row(
        children: [
          Container(
            width: kCheckSize,
            height: kCheckSize,
            decoration: BoxDecoration(
              color: isGood ? kSuccess : kWarning,
              shape: BoxShape.circle,
            ),
            child: Icon(
              isGood ? Icons.check : Icons.priority_high,
              color: kText,
              size: kCheckIconSize,
            ),
          ),
          const SizedBox(width: kPaddingM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: kTileUnit),
                Text(text, style: kTileHint),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

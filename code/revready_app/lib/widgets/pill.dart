import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';

class Pill extends StatelessWidget {
  const Pill({
    super.key,
    required this.text,
    this.color = kNavBar,
    this.textColor = kText,
  });

  final String text;
  final Color color;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: kPaddingM,
        vertical: kPaddingXS,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(kRoundRadius),
      ),
      child: Text(
        text,
        style: kTileLabel.copyWith(color: textColor),
        textAlign: TextAlign.center,
      ),
    );
  }
}

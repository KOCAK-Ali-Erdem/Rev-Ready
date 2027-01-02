import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_logo.dart';

class HintCard extends StatelessWidget {
  const HintCard({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(kPaddingM),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(kCardRadius),
        border: Border.all(color: kCardBorder, width: kCardBorderWidth),
      ),
      child: Row(
        children: [
          const AppLogo(height: kButtonIconSize),
          const SizedBox(width: kPaddingM),
          Expanded(child: Text(text, style: kTileUnit)),
        ],
      ),
    );
  }
}

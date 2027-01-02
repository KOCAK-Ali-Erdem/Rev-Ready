import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_card.dart';
import 'package:revready_app/widgets/check_mark.dart';

class ChoiceCard extends StatelessWidget {
  const ChoiceCard({
    super.key,
    this.badge,
    required this.title,
    this.text,
    required this.isSelected,
    required this.onTap,
  });

  final Widget? badge;
  final String title;
  final String? text;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final badge = this.badge;
    final text = this.text;

    return AppCard(
      isSelected: isSelected,
      onTap: onTap,
      child: Row(
        children: [
          if (badge != null) ...[badge, const SizedBox(width: kPaddingM)],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: kCardTitle),
                if (text != null)
                  Text(text, style: isSelected ? kTileUnit : kCardSubtitle),
              ],
            ),
          ),
          CheckMark(isSelected: isSelected),
        ],
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_card.dart';

class ChoiceCard extends StatelessWidget {
  const ChoiceCard({
    super.key,
    required this.title,
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  final String title;
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      isSelected: isSelected,
      onTap: onTap,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: kCardTitle),
                Text(text, style: isSelected ? kTileUnit : kCardSubtitle),
              ],
            ),
          ),
          Container(
            width: kCheckSize,
            height: kCheckSize,
            decoration: BoxDecoration(
              color: isSelected ? kPrimary : null,
              shape: BoxShape.circle,
              border: isSelected
                  ? null
                  : Border.all(color: kNavBarSelected, width: kCardBorderWidth),
            ),
            child: isSelected
                ? const Icon(Icons.check, color: kText, size: kCheckIconSize)
                : null,
          ),
        ],
      ),
    );
  }
}

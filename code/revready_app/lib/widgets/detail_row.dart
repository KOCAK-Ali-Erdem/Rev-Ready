import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_card.dart';
import 'package:revready_app/widgets/round_icon.dart';

class DetailRow extends StatelessWidget {
  const DetailRow({
    super.key,
    required this.icon,
    required this.title,
    required this.text,
    this.color,
    this.isSelected = false,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String text;
  final Color? color;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      isSelected: isSelected,
      child: Row(
        children: [
          RoundIcon(icon: icon, color: color),
          const SizedBox(width: kPaddingM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: kCardTitle),
                Text(text, style: kCardSubtitle),
              ],
            ),
          ),
          if (onTap != null) const Icon(Icons.chevron_right, color: kTextLight),
        ],
      ),
    );
  }
}

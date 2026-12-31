import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_card.dart';

class DetailRow extends StatelessWidget {
  const DetailRow({
    super.key,
    required this.icon,
    required this.title,
    required this.text,
  });

  final IconData icon;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: [
          Container(
            width: kCircleSize,
            height: kCircleSize,
            decoration: const BoxDecoration(
              color: kSelected,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: kAccent),
          ),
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
        ],
      ),
    );
  }
}

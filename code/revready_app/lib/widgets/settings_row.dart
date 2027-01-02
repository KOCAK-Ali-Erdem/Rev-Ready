import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_card.dart';

class SettingsRow extends StatelessWidget {
  const SettingsRow({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final String value;
  final Widget icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: kBodyText.copyWith(color: kText)),
          ),
          icon,
          const SizedBox(width: kPaddingS),
          Text(value, style: kCardSubtitle),
          const SizedBox(width: kPaddingS),
          const Icon(Icons.chevron_right, color: kTextLight),
        ],
      ),
    );
  }
}

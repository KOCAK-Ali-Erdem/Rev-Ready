import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';

// Small square with a text or an icon
class ChoiceBadge extends StatelessWidget {
  const ChoiceBadge({
    super.key,
    this.text,
    this.icon,
    required this.isSelected,
  });

  final String? text;
  final IconData? icon;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? kText : kTextLight;

    return Container(
      width: kBadgeSize,
      height: kBadgeSize,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(kSegmentRadius),
        border: Border.all(
          color: isSelected ? kSelectedBorder : kCardBorder,
          width: kCardBorderWidth,
        ),
      ),
      child: icon == null
          ? Text(text ?? '', style: kCardTitle.copyWith(color: color))
          : Icon(icon, color: color, size: kButtonIconSize),
    );
  }
}

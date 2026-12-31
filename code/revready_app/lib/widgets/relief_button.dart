import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';

// Red if primary, grey otherwise
class ReliefButton extends StatelessWidget {
  const ReliefButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isPrimary = true,
    this.hasArrow = false,
    this.imagePath,
    this.radius = kCardRadius,
  });

  final String label;
  final VoidCallback? onPressed; // null = disabled
  final bool isPrimary;
  final bool hasArrow;
  final String? imagePath;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final isRed = isPrimary && onPressed != null;

    return Container(
      margin: const EdgeInsets.only(bottom: kReliefHeight),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: isRed ? kPrimaryDark : kCardBorder,
            offset: const Offset(0, kReliefHeight),
          ),
        ],
      ),
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: isPrimary ? kPrimary : kCard,
          foregroundColor: kText,
          disabledBackgroundColor: kSelected,
          disabledForegroundColor: kTextLight,
          minimumSize: const Size.fromHeight(kButtonHeight),
          textStyle: kButtonText,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius),
            side: isPrimary
                ? BorderSide.none
                : const BorderSide(color: kCardBorder, width: kCardBorderWidth),
          ),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (imagePath != null) ...[
              Image.asset(imagePath!, height: kButtonIconSize),
              const SizedBox(width: kPaddingM),
            ],
            Flexible(
              child: Text(label.toUpperCase(), textAlign: TextAlign.center),
            ),
            if (hasArrow) ...[
              const SizedBox(width: kPaddingS),
              const Icon(Icons.arrow_forward),
            ],
          ],
        ),
      ),
    );
  }
}

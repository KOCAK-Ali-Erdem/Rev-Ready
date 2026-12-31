import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';

class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.onTap,
    this.height,
    this.radius = kCardRadius,
    this.isSelected = false,
    this.padding = const EdgeInsets.all(kPaddingM),
  });

  final Widget child;
  final VoidCallback? onTap;
  final double? height;
  final double radius;
  final bool isSelected;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final borderColor = isSelected ? kSelectedBorder : kCardBorder;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        margin: const EdgeInsets.only(bottom: kReliefHeight),
        padding: padding,
        decoration: BoxDecoration(
          color: isSelected ? kSelected : kCard,
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(color: borderColor, width: kCardBorderWidth),
          // 3D effect
          boxShadow: [
            BoxShadow(
              color: borderColor,
              offset: const Offset(0, kReliefHeight),
            ),
          ],
        ),
        child: child,
      ),
    );
  }
}

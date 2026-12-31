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
  });

  final Widget child;
  final VoidCallback? onTap;
  final double? height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        margin: const EdgeInsets.only(bottom: kReliefHeight),
        padding: const EdgeInsets.all(kPaddingM),
        decoration: BoxDecoration(
          color: kCard,
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(color: kCardBorder, width: kCardBorderWidth),
          // 3D effect
          boxShadow: const [
            BoxShadow(color: kCardBorder, offset: Offset(0, kReliefHeight)),
          ],
        ),
        child: child,
      ),
    );
  }
}

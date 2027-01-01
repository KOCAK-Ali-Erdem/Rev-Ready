import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';

class RoundIcon extends StatelessWidget {
  const RoundIcon({super.key, required this.icon, this.color});

  final IconData icon;
  final Color? color; // grey if null

  @override
  Widget build(BuildContext context) {
    return Container(
      width: kCircleSize,
      height: kCircleSize,
      decoration: BoxDecoration(
        color: color ?? kSelected,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: color == null ? kAccent : kText),
    );
  }
}

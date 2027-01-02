import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/sizes.dart';

// Square flag of a language
class FlagIcon extends StatelessWidget {
  const FlagIcon({super.key, required this.languageCode, required this.size});

  final String languageCode;
  final double size;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(kFlagRadius),
      child: Image.asset(
        'assets/images/flag_$languageCode.png',
        width: size,
        height: size,
      ),
    );
  }
}

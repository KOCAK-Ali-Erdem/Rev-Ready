import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/sizes.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.height = kLogoHeight});

  final double height;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/logo.png',
      height: height,
      semanticLabel: "Rev'Ready",
    );
  }
}

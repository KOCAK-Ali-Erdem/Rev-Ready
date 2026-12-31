import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/colors.dart';

// Shared background (image to avoid gradient banding)
class AppScreen extends StatelessWidget {
  const AppScreen({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: kBackground,
        image: DecorationImage(
          image: AssetImage('assets/images/background.png'),
          fit: BoxFit.fitHeight,
          repeat: ImageRepeat.repeatX,
          filterQuality: FilterQuality.none,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(child: child),
      ),
    );
  }
}

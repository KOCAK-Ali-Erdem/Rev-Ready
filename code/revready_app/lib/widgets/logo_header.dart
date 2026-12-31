import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/widgets/app_logo.dart';

class LogoHeader extends StatelessWidget {
  const LogoHeader({super.key, this.children = const []});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: kHeaderHeight,
      padding: const EdgeInsets.only(left: kPaddingXL, right: kPaddingL),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [const AppLogo(), ...children],
      ),
    );
  }
}

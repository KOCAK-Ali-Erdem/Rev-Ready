import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';

// The first letter of the name, in a circle
class Avatar extends StatelessWidget {
  const Avatar({super.key, required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: kAvatarSize,
      height: kAvatarSize,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: kPrimary, width: kAvatarBorder),
      ),
      child: Text(
        name.characters.take(1).toString().toUpperCase(),
        style: kBigNumber,
      ),
    );
  }
}

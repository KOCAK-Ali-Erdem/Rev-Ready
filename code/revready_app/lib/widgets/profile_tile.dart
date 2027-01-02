import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_card.dart';

class ProfileTile extends StatelessWidget {
  const ProfileTile({super.key, required this.number, required this.label});

  final int? number; // null while loading
  final String label;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      height: kTileHeight,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(
          children: [
            Text('${number ?? '–'}', style: kBigNumber),
            const SizedBox(height: kPaddingS),
            Text(label, style: kTileLabel, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

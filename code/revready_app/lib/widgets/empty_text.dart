import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';

class EmptyText extends StatelessWidget {
  const EmptyText({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(kPaddingL),
        child: Text(text, style: kBodyText, textAlign: TextAlign.center),
      ),
    );
  }
}

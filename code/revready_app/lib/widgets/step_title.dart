import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';

class StepTitle extends StatelessWidget {
  const StepTitle({super.key, required this.title, required this.text});

  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(kPaddingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: kScreenTitle),
          const SizedBox(height: kPaddingS),
          Text(text, style: kCardSubtitle),
        ],
      ),
    );
  }
}

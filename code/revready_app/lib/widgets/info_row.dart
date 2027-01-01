import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';

class InfoRow extends StatelessWidget {
  const InfoRow({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: kPaddingM),
      child: Row(
        children: [
          Text(label, style: kBodyText),
          const SizedBox(width: kPaddingS),
          Expanded(
            child: Text(value, style: kCardTitle, textAlign: TextAlign.end),
          ),
        ],
      ),
    );
  }
}

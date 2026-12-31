import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_card.dart';

class NumberPad extends StatelessWidget {
  const NumberPad({super.key, required this.onDigit, required this.onDelete});

  final ValueChanged<String> onDigit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return Column(
      children: [
        _buildRow([_buildDigit('1'), _buildDigit('2'), _buildDigit('3')]),
        _buildRow([_buildDigit('4'), _buildDigit('5'), _buildDigit('6')]),
        _buildRow([_buildDigit('7'), _buildDigit('8'), _buildDigit('9')]),
        _buildRow([
          const SizedBox(),
          _buildDigit('0'),
          _buildKey(
            onDelete,
            Icon(
              Icons.backspace,
              color: kText,
              semanticLabel: texts.deleteLabel,
            ),
          ),
        ]),
      ],
    );
  }

  Widget _buildRow(List<Widget> keys) {
    return Row(children: [for (final key in keys) Expanded(child: key)]);
  }

  Widget _buildDigit(String digit) {
    return _buildKey(() => onDigit(digit), Text(digit, style: kBigNumber));
  }

  Widget _buildKey(VoidCallback onTap, Widget child) {
    return Builder(
      builder: (context) => Padding(
        padding: const EdgeInsets.all(kPaddingXS),
        child: AppCard(
          height: MediaQuery.sizeOf(context).height * kKeyRatio,
          padding: EdgeInsets.zero,
          onTap: onTap,
          child: Center(child: child),
        ),
      ),
    );
  }
}

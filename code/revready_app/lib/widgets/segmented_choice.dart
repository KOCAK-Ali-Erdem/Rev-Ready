import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';

class SegmentedChoice extends StatelessWidget {
  const SegmentedChoice({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: kButtonHeight,
      padding: const EdgeInsets.all(kSegmentMargin),
      decoration: BoxDecoration(
        color: kNavBar,
        borderRadius: BorderRadius.circular(kCardRadius),
      ),
      child: Row(
        children: [
          for (int i = 0; i < labels.length; i++)
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => onSelected(i),
                child: Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(horizontal: kPaddingS),
                  decoration: BoxDecoration(
                    color: i == selectedIndex ? kPrimary : null,
                    borderRadius: BorderRadius.circular(kSegmentRadius),
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(labels[i], style: kTileUnit),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

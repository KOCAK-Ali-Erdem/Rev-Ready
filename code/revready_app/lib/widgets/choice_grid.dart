import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/widgets/app_card.dart';
import 'package:revready_app/widgets/check_mark.dart';

const int kChoiceColumns = 2;

class ChoiceGrid extends StatelessWidget {
  const ChoiceGrid({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return GridView(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: kChoiceColumns,
        mainAxisSpacing: kPaddingS,
        crossAxisSpacing: kPaddingS,
        mainAxisExtent: kGridItemHeight,
      ),
      // The whole page scrolls, not the grid
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: children,
    );
  }
}

class GridChoice extends StatelessWidget {
  const GridChoice({
    super.key,
    required this.isSelected,
    required this.onTap,
    required this.child,
  });

  final bool isSelected;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      isSelected: isSelected,
      onTap: onTap,
      child: Stack(
        fit: StackFit.expand,
        children: [
          child,
          Align(
            alignment: Alignment.topRight,
            child: CheckMark(isSelected: isSelected),
          ),
        ],
      ),
    );
  }
}

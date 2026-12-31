import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';

// One dot per bike
class PageDots extends StatelessWidget {
  const PageDots({super.key, required this.count, required this.current});

  final int count;
  final int current;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (int i = 0; i < count; i++)
          Container(
            width: kDotSize,
            height: kDotSize,
            margin: const EdgeInsets.symmetric(horizontal: kPaddingXS),
            decoration: BoxDecoration(
              color: i == current ? kAccent : kNavBarSelected,
              shape: BoxShape.circle,
            ),
          ),
      ],
    );
  }
}

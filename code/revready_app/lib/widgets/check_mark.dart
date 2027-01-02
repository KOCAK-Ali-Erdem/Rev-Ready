import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';

class CheckMark extends StatelessWidget {
  const CheckMark({super.key, required this.isSelected});

  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: kCheckSize,
      height: kCheckSize,
      decoration: BoxDecoration(
        color: isSelected ? kPrimary : null,
        shape: BoxShape.circle,
        border: isSelected
            ? null
            : Border.all(color: kNavBarSelected, width: kCardBorderWidth),
      ),
      child: isSelected
          ? const Icon(Icons.check, color: kText, size: kCheckIconSize)
          : null,
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';

class AppNavBar extends StatelessWidget {
  const AppNavBar({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return Container(
      height: kNavBarHeight,
      margin: const EdgeInsets.all(kPaddingL),
      decoration: BoxDecoration(
        color: kNavBar,
        borderRadius: BorderRadius.circular(kRoundRadius),
        border: Border.all(color: kCardBorder),
      ),
      child: Row(
        children: [
          _buildItem(0, Icons.search, texts.navSearch),
          _buildItem(1, Icons.two_wheeler, texts.navGarage),
          _buildItem(2, Icons.person_outline, texts.navProfile),
        ],
      ),
    );
  }

  Widget _buildItem(int index, IconData icon, String label) {
    final isSelected = index == selectedIndex;

    return Expanded(
      child: Container(
        height: kNavBarItemHeight,
        margin: const EdgeInsets.symmetric(horizontal: kNavBarItemMargin),
        decoration: BoxDecoration(
          color: isSelected ? kNavBarSelected : Colors.transparent,
          borderRadius: BorderRadius.circular(kRoundRadius),
        ),
        child: IconButton(
          icon: Icon(icon, color: kText, size: kIconSize),
          tooltip: label,
          isSelected: isSelected,
          onPressed: () => onSelected(index),
        ),
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/screens/favorites_screen.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';

// Opens the favorites
class FavoritesButton extends StatelessWidget {
  const FavoritesButton({super.key, required this.onRestart});

  final VoidCallback onRestart; // to answer the questions again

  Future<void> _openFavorites(BuildContext context) async {
    final mustRestart = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (context) => const FavoritesScreen()),
    );
    if (mustRestart == true && context.mounted) onRestart();
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.bookmarks, color: kText, size: kSmallIconSize),
      tooltip: AppLocalizations.of(context)!.favoritesTitle,
      onPressed: () => _openFavorites(context),
    );
  }
}

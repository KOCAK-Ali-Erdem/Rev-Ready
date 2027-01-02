import 'package:dto/dto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/services/favorite_service.dart';
import 'package:revready_app/widgets/relief_button.dart';

// Adds the bike to the favorites, or removes it
class FavoriteToggle extends StatefulWidget {
  const FavoriteToggle({super.key, required this.bike, required this.score});

  final Bike bike;
  final int score;

  @override
  State<FavoriteToggle> createState() => _FavoriteToggleState();
}

class _FavoriteToggleState extends State<FavoriteToggle> {
  late final Stream<List<Favorite>> _favoritesStream;

  @override
  void initState() {
    super.initState();
    _favoritesStream = FavoriteService().favorites;
  }

  Future<void> _toggle(bool isFavorite) async {
    final texts = AppLocalizations.of(context)!;

    try {
      if (isFavorite) {
        await FavoriteService().deleteFavorite(widget.bike.id);
      } else {
        await FavoriteService().addFavorite(widget.bike, widget.score);
      }
    } on Exception {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(texts.saveError)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return StreamBuilder<List<Favorite>>(
      stream: _favoritesStream,
      builder: (context, snapshot) {
        final favorites = snapshot.data ?? [];
        final isFavorite = favorites.any(
          (favorite) => favorite.id == widget.bike.id,
        );

        return ReliefButton(
          label: isFavorite ? texts.removeFavorite : texts.addFavorite,
          isPrimary: !isFavorite,
          onPressed: snapshot.hasData ? () => _toggle(isFavorite) : null,
        );
      },
    );
  }
}

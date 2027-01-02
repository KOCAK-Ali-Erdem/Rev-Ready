import 'package:dto/dto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/screens/compare_screen.dart';
import 'package:revready_app/screens/favorite_screen.dart';
import 'package:revready_app/services/favorite_service.dart';
import 'package:revready_app/services/garage_service.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_screen.dart';
import 'package:revready_app/widgets/back_header.dart';
import 'package:revready_app/widgets/empty_text.dart';
import 'package:revready_app/widgets/favorite_card.dart';
import 'package:revready_app/widgets/relief_button.dart';

const int kFavoriteColumns = 2;

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  late final Stream<List<Bike>> _catalogStream;
  late final Stream<List<Favorite>> _favoritesStream;
  Favorite? _selected; // the first bike to compare

  @override
  void initState() {
    super.initState();
    _catalogStream = GarageService().catalog;
    _favoritesStream = FavoriteService().favorites;
  }

  void _open(Bike bike, int score) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => FavoriteScreen(bike: bike, score: score),
      ),
    );
  }

  // The second bike opens the comparison
  void _select(Favorite favorite, Map<String, Bike> bikes) {
    final selected = _selected;
    if (selected == null) {
      setState(() => _selected = favorite);
      return;
    }

    setState(() => _selected = null);
    if (selected.id == favorite.id) return;

    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => CompareScreen(
          left: bikes[selected.id]!,
          leftScore: selected.score,
          right: bikes[favorite.id]!,
          rightScore: favorite.score,
        ),
      ),
    );
  }

  Widget _buildFavorites(List<Favorite> favorites, List<Bike> catalog) {
    final texts = AppLocalizations.of(context)!;
    final bikes = {for (final bike in catalog) bike.id: bike};
    final known = favorites.where((item) => bikes.containsKey(item.id));

    if (known.isEmpty) return EmptyText(text: texts.noFavorites);
    final canCompare = known.length > 1;

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: kPaddingL),
      children: [
        Text(
          canCompare ? texts.chooseFavorites : texts.addSecondFavorite,
          style: kCardSubtitle,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: kPaddingM),
        GridView(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: kFavoriteColumns,
            mainAxisSpacing: kPaddingS,
            crossAxisSpacing: kPaddingS,
            mainAxisExtent: kFavoriteHeight,
          ),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            for (final favorite in known)
              FavoriteCard(
                bike: bikes[favorite.id]!,
                score: favorite.score,
                isSelected: favorite.id == _selected?.id,
                onTap: () => _open(bikes[favorite.id]!, favorite.score),
                onCheck: canCompare ? () => _select(favorite, bikes) : null,
              ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return AppScreen(
      child: Column(
        children: [
          BackHeader(title: texts.favoritesTitle),
          Expanded(
            child: StreamBuilder<List<Bike>>(
              stream: _catalogStream,
              builder: (context, catalog) => StreamBuilder<List<Favorite>>(
                stream: _favoritesStream,
                builder: (context, favorites) {
                  if (catalog.hasError || favorites.hasError) {
                    return EmptyText(text: texts.catalogError);
                  }
                  if (!catalog.hasData || !favorites.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return _buildFavorites(favorites.data!, catalog.data!);
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(kPaddingL),
            child: ReliefButton(
              label: texts.restartFinder,
              isPrimary: false,
              hasArrow: true,
              onPressed: () => Navigator.pop(context, true),
            ),
          ),
        ],
      ),
    );
  }
}

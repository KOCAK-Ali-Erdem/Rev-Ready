import 'package:dto/dto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/widgets/app_screen.dart';
import 'package:revready_app/widgets/back_header.dart';
import 'package:revready_app/widgets/compare_card.dart';
import 'package:revready_app/widgets/favorite_card.dart';

class CompareScreen extends StatelessWidget {
  const CompareScreen({
    super.key,
    required this.left,
    required this.leftScore,
    required this.right,
    required this.rightScore,
  });

  final Bike left;
  final int leftScore;
  final Bike right;
  final int rightScore;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return AppScreen(
      child: Column(
        children: [
          BackHeader(title: texts.compareTitle),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: kPaddingL),
              children: [
                SizedBox(
                  height: kFavoriteHeight,
                  child: Row(
                    spacing: kPaddingS,
                    children: [
                      Expanded(
                        child: FavoriteCard(bike: left, score: leftScore),
                      ),
                      Expanded(
                        child: FavoriteCard(bike: right, score: rightScore),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: kPaddingS),
                CompareCard(left: left, right: right),
                const SizedBox(height: kPaddingL),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

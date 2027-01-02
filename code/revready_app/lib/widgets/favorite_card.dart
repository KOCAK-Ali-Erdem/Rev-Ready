import 'package:dto/dto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_card.dart';
import 'package:revready_app/widgets/check_mark.dart';
import 'package:revready_app/widgets/match_ring.dart';
import 'package:revready_app/widgets/style_image.dart';

class FavoriteCard extends StatelessWidget {
  const FavoriteCard({
    super.key,
    required this.bike,
    required this.score,
    this.isSelected = false,
    this.onTap,
    this.onCheck,
  });

  final Bike bike;
  final int score;
  final bool isSelected;
  final VoidCallback? onTap;
  final VoidCallback? onCheck; // null = no check mark

  @override
  Widget build(BuildContext context) {
    final card = AppCard(
      isSelected: isSelected,
      onTap: onTap,
      child: Column(
        children: [
          Expanded(
            child: StyleImage(type: bike.type, width: kFavoriteImageWidth),
          ),
          const SizedBox(height: kPaddingS),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              '${bike.brand}\n${bike.model}',
              style: kCardTitle,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: kPaddingS),
          MatchRing(score: score),
        ],
      ),
    );
    if (onCheck == null) return card;

    return Stack(
      fit: StackFit.expand,
      children: [
        card,
        Align(
          alignment: Alignment.topRight,
          child: IconButton(
            icon: CheckMark(isSelected: isSelected),
            tooltip: AppLocalizations.of(context)!.compareTitle,
            onPressed: onCheck,
          ),
        ),
      ],
    );
  }
}

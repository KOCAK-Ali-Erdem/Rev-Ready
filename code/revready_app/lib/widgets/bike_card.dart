import 'package:dto/models/bike.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';

class BikeCard extends StatelessWidget {
  const BikeCard({super.key, required this.bike});

  final Bike bike;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: kPaddingM),
      padding: const EdgeInsets.all(kPaddingM),
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(kCardRadius),
        border: Border.all(color: kCardBorder, width: kCardBorderWidth),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(bike.model, style: kCardTitle),
          const SizedBox(height: kPaddingS),
          Text(bike.brand, style: kCardSubtitle),
        ],
      )
    );
  }
}

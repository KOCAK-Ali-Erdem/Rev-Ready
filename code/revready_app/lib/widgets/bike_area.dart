import 'package:material_ui/material_ui.dart';
import 'package:revready_app/styles/sizes.dart';

class BikeArea extends StatelessWidget {
  const BikeArea({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: kPaddingM),
      child: Center(
        child: Image.asset('assets/images/bike.png', width: kBikeImageWidth),
      ),
    );
  }
}

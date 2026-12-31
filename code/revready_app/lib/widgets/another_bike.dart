import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/dashed_border.dart';
import 'package:revready_app/widgets/relief_button.dart';

// Last page of the garage
class AnotherBike extends StatelessWidget {
  const AnotherBike({
    super.key,
    required this.onAddBike,
    required this.onFindBike,
  });

  final VoidCallback onAddBike;
  final VoidCallback onFindBike;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: kPaddingL),
      child: Column(
        children: [
          Expanded(
            child: CustomPaint(
              painter: DashedBorder(),
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(kPaddingL),
                  child: Column(
                    children: [
                      Container(
                        width: kBigCircleSize,
                        height: kBigCircleSize,
                        decoration: const BoxDecoration(
                          color: kPrimary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.add,
                          color: kText,
                          size: kBigIconSize,
                        ),
                      ),
                      const SizedBox(height: kPaddingM),
                      Text(
                        texts.anotherBikeTitle,
                        style: kScreenTitle,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: kPaddingM),
                      Text(
                        texts.anotherBikeText,
                        style: kBodyText,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: kPaddingM),
          ReliefButton(label: texts.addAnotherBike, onPressed: onAddBike),
          const SizedBox(height: kPaddingS),
          ReliefButton(
            label: texts.findBikeButton,
            isPrimary: false,
            onPressed: onFindBike,
          ),
        ],
      ),
    );
  }
}

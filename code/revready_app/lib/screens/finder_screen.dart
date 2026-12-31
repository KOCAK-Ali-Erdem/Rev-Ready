import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/screens/add_bike_screen.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/logo_header.dart';
import 'package:revready_app/widgets/relief_button.dart';

class FinderScreen extends StatelessWidget {
  const FinderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return Column(
      children: [
        const LogoHeader(),
        Expanded(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(kPaddingL),
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/finder.png',
                    height: kFinderImageHeight,
                  ),
                  const SizedBox(height: kPaddingXL),
                  Text(
                    texts.finderTitle,
                    style: kScreenTitle,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: kPaddingM),
                  Text(
                    texts.finderText,
                    style: kBodyText,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: kPaddingL),
          child: ReliefButton(
            label: texts.finderButton,
            hasArrow: true,
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (context) => const AddBikeScreen(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/models/finder_answers.dart';
import 'package:revready_app/screens/question_screen.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/favorites_button.dart';
import 'package:revready_app/widgets/finder_results.dart';
import 'package:revready_app/widgets/logo_header.dart';
import 'package:revready_app/widgets/relief_button.dart';

class FinderScreen extends StatefulWidget {
  const FinderScreen({super.key});

  @override
  State<FinderScreen> createState() => _FinderScreenState();
}

class _FinderScreenState extends State<FinderScreen> {
  FinderAnswers? _answers; // null before the questions

  Future<void> _askQuestions() async {
    final answers = await Navigator.push<FinderAnswers>(
      context,
      MaterialPageRoute(
        builder: (context) => QuestionScreen(answers: _answers),
      ),
    );
    // null if the questions were closed
    if (answers != null) setState(() => _answers = answers);
  }

  @override
  Widget build(BuildContext context) {
    final answers = _answers;

    return Column(
      children: [
        LogoHeader(children: [FavoritesButton(onRestart: _askQuestions)]),
        Expanded(
          child: answers == null
              ? _buildIntro()
              : FinderResults(answers: answers, onEdit: _askQuestions),
        ),
      ],
    );
  }

  Widget _buildIntro() {
    final texts = AppLocalizations.of(context)!;

    return Column(
      children: [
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
            onPressed: _askQuestions,
          ),
        ),
      ],
    );
  }
}

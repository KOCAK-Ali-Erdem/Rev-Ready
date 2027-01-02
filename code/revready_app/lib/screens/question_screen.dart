import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/models/bike_match.dart';
import 'package:revready_app/models/finder_answers.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/finder_labels.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/validators/validators.dart';
import 'package:revready_app/widgets/app_screen.dart';
import 'package:revready_app/widgets/budget_step.dart';
import 'package:revready_app/widgets/choice_badge.dart';
import 'package:revready_app/widgets/choice_card.dart';
import 'package:revready_app/widgets/choice_grid.dart';
import 'package:revready_app/widgets/height_step.dart';
import 'package:revready_app/widgets/hint_card.dart';
import 'package:revready_app/widgets/power_step.dart';
import 'package:revready_app/widgets/relief_button.dart';
import 'package:revready_app/widgets/step_header.dart';
import 'package:revready_app/widgets/step_title.dart';

const int kQuestionCount = 8;
const int kDefaultHeight = 175;
const int kDefaultBudget = 8000;

class QuestionScreen extends StatefulWidget {
  const QuestionScreen({super.key, this.answers});

  final FinderAnswers? answers; // to change the previous answers

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  int _step = 0;
  Licence? _licence;
  RangeValues _power = const RangeValues(0, 0);
  Experience? _experience;
  int _height = kDefaultHeight;
  final _inseamController = TextEditingController();
  List<RidingUse> _uses = [];
  List<BikeStyle> _styles = [];
  int _budget = kDefaultBudget;
  BikeCondition _condition = BikeCondition.both;
  List<Priority> _priorities = [];

  @override
  void initState() {
    super.initState();
    final answers = widget.answers;
    if (answers == null) return;

    _licence = answers.licence;
    _power = RangeValues(
      answers.minPowerKw.toDouble(),
      answers.maxPowerKw.toDouble(),
    );
    _experience = answers.experience;
    _height = answers.heightCm;
    _inseamController.text = '${answers.inseamCm ?? ''}';
    _uses = answers.uses;
    _styles = answers.styles;
    _budget = answers.budgetEur;
    _condition = answers.condition;
    _priorities = answers.priorities;
  }

  @override
  void dispose() {
    _inseamController.dispose();
    super.dispose();
  }

  void _goBack() {
    if (_step == 0) {
      Navigator.pop(context);
    } else {
      setState(() => _step--);
    }
  }

  void _goNext() {
    if (_step < kQuestionCount - 1) {
      setState(() => _step++);
      return;
    }

    // Gives the answers back to the previous screen
    Navigator.pop(
      context,
      FinderAnswers(
        licence: _licence!,
        minPowerKw: _power.start.round(),
        maxPowerKw: _power.end.round(),
        experience: _experience!,
        heightCm: _height,
        inseamCm: int.tryParse(_inseamController.text),
        uses: _uses,
        styles: _styles,
        budgetEur: _budget,
        condition: _condition,
        priorities: _priorities,
      ),
    );
  }

  bool get _canContinue {
    return switch (_step) {
      0 => _licence != null,
      2 => _experience != null,
      3 => isInseamValid(_inseamController.text),
      4 => _uses.isNotEmpty,
      5 => _styles.isNotEmpty,
      7 => _priorities.length == kPriorityPoints.length,
      _ => true,
    };
  }

  // Each licence starts with all its powers
  void _chooseLicence(Licence licence) {
    setState(() {
      _licence = licence;
      _power = RangeValues(0, licence.maxPowerKw.toDouble());
    });
  }

  // Adds the value, or removes it if it's already there
  List<T> _toggle<T>(List<T> values, T value) {
    if (values.contains(value)) {
      return values.where((item) => item != value).toList();
    }
    return [...values, value];
  }

  void _togglePriority(Priority priority) {
    final isFull = _priorities.length == kPriorityPoints.length;
    if (isFull && !_priorities.contains(priority)) return;
    setState(() => _priorities = _toggle(_priorities, priority));
  }

  Widget _buildLicence() {
    final texts = AppLocalizations.of(context)!;

    return ListView(
      children: [
        StepTitle(title: texts.licenceTitle, text: texts.licenceSubtitle),
        for (final licence in Licence.values) ...[
          ChoiceCard(
            badge: ChoiceBadge(
              text: licenceBadge(licence),
              isSelected: licence == _licence,
            ),
            title: licenceName(licence, texts),
            text: licenceText(licence, texts),
            isSelected: licence == _licence,
            onTap: () => _chooseLicence(licence),
          ),
          const SizedBox(height: kPaddingS),
        ],
      ],
    );
  }

  Widget _buildExperience() {
    final texts = AppLocalizations.of(context)!;

    return ListView(
      children: [
        StepTitle(title: texts.experienceTitle, text: texts.experienceSubtitle),
        for (final experience in Experience.values) ...[
          ChoiceCard(
            badge: ChoiceBadge(
              text: experienceBadge(experience),
              isSelected: experience == _experience,
            ),
            title: experienceName(experience, texts),
            isSelected: experience == _experience,
            onTap: () => setState(() => _experience = experience),
          ),
          const SizedBox(height: kPaddingS),
        ],
      ],
    );
  }

  Widget _buildUses() {
    final texts = AppLocalizations.of(context)!;

    return ListView(
      children: [
        StepTitle(title: texts.usesTitle, text: texts.usesText),
        ChoiceGrid(
          children: [
            for (final use in RidingUse.values)
              GridChoice(
                isSelected: _uses.contains(use),
                onTap: () => setState(() => _uses = _toggle(_uses, use)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      useIcon(use),
                      color: _uses.contains(use) ? kAccent : kText,
                      size: kIconSize,
                    ),
                    const Spacer(),
                    Text(useName(use, texts), style: kCardTitle),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildStyles() {
    final texts = AppLocalizations.of(context)!;

    return ListView(
      children: [
        StepTitle(title: texts.stylesTitle, text: texts.stylesText),
        ChoiceGrid(
          children: [
            for (final style in BikeStyle.values)
              GridChoice(
                isSelected: _styles.contains(style),
                onTap: () => setState(() => _styles = _toggle(_styles, style)),
                child: Column(
                  children: [
                    Expanded(child: Image.asset(styleImage(style))),
                    const SizedBox(height: kPaddingS),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(styleName(style, texts), style: kCardTitle),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildPriorities() {
    final texts = AppLocalizations.of(context)!;

    return ListView(
      children: [
        StepTitle(title: texts.prioritiesTitle, text: texts.prioritiesText),
        // The selected ones first, in order
        for (final priority in [
          ..._priorities,
          ...Priority.values.where((item) => !_priorities.contains(item)),
        ]) ...[
          _buildPriority(priority, texts),
          const SizedBox(height: kPaddingS),
        ],
      ],
    );
  }

  Widget _buildPriority(Priority priority, AppLocalizations texts) {
    final isSelected = _priorities.contains(priority);

    return ChoiceCard(
      badge: isSelected
          ? ChoiceBadge(
              text: '${_priorities.indexOf(priority) + 1}',
              isSelected: true,
            )
          : ChoiceBadge(icon: priorityIcon(priority), isSelected: false),
      title: priorityName(priority, texts),
      isSelected: isSelected,
      onTap: () => _togglePriority(priority),
    );
  }

  Widget _buildStep() {
    return switch (_step) {
      0 => _buildLicence(),
      1 => PowerStep(
        range: _power,
        maxPower: _licence!.maxPowerKw,
        onChanged: (range) => setState(() => _power = range),
      ),
      2 => _buildExperience(),
      3 => HeightStep(
        height: _height,
        onChanged: (height) => setState(() => _height = height),
        inseamController: _inseamController,
      ),
      4 => _buildUses(),
      5 => _buildStyles(),
      6 => BudgetStep(
        budget: _budget,
        onChanged: (budget) => setState(() => _budget = budget),
        condition: _condition,
        onConditionChanged: (condition) =>
            setState(() => _condition = condition),
      ),
      _ => _buildPriorities(),
    };
  }

  String? _hint(AppLocalizations texts) {
    final licence = _licence;
    return switch (_step) {
      0 => licence == null ? null : licenceHint(licence, texts),
      1 => texts.powerHint,
      2 => _experience == null ? null : texts.experienceHint,
      3 => texts.heightHint,
      6 => texts.budgetHint,
      _ => null,
    };
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;
    final isLastStep = _step == kQuestionCount - 1;
    final isKeyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;
    final isSmall = MediaQuery.sizeOf(context).height < kSmallScreenHeight;
    final hint = isSmall ? null : _hint(texts);

    // The phone's back button also goes to the previous question
    return PopScope(
      canPop: _step == 0,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) _goBack();
      },
      child: AppScreen(
        child: Column(
          children: [
            StepHeader(step: _step, stepCount: kQuestionCount, onBack: _goBack),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: kPaddingL),
                child: _buildStep(),
              ),
            ),
            if (!isKeyboardOpen)
              Padding(
                padding: const EdgeInsets.all(kPaddingL),
                child: Column(
                  children: [
                    if (hint != null) ...[
                      HintCard(text: hint),
                      const SizedBox(height: kPaddingM),
                    ],
                    // Follows the text of the inseam field
                    ListenableBuilder(
                      listenable: _inseamController,
                      builder: (context, child) => ReliefButton(
                        label: isLastStep
                            ? texts.seeResults
                            : texts.continueButton,
                        hasArrow: true,
                        onPressed: _canContinue ? _goNext : null,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

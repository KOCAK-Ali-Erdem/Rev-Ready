import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/validators/validators.dart';
import 'package:revready_app/widgets/number_field.dart';
import 'package:revready_app/widgets/step_title.dart';

const int kMinHeight = 140;
const int kMaxHeight = 210;
const int kVisibleMarks = 31;
const int kLabelEvery = 5;

class HeightStep extends StatefulWidget {
  const HeightStep({
    super.key,
    required this.height,
    required this.onChanged,
    required this.inseamController,
  });

  final int height;
  final ValueChanged<int> onChanged;
  final TextEditingController inseamController;

  @override
  State<HeightStep> createState() => _HeightStepState();
}

class _HeightStepState extends State<HeightStep> {
  late final PageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PageController(
      initialPage: widget.height - kMinHeight,
      viewportFraction: 1 / kVisibleMarks,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildMark(int height) {
    final isSelected = height == widget.height;
    final hasLabel = height % kLabelEvery == 0;

    // The label is wider than the mark
    return OverflowBox(
      maxWidth: kMarkLabelWidth,
      child: Column(
        children: [
          SizedBox(
            height: kBigMarkHeight,
            child: Center(
              child: Container(
                width: isSelected ? kSelectedMarkWidth : kMarkWidth,
                height: isSelected || hasLabel ? kBigMarkHeight : kMarkHeight,
                color: isSelected
                    ? kAccent
                    : hasLabel
                    ? kTextLight
                    : kNavBarSelected,
              ),
            ),
          ),
          const SizedBox(height: kPaddingS),
          if (hasLabel)
            Text('$height', style: isSelected ? kTileLabel : kTileHint),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return ListView(
      children: [
        StepTitle(title: texts.heightTitle, text: texts.heightText),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text('${widget.height}', style: kHugeNumber),
              const SizedBox(width: kPaddingS),
              const Text('cm', style: kHugeUnit),
            ],
          ),
        ),
        const SizedBox(height: kPaddingM),
        SizedBox(
          height: kRulerHeight,
          // A horizontal list with one page per centimeter
          child: PageView.builder(
            controller: _controller,
            pageSnapping: false,
            itemCount: kMaxHeight - kMinHeight + 1,
            onPageChanged: (page) => widget.onChanged(kMinHeight + page),
            itemBuilder: (context, index) => _buildMark(kMinHeight + index),
          ),
        ),
        const SizedBox(height: kPaddingM),
        Form(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: NumberField(
            controller: widget.inseamController,
            label: texts.inseamLabel,
            unit: 'cm',
            validator: (value) => validateInseam(value, texts),
          ),
        ),
      ],
    );
  }
}

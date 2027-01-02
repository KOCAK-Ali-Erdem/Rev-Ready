import 'package:dto/dto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/screens/bike_added_screen.dart';
import 'package:revready_app/services/garage_service.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_screen.dart';
import 'package:revready_app/widgets/bike_step.dart';
import 'package:revready_app/widgets/mileage_step.dart';
import 'package:revready_app/widgets/relief_button.dart';
import 'package:revready_app/widgets/step_header.dart';
import 'package:revready_app/widgets/year_step.dart';

const int kAddBikeSteps = 3;

class AddBikeScreen extends StatefulWidget {
  const AddBikeScreen({super.key});

  @override
  State<AddBikeScreen> createState() => _AddBikeScreenState();
}

class _AddBikeScreenState extends State<AddBikeScreen> {
  int _step = 0;
  Bike? _bike;
  int _year = DateTime.now().year;
  bool _isA2Version = false;
  int _mileage = 0;
  bool _isLoading = false;

  void _goBack() {
    if (_step == 0) {
      Navigator.pop(context);
    } else {
      setState(() => _step--);
    }
  }

  void _goNext() {
    if (_step < kAddBikeSteps - 1) {
      setState(() => _step++);
    } else {
      _submit();
    }
  }

  Future<void> _submit() async {
    final bike = _bike!;

    setState(() => _isLoading = true);
    try {
      await GarageService().addBike(
        bike,
        year: _year,
        mileageKm: _mileage,
        isA2Version: _isA2Version,
      );
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute<void>(
          builder: (context) => BikeAddedScreen(
            name: '${bike.brand} ${bike.model}',
            year: _year,
            mileageKm: _mileage,
          ),
        ),
        result: true, // tells the garage that a bike was added
      );
    } on Exception {
      if (!mounted) return;
      final texts = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(texts.addBikeError)));
      setState(() => _isLoading = false);
    }
  }

  Widget _buildStep() {
    final texts = AppLocalizations.of(context)!;

    if (_step == 0) {
      return BikeStep(
        selectedBike: _bike,
        onSelected: (bike) => setState(() {
          _bike = bike;
          _isA2Version = false;
        }),
      );
    }
    if (_step == 1) {
      return YearStep(
        year: _year,
        onChanged: (year) => setState(() => _year = year),
        hasA2Version: _bike!.hasA2Version,
        isA2Version: _isA2Version,
        onVersionChanged: (isA2) => setState(() => _isA2Version = isA2),
      );
    }
    return MileageStep(
      title: texts.mileageStepTitle,
      message: Text(
        texts.mileageStepText,
        style: kCardSubtitle,
        textAlign: TextAlign.center,
      ),
      mileage: _mileage,
      onChanged: (mileage) => setState(() => _mileage = mileage),
    );
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;
    final isLastStep = _step == kAddBikeSteps - 1;
    final isKeyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;
    final canContinue = _bike != null && !_isLoading;

    // The phone's back button also goes to the previous step
    return PopScope(
      canPop: _step == 0,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) _goBack();
      },
      child: AppScreen(
        child: Column(
          children: [
            StepHeader(step: _step, stepCount: kAddBikeSteps, onBack: _goBack),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: kPaddingL),
                child: _buildStep(),
              ),
            ),
            if (!isKeyboardOpen)
              Padding(
                padding: const EdgeInsets.all(kPaddingL),
                child: ReliefButton(
                  label: isLastStep
                      ? texts.addBikeButton
                      : texts.continueButton,
                  hasArrow: !isLastStep,
                  onPressed: canContinue ? _goNext : null,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

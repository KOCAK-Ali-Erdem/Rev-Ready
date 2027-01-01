import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/services/mileage_service.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/maintenance_labels.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/widgets/app_screen.dart';
import 'package:revready_app/widgets/back_header.dart';
import 'package:revready_app/widgets/mileage_step.dart';
import 'package:revready_app/widgets/pill.dart';
import 'package:revready_app/widgets/relief_button.dart';

class UpdateMileageScreen extends StatefulWidget {
  const UpdateMileageScreen({
    super.key,
    required this.userBikeId,
    required this.currentKm,
  });

  final String userBikeId;
  final int currentKm;

  @override
  State<UpdateMileageScreen> createState() => _UpdateMileageScreenState();
}

class _UpdateMileageScreenState extends State<UpdateMileageScreen> {
  late int _mileage;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _mileage = widget.currentKm;
  }

  Future<void> _submit() async {
    setState(() => _isLoading = true);
    try {
      await MileageService(widget.userBikeId).addReading(_mileage);
      if (!mounted) return;
      Navigator.pop(context);
    } on Exception {
      if (!mounted) return;
      final texts = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(texts.saveError)));
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;
    final added = _mileage - widget.currentKm;
    // The mileage can't go down
    final isTooLow = added < 0;

    return AppScreen(
      child: Column(
        children: [
          const BackHeader(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: kPaddingL),
              child: MileageStep(
                title: texts.updateMileageTitle,
                message: Pill(
                  text: isTooLow
                      ? texts.mileageTooLow(formatKm(widget.currentKm, texts))
                      : texts.addedSinceLast(formatKm(added, texts)),
                  textColor: isTooLow ? kDanger : kText,
                ),
                mileage: _mileage,
                onChanged: (mileage) => setState(() => _mileage = mileage),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(kPaddingL),
            child: ReliefButton(
              label: texts.saveButton,
              onPressed: isTooLow || _isLoading ? null : _submit,
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:dto/dto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/services/garage_service.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/validators/validators.dart';
import 'package:revready_app/widgets/bike_card.dart';

class AddBikeScreen extends StatefulWidget {
  const AddBikeScreen({super.key, required this.bike});

  final Bike bike;

  @override
  State<AddBikeScreen> createState() => _AddBikeScreenState();
}

class _AddBikeScreenState extends State<AddBikeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _yearController = TextEditingController();
  final _mileageController = TextEditingController();

  @override
  void dispose() {
    _yearController.dispose();
    _mileageController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final year = int.parse(_yearController.text);
    final mileage = int.parse(_mileageController.text);

    try {
      await GarageService().addBike(widget.bike, year, mileage);
      if (!mounted) return;
      Navigator.popUntil(context, (route) => route.isFirst);
    } on Exception {
      if (!mounted) return;
      final texts = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(texts.addBikeError)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(
        title: Text(texts.addBikeTitle),
        backgroundColor: kBackground,
        foregroundColor: kText,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(kPaddingM),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                BikeCard(bike: widget.bike),
                TextFormField(
                  controller: _yearController,
                  style: kFieldText,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: texts.yearLabel),
                  validator: (value) => validateYear(value, texts),
                ),
                const SizedBox(height: kPaddingM),
                TextFormField(
                  controller: _mileageController,
                  style: kFieldText,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: texts.mileageLabel),
                  validator: (value) => validateMileage(value, texts),
                ),
                const SizedBox(height: kPaddingM),
                FilledButton(
                  onPressed: _submit,
                  child: Text(texts.addBikeButton),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
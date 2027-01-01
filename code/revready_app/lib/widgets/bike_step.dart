import 'package:dto/dto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/services/garage_service.dart';
import 'package:revready_app/styles/formats.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/choice_card.dart';
import 'package:revready_app/widgets/step_title.dart';

class BikeStep extends StatefulWidget {
  const BikeStep({
    super.key,
    required this.selectedBike,
    required this.onSelected,
  });

  final Bike? selectedBike;
  final ValueChanged<Bike> onSelected;

  @override
  State<BikeStep> createState() => _BikeStepState();
}

class _BikeStepState extends State<BikeStep> {
  late final Stream<List<Bike>> _catalogStream;
  String _search = '';

  @override
  void initState() {
    super.initState();
    _catalogStream = GarageService().catalog;
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        StepTitle(title: texts.bikeStepTitle, text: texts.bikeStepText),
        TextField(
          style: kCardTitle,
          decoration: InputDecoration(hintText: texts.searchHint),
          onChanged: (value) => setState(() => _search = value.toLowerCase()),
        ),
        const SizedBox(height: kPaddingM),
        Expanded(
          child: StreamBuilder<List<Bike>>(
            stream: _catalogStream,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Text(texts.catalogError, style: kCardSubtitle);
              }
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }

              final bikes = snapshot.data!;
              final results = bikes.where((bike) {
                final name = '${bike.brand} ${bike.model}'.toLowerCase();
                return name.contains(_search);
              }).toList();

              if (results.isEmpty) {
                return Text(
                  texts.searchEmpty,
                  style: kCardSubtitle,
                  textAlign: TextAlign.center,
                );
              }

              return ListView.separated(
                itemCount: results.length,
                separatorBuilder: (context, index) {
                  return const SizedBox(height: kPaddingS);
                },
                itemBuilder: (context, index) {
                  final bike = results[index];
                  final engine = formatNumber(bike.engineCc, texts.localeName);
                  return ChoiceCard(
                    title: '${bike.brand} ${bike.model}',
                    text: '${bike.type}, $engine cm³',
                    isSelected: bike.id == widget.selectedBike?.id,
                    onTap: () {
                      FocusScope.of(context).unfocus(); // hides the keyboard
                      widget.onSelected(bike);
                    },
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

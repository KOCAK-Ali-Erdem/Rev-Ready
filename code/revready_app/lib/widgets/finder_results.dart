import 'package:dto/dto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/models/bike_match.dart';
import 'package:revready_app/models/finder_answers.dart';
import 'package:revready_app/screens/match_screen.dart';
import 'package:revready_app/services/garage_service.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/finder_labels.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/empty_text.dart';
import 'package:revready_app/widgets/match_card.dart';
import 'package:revready_app/widgets/pill.dart';

class FinderResults extends StatefulWidget {
  const FinderResults({super.key, required this.answers, required this.onEdit});

  final FinderAnswers answers;
  final VoidCallback onEdit;

  @override
  State<FinderResults> createState() => _FinderResultsState();
}

class _FinderResultsState extends State<FinderResults> {
  late final Stream<List<Bike>> _catalogStream;

  @override
  void initState() {
    super.initState();
    _catalogStream = GarageService().catalog;
  }

  Future<void> _openMatch(BikeMatch match) async {
    final mustRestart = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (context) => MatchScreen(match: match)),
    );
    if (mustRestart == true) widget.onEdit();
  }

  Widget _buildResults(List<BikeMatch> matches) {
    final texts = AppLocalizations.of(context)!;
    final answers = widget.answers;

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: kPaddingL),
      children: [
        Row(
          children: [
            const SizedBox(width: kPaddingM),
            Expanded(
              child: Text(
                texts.resultsTitle(matches.length),
                style: kScreenTitle,
              ),
            ),
            IconButton(
              icon: const Icon(Icons.edit, color: kText),
              tooltip: texts.editAnswers,
              onPressed: widget.onEdit,
            ),
          ],
        ),
        const SizedBox(height: kPaddingS),
        Wrap(
          spacing: kPaddingS,
          runSpacing: kPaddingS,
          children: [
            Pill(text: licenceName(answers.licence, texts)),
            Pill(
              text: formatPowerRange(answers.minPowerKw, answers.maxPowerKw),
            ),
            Pill(text: '${answers.heightCm} cm'),
            for (final style in answers.styles)
              Pill(text: styleName(style, texts)),
            Pill(text: formatEuros(answers.budgetEur, texts)),
            if (answers.condition != BikeCondition.both)
              Pill(text: conditionName(answers.condition, texts)),
          ],
        ),
        const SizedBox(height: kPaddingM),
        if (matches.isEmpty) EmptyText(text: texts.noResults),
        for (final match in matches) ...[
          MatchCard(
            match: match,
            isBest: match == matches.first,
            onTap: () => _openMatch(match),
          ),
          const SizedBox(height: kPaddingS),
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return StreamBuilder<List<Bike>>(
      stream: _catalogStream,
      builder: (context, snapshot) {
        final bikes = snapshot.data;
        if (snapshot.hasError) return EmptyText(text: texts.catalogError);
        if (bikes == null) {
          return const Center(child: CircularProgressIndicator());
        }
        return _buildResults(findBikes(bikes, widget.answers));
      },
    );
  }
}

import 'package:dto/dto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/models/mileage_stats.dart';
import 'package:revready_app/screens/update_mileage_screen.dart';
import 'package:revready_app/services/mileage_service.dart';
import 'package:revready_app/styles/maintenance_labels.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_card.dart';
import 'package:revready_app/widgets/app_screen.dart';
import 'package:revready_app/widgets/back_header.dart';
import 'package:revready_app/widgets/confirm_dialog.dart';
import 'package:revready_app/widgets/empty_text.dart';
import 'package:revready_app/widgets/line_chart.dart';
import 'package:revready_app/widgets/mileage_chart.dart';
import 'package:revready_app/widgets/reading_row.dart';
import 'package:revready_app/widgets/relief_button.dart';
import 'package:revready_app/widgets/stat_card.dart';
import 'package:revready_app/widgets/stat_row.dart';

class MileageScreen extends StatefulWidget {
  const MileageScreen({super.key, required this.userBike});

  final UserBike userBike;

  @override
  State<MileageScreen> createState() => _MileageScreenState();
}

class _MileageScreenState extends State<MileageScreen> {
  late final Stream<List<MileageReading>> _readingsStream;

  @override
  void initState() {
    super.initState();
    _readingsStream = MileageService(widget.userBike.id).readings;
  }

  void _openUpdate(List<MileageReading> readings) {
    final userBike = widget.userBike;
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => UpdateMileageScreen(
          userBikeId: userBike.id,
          currentKm: readings.isEmpty
              ? userBike.mileageKm
              : readings.first.mileageKm,
        ),
      ),
    );
  }

  Future<void> _deleteLatest(List<MileageReading> readings) async {
    final texts = AppLocalizations.of(context)!;
    final isConfirmed = await showDialog<bool>(
      context: context,
      builder: (context) => ConfirmDialog(
        title: texts.deleteReadingQuestion,
        text: texts.deleteReadingText,
        confirmLabel: texts.deleteLabel,
      ),
    );
    if (isConfirmed != true || !mounted) return;

    final messenger = ScaffoldMessenger.of(context);
    try {
      await MileageService(widget.userBike.id)
          .deleteReading(readings[0], readings[1]);
    } on Exception {
      messenger.showSnackBar(SnackBar(content: Text(texts.saveError)));
    }
  }

  List<Widget> _buildHistory(List<MileageReading> readings) {
    final texts = AppLocalizations.of(context)!;
    final year = DateTime.now().year;

    return [
      MileageChart(readings: readings),
      const SizedBox(height: kPaddingS),
      LineChart(
        title: texts.totalMileage,
        points: totalPoints(readings, widget.userBike.year),
      ),
      const SizedBox(height: kPaddingS),
      StatRow(
        left: StatCard(
          value: formatKm(kmInYear(readings, year), texts),
          label: texts.inYear('$year'),
        ),
        right: StatCard(
          value: formatKm(averageKmPerMonth(readings), texts),
          label: texts.averagePerMonth,
        ),
      ),
      const SizedBox(height: kPaddingS),
      AppCard(
        child: Column(
          children: [
            for (final reading in readings)
              ReadingRow(
                reading: reading,
                // Only the latest one, to fix a mistake
                onDelete: reading == readings.first && readings.length > 1
                    ? () => _deleteLatest(readings)
                    : null,
              ),
          ],
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return AppScreen(
      child: StreamBuilder<List<MileageReading>>(
        stream: _readingsStream,
        builder: (context, snapshot) {
          final readings = snapshot.data;

          return Column(
            children: [
              BackHeader(title: texts.mileageTitle),
              Expanded(
                child: snapshot.hasError
                    ? EmptyText(text: texts.mileageError)
                    : readings == null
                    ? const Center(child: CircularProgressIndicator())
                    : readings.isEmpty
                    ? EmptyText(text: texts.mileageEmpty)
                    : ListView(
                        padding: const EdgeInsets.symmetric(
                          horizontal: kPaddingL,
                        ),
                        children: [
                          Text(
                            formatKm(readings.first.mileageKm, texts),
                            style: kYearSelected,
                            textAlign: TextAlign.center,
                          ),
                          Text(
                            texts.updatedOn(
                              formatDate(readings.first.date, texts),
                            ),
                            style: kCardSubtitle,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: kPaddingM),
                          ..._buildHistory(readings),
                        ],
                      ),
              ),
              Padding(
                padding: const EdgeInsets.all(kPaddingL),
                child: ReliefButton(
                  label: texts.updateButton,
                  onPressed: readings == null
                      ? null
                      : () => _openUpdate(readings),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

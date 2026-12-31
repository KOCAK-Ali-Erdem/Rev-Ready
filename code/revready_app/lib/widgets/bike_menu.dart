import 'package:dto/dto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/services/garage_service.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/confirm_dialog.dart';

class BikeMenu extends StatelessWidget {
  const BikeMenu({super.key, required this.userBike});

  final UserBike userBike;

  Future<void> _delete(BuildContext context) async {
    final texts = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);

    final isConfirmed = await showDialog<bool>(
      context: context,
      builder: (context) => ConfirmDialog(
        title: texts.deleteBikeQuestion,
        text: texts.deleteBikeText,
        confirmLabel: texts.deleteLabel,
      ),
    );
    if (isConfirmed != true) return;

    try {
      await GarageService().deleteBike(userBike);
    } on Exception {
      messenger.showSnackBar(SnackBar(content: Text(texts.deleteBikeError)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return PopupMenuButton<void>(
      icon: const Icon(Icons.more_vert, color: kText),
      tooltip: texts.optionsLabel,
      color: kNavBar,
      itemBuilder: (menuContext) => [
        PopupMenuItem<void>(
          onTap: () => _delete(context),
          child: Text(texts.deleteBike, style: kTileUnit),
        ),
      ],
    );
  }
}

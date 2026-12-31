import 'package:dto/dto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/bike_card.dart';
import 'package:revready_app/services/auth_service.dart';
import 'package:revready_app/screens/add_bike_screen.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  late final Stream<List<Bike>> _bikesStream;

  @override
  void initState() {
    super.initState();
    _bikesStream = FirestoreODM(appSchema).bikes.stream;
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(
        title: Text(texts.catalogTitle),
        backgroundColor: kBackground,
        foregroundColor: kText,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: texts.logout,
            onPressed: () => AuthService().signOut(),
          ),
        ],
      ),
      body: SafeArea(
        child: StreamBuilder<List<Bike>>(
          stream: _bikesStream,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(
                child: Text(texts.catalogError, style: kCardSubtitle),
              );
            }
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final bikes = snapshot.data!;
            if (bikes.isEmpty) {
              return Center(
                child: Text(texts.catalogEmpty, style: kCardSubtitle),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(kPaddingM),
              itemCount: bikes.length,
              itemBuilder: (context, index) {
                final bike = bikes[index];
                return GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (context) => AddBikeScreen(bike: bike),
                    ),
                  ),
                  child: BikeCard(bike: bike),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

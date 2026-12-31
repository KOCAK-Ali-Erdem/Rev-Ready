import 'package:dto/dto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/screens/catalog_screen.dart';
import 'package:revready_app/services/auth_service.dart';
import 'package:revready_app/services/garage_service.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/user_bike_card.dart';

class GarageScreen extends StatefulWidget {
  const GarageScreen({super.key});

  @override
  State<GarageScreen> createState() => _GarageScreenState();
}

class _GarageScreenState extends State<GarageScreen> {
  late final Stream<List<UserBike>> _userBikesStream;

  @override
  void initState() {
    super.initState();
    _userBikesStream = GarageService().myBikes;
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(
        title: Text(texts.garageTitle),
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
      floatingActionButton: FloatingActionButton(
        backgroundColor: kPrimary,
        foregroundColor: kText,
        tooltip: texts.addBikeTitle,
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute<void>(
            builder: (context) => const CatalogScreen(),
          ),
        ),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: StreamBuilder<List<UserBike>>(
          stream: _userBikesStream,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(
                child: Text(texts.garageError, style: kCardSubtitle),
              );
            }
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final userBikes = snapshot.data!;
            if (userBikes.isEmpty) {
              return Center(
                child: Text(texts.garageEmpty, style: kCardSubtitle),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(kPaddingM),
              itemCount: userBikes.length,
              itemBuilder: (context, index) {
                return UserBikeCard(userBike: userBikes[index]);
              },
            );
          },
        ),
      ),
    );
  }
}
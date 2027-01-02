import 'package:dto/dto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/screens/add_bike_screen.dart';
import 'package:revready_app/services/garage_service.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/another_bike.dart';
import 'package:revready_app/widgets/bike_overview.dart';
import 'package:revready_app/widgets/empty_garage.dart';
import 'package:revready_app/widgets/logo_header.dart';
import 'package:revready_app/widgets/page_dots.dart';

class GarageScreen extends StatefulWidget {
  const GarageScreen({super.key, required this.onFindBike});

  final VoidCallback onFindBike;

  @override
  State<GarageScreen> createState() => _GarageScreenState();
}

class _GarageScreenState extends State<GarageScreen> {
  late final Stream<List<UserBike>> _userBikesStream;
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _userBikesStream = GarageService().myBikes;
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // The new bike is the last one, so its page is the current bike count
  Future<void> _openAddBike(int bikeCount) async {
    final isAdded = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (context) => const AddBikeScreen()),
    );
    if (isAdded == true && _pageController.hasClients) {
      _pageController.jumpToPage(bikeCount);
    }
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return StreamBuilder<List<UserBike>>(
      stream: _userBikesStream,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text(texts.garageError, style: kCardSubtitle));
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final userBikes = snapshot.data!;
        if (userBikes.isEmpty) {
          return EmptyGarage(
            onAddBike: () => _openAddBike(userBikes.length),
            onFindBike: widget.onFindBike,
          );
        }

        return Column(
          children: [
            LogoHeader(
              children: [
                PageDots(count: userBikes.length + 1, current: _currentPage),
                IconButton(
                  icon: const Icon(Icons.add, color: kText, size: kIconSize),
                  tooltip: texts.addBikeTitle,
                  onPressed: () => _openAddBike(userBikes.length),
                ),
              ],
            ),
            Expanded(
              // Swipe between bikes
              child: PageView.builder(
                controller: _pageController,
                itemCount: userBikes.length + 1,
                onPageChanged: (page) => setState(() => _currentPage = page),
                itemBuilder: (context, index) {
                  if (index == userBikes.length) {
                    return AnotherBike(
                      onAddBike: () => _openAddBike(userBikes.length),
                      onFindBike: widget.onFindBike,
                    );
                  }
                  final userBike = userBikes[index];
                  return BikeOverview(
                    key: ValueKey(userBike.id), // one state per bike
                    userBike: userBike,
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

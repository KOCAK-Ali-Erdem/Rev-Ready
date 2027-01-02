import 'package:dto/dto.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/screens/settings_screen.dart';
import 'package:revready_app/services/auth_service.dart';
import 'package:revready_app/services/favorite_service.dart';
import 'package:revready_app/services/garage_service.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/avatar.dart';
import 'package:revready_app/widgets/logo_header.dart';
import 'package:revready_app/widgets/profile_tile.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final Stream<User?> _userStream;
  late final Stream<List<UserBike>> _bikesStream;
  late final Stream<List<Favorite>> _favoritesStream;

  @override
  void initState() {
    super.initState();
    _userStream = AuthService().userChanges;
    _bikesStream = GarageService().myBikes;
    _favoritesStream = FavoriteService().favorites;
  }

  void _openSettings() {
    Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (context) => const SettingsScreen()),
    );
  }

  Widget _buildUser(User? user) {
    final email = user?.email ?? '';
    final name = user?.displayName ?? email;

    return Column(
      children: [
        Avatar(name: name),
        const SizedBox(height: kPaddingS),
        Text(name, style: kScreenTitle, textAlign: TextAlign.center),
        if (name != email)
          Text(email, style: kCardSubtitle, textAlign: TextAlign.center),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return Column(
      children: [
        LogoHeader(
          children: [
            IconButton(
              icon: const Icon(Icons.settings, color: kText, size: kIconSize),
              tooltip: texts.settingsTitle,
              onPressed: _openSettings,
            ),
          ],
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: kPaddingL),
            children: [
              StreamBuilder<User?>(
                stream: _userStream,
                builder: (context, snapshot) => _buildUser(snapshot.data),
              ),
              const SizedBox(height: kPaddingL),
              Row(
                spacing: kPaddingS,
                children: [
                  Expanded(
                    child: StreamBuilder<List<UserBike>>(
                      stream: _bikesStream,
                      builder: (context, snapshot) => ProfileTile(
                        number: snapshot.data?.length,
                        label: texts.garageCount(snapshot.data?.length ?? 0),
                      ),
                    ),
                  ),
                  Expanded(
                    child: StreamBuilder<List<Favorite>>(
                      stream: _favoritesStream,
                      builder: (context, snapshot) => ProfileTile(
                        number: snapshot.data?.length,
                        label: texts.favoriteCount(snapshot.data?.length ?? 0),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/services/auth_service.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/logo_header.dart';
import 'package:revready_app/widgets/relief_button.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final Stream<User?> _userStream;

  @override
  void initState() {
    super.initState();
    _userStream = AuthService().userChanges;
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return Column(
      children: [
        const LogoHeader(),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(kPaddingL),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                StreamBuilder<User?>(
                  stream: _userStream,
                  builder: (context, snapshot) {
                    final user = snapshot.data;
                    return Text(
                      user?.displayName ?? user?.email ?? '',
                      style: kScreenTitle,
                      textAlign: TextAlign.center,
                    );
                  },
                ),
                const SizedBox(height: kPaddingL),
                ReliefButton(
                  label: texts.logout,
                  isPrimary: false,
                  onPressed: () => AuthService().signOut(),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

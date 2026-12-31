import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/widgets/login_form.dart';
import 'package:revready_app/services/auth_service.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  Future<void> _signInWithGoogle(BuildContext context) async {
    try {
      await AuthService().signInWithGoogle();
    } on Exception {
      if (!context.mounted) return;
      final texts = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(texts.loginError)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: kBackground,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(kPaddingM),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  texts.loginTitle,
                  style: kCardTitle,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: kPaddingM),
                const LoginForm(),
                const SizedBox(height: kPaddingM),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: kPrimary,
                    foregroundColor: kText,
                  ),
                  onPressed: () => _signInWithGoogle(context),
                  child: Text(texts.loginGoogle),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
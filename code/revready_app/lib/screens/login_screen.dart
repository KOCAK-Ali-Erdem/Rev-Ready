import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/services/auth_service.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_logo.dart';
import 'package:revready_app/widgets/app_screen.dart';
import 'package:revready_app/widgets/login_form.dart';
import 'package:revready_app/widgets/relief_button.dart';

// Login and register
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isNewAccount = false;

  Future<void> _signInWithGoogle() async {
    try {
      await AuthService().signInWithGoogle();
    } on Exception {
      if (!mounted) return;
      final texts = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(texts.loginError)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return AppScreen(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(kPaddingL),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const AppLogo(height: kBigLogoHeight),
              const SizedBox(height: kPaddingL),
              Text(
                _isNewAccount ? texts.registerTitle : texts.loginTitle,
                style: kScreenTitle,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: kPaddingS),
              Text(
                texts.loginSubtitle,
                style: kBodyText,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: kPaddingL),
              LoginForm(isNewAccount: _isNewAccount),
              const SizedBox(height: kPaddingM),
              Text(
                texts.orLabel,
                style: kCardSubtitle,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: kPaddingM),
              ReliefButton(
                label: texts.loginGoogle,
                isPrimary: false,
                imagePath: 'assets/images/google.png',
                onPressed: _signInWithGoogle,
              ),
              const SizedBox(height: kPaddingM),
              TextButton(
                onPressed: () => setState(() => _isNewAccount = !_isNewAccount),
                child: _isNewAccount
                    ? Text(texts.goToLogin)
                    : Text(texts.goToRegister),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

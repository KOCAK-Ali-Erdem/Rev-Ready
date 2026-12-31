import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/services/auth_service.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/validators/validators.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit({required bool isNewAccount}) async {
    if (!_formKey.currentState!.validate()) return;

    final email = _emailController.text.trim();
    final password = _passwordController.text;

    try {
      if (isNewAccount) {
        await AuthService().register(email, password);
      } else {
        await AuthService().signIn(email, password);
      }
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

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _emailController,
            style: kFieldText,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(labelText: texts.emailLabel),
            validator: (value) => validateEmail(value, texts),
          ),
          const SizedBox(height: kPaddingM),
          TextFormField(
            controller: _passwordController,
            style: kFieldText,
            obscureText: true,
            decoration: InputDecoration(labelText: texts.passwordLabel),
            validator: (value) => validatePassword(value, texts),
          ),
          const SizedBox(height: kPaddingM),
          FilledButton(
            onPressed: () => _submit(isNewAccount: false),
            child: Text(texts.signInButton),
          ),
          TextButton(
            onPressed: () => _submit(isNewAccount: true),
            child: Text(texts.registerButton),
          ),
        ],
      ),
    );
  }
}

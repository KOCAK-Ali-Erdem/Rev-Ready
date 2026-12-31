import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/services/auth_service.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/validators/validators.dart';
import 'package:revready_app/widgets/relief_button.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key, required this.isNewAccount});

  final bool isNewAccount;

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _nicknameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _nicknameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final nickname = _nicknameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    // Avoid double submit
    setState(() => _isLoading = true);
    try {
      if (widget.isNewAccount) {
        await AuthService().register(nickname, email, password);
      } else {
        await AuthService().signIn(email, password);
      }
    } on Exception {
      if (!mounted) return;
      final texts = AppLocalizations.of(context)!;
      final message = widget.isNewAccount
          ? texts.registerError
          : texts.loginError;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
    }
    if (mounted) setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (widget.isNewAccount) ...[
            TextFormField(
              controller: _nicknameController,
              style: kFieldText,
              maxLength: kMaxNicknameLength,
              decoration: InputDecoration(
                labelText: texts.nicknameLabel,
                counterText: '',
              ),
              validator: (value) => validateNickname(value, texts),
            ),
            const SizedBox(height: kPaddingM),
          ],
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
          const SizedBox(height: kPaddingL),
          ReliefButton(
            label: widget.isNewAccount
                ? texts.registerButton
                : texts.signInButton,
            onPressed: _isLoading ? null : _submit,
          ),
        ],
      ),
    );
  }
}

import 'package:revready_app/l10n/app_localizations.dart';

const int kMinPasswordLength = 8;

const int kMaxNicknameLength = 20;

String? validateNickname(String? value, AppLocalizations texts) {
  final nickname = value?.trim() ?? '';
  if (nickname.isEmpty) {
    return texts.nicknameRequired;
  }
  return null;
}

String? validateEmail(String? value, AppLocalizations texts) {
  final email = value?.trim() ?? '';
  if (!email.contains('@') || !email.contains('.')) {
    return texts.emailInvalid;
  }
  return null;
}

String? validatePassword(String? value, AppLocalizations texts) {
  final password = value ?? '';
  if(password.length < kMinPasswordLength) {
    return texts.passwordTooShort;
  }
  return null;
}

const int kMinBikeYear = 1950;

String? validateYear(String? value, AppLocalizations texts) {
  final year = int.tryParse(value ?? '');
  if (year == null || year < kMinBikeYear || year > DateTime.now().year) {
    return texts.yearInvalid;
  }
  return null;
}

String? validateMileage(String? value, AppLocalizations texts) {
  final mileage = int.tryParse(value ?? '');
  if (mileage == null || mileage < 0) {
    return texts.mileageInvalid;
  }
  return null;
}
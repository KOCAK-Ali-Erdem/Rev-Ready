import 'package:revready_app/l10n/app_localizations.dart';

const int kMinPasswordLength = 8;

const int kMaxNicknameLength = 20;

const int kMaxDescriptionLength = 100;

const int kMinInseam = 50;
const int kMaxInseam = 110;

String? validateNickname(String? value, AppLocalizations texts) {
  final nickname = value?.trim() ?? '';
  if (nickname.isEmpty) {
    return texts.nicknameRequired;
  }
  return null;
}

String? validateMileage(String? value, int maxKm, AppLocalizations texts) {
  final mileage = int.tryParse(value ?? '');
  if (mileage == null) {
    return texts.mileageRequired;
  }
  if (mileage > maxKm) {
    return texts.mileageTooHigh;
  }
  return null;
}

// Empty is allowed
bool isInseamValid(String value) {
  if (value.isEmpty) return true;
  final inseam = int.tryParse(value);
  return inseam != null && inseam >= kMinInseam && inseam <= kMaxInseam;
}

String? validateInseam(String? value, AppLocalizations texts) {
  return isInseamValid(value ?? '') ? null : texts.inseamError;
}

String? validateDescription(String? value, AppLocalizations texts) {
  final description = value?.trim() ?? '';
  if (description.isEmpty) {
    return texts.descriptionRequired;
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
  if (password.length < kMinPasswordLength) {
    return texts.passwordTooShort;
  }
  return null;
}

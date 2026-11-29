import '../constants/regex_patterns.dart';
import 'phone_validator.dart';
import 'aadhaar_validator.dart';
import 'pan_validator.dart';
import 'dl_validator.dart';
import 'email_validator.dart';
import 'pincode_validator.dart';

class FormValidators {
  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter a name.';
    }
    
    if (value.trim().length < 2) {
      return 'Name is too short. Please enter at least 2 characters.';
    }
    
    if (value.trim().length > 100) {
      return 'Name is too long. Please keep it under 100 characters.';
    }

    if (!RegExp(RegexPatterns.name, unicode: true).hasMatch(value.trim())) {
      return 'Please enter a valid name using only letters and spaces.';
    }
    return null;
  }

  static String? validateAmount(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter an amount.';
    }
    
    if (!RegExp(RegexPatterns.amount).hasMatch(value.trim())) {
      return 'Please enter a valid amount (e.g., 500 or 500.50).';
    }
    return null;
  }

  static String? validatePhone(String? value) {
    final baseErr = PhoneValidator.validate(value);
    if (baseErr != null) return baseErr;
    final digits = (value ?? '').replaceAll(RegExp(r'\D'), '');
    final ten = digits.length >= 10 ? digits.substring(digits.length - 10) : digits;
    if (isRepeatedDigits(ten)) {
      return 'Please enter a real mobile number (repeated digits are not allowed).';
    }
    return null;
  }

  static String? validateEmergencyPhone(String? value, {String? primaryPhone}) {
    final err = validatePhone(value);
    if (err != null) return err;
    final emerDigits = (value ?? '').replaceAll(RegExp(r'\D'), '');
    final priDigits = (primaryPhone ?? '').replaceAll(RegExp(r'\D'), '');
    final emer10 = emerDigits.length >= 10 ? emerDigits.substring(emerDigits.length - 10) : emerDigits;
    final pri10 = priDigits.length >= 10 ? priDigits.substring(priDigits.length - 10) : priDigits;
    if (emer10.isNotEmpty && pri10.isNotEmpty && emer10 == pri10) {
      return 'Emergency contact must be different from the student\'s own mobile number.';
    }
    return null;
  }

  static String? validateDob(DateTime? dob) {
    if (dob == null) return null;
    final now = DateTime.now();
    if (dob.isAfter(now)) {
      return 'Date of birth cannot be in the future.';
    }
    int age = now.year - dob.year;
    if (now.month < dob.month || (now.month == dob.month && now.day < dob.day)) {
      age--;
    }
    if (age < 10) return 'Student age must be at least 10 years.';
    if (age > 90) return 'Please enter a valid date of birth.';
    return null;
  }

  static bool isRepeatedDigits(String digits) {
    if (digits.length < 4) return false;
    return digits.split('').toSet().length == 1;
  }

  static String? suggestEmailCorrection(String? email) {
    final clean = (email ?? '').trim().toLowerCase();
    final atIdx = clean.indexOf('@');
    if (atIdx <= 0 || atIdx == clean.length - 1) return null;
    final local = clean.substring(0, atIdx);
    final domain = clean.substring(atIdx + 1);
    const typos = {
      'gmial.com': 'gmail.com',
      'gamil.com': 'gmail.com',
      'gmal.com': 'gmail.com',
      'gnail.com': 'gmail.com',
      'gmail.co': 'gmail.com',
      'yaho.com': 'yahoo.com',
      'yahoo.co': 'yahoo.com',
      'outlok.com': 'outlook.com',
      'hotmial.com': 'hotmail.com',
    };
    final fixed = typos[domain];
    return fixed != null ? '$local@$fixed' : null;
  }

  static String? validateAadhaar(String? value) => AadhaarValidator.validate(value);
  static String? validatePan(String? value) => PanValidator.validate(value);
  static String? validateDrivingLicence(String? value) => DlValidator.validate(value);
  static String? validateEmail(String? value) => EmailValidator.validate(value);
  static String? validatePincode(String? value) {
    final err = PincodeValidator.validate(value);
    if (err != null) return err;
    final digits = (value ?? '').trim();
    if (digits.startsWith('0') || isRepeatedDigits(digits)) {
      return 'Please enter a valid 6-digit Indian PIN code.';
    }
    return null;
  }
}

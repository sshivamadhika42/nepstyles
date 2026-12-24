extension FormValidatorExtension on String {
  RegExp get emailRegExp => RegExp(r'^[\w.+-]+@([\w-]+\.)+[\w-]{2,}$');

  RegExp get passwordRegExp => RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).+$');

  String? validateFullName() {
    if (trim().isEmpty) {
      return 'Enter your full name';
    }

    if (trim().length < 2) {
      return 'Name must be at least 2 characters';
    }

    return null;
  }

  String? validateEmail() {
    if (trim().isEmpty) {
      return 'Enter your email';
    }

    if (!emailRegExp.hasMatch(trim())) {
      return 'Enter a valid email';
    }

    return null;
  }

  String? validateMobileNumber() {
    if (trim().isEmpty) {
      return 'Enter mobile number';
    }

    if (!RegExp(r'^[0-9]{10}$').hasMatch(trim())) {
      return 'Enter a valid 10-digit mobile number';
    }

    return null;
  }

  String? validateOtp() {
    if (trim().isEmpty) {
      return 'Enter OTP';
    }

    if (!RegExp(r'^[0-9]{6}$').hasMatch(trim())) {
      return 'Enter a valid 6-digit OTP';
    }

    return null;
  }

  String? validatePassword() {
    if (isEmpty) {
      return 'Enter your password';
    }

    if (length < 8) {
      return 'Password must be at least 8 characters';
    }

    // if (!passwordRegExp.hasMatch(this)) {
    //   return 'Password must contain uppercase, lowercase, and number';
    // }

    return null;
  }

  String? validateGender() {
    if (trim().isEmpty) {
      return 'Select your gender';
    }

    return null;
  }

  String? validateConfirmPassword(String password) {
    if (isEmpty) {
      return 'Confirm your password';
    }

    if (this != password) {
      return 'Passwords do not match';
    }

    return null;
  }

  String? validateDateOfBirth() {
    if (trim().isEmpty) {
      return 'Select your date of birth';
    }

    final parts = trim().split('/');

    if (parts.length != 3) {
      return 'Select a valid date';
    }

    final day = int.tryParse(parts[0]);
    final month = int.tryParse(parts[1]);
    final year = int.tryParse(parts[2]);

    if (day == null || month == null || year == null) {
      return 'Select a valid date';
    }

    if (year < 1 || month < 1 || month > 12 || day < 1 || day > 31) {
      return 'Select a valid date';
    }

    final date = DateTime(year, month, day);

    if (date.year != year || date.month != month || date.day != day) {
      return 'Select a valid date';
    }

    if (!date.isBefore(DateTime.now())) {
      return 'Date of birth must be before today';
    }

    return null;
  }

  // String? validateTimeOfBirth() {
  //   if (trim().isEmpty) {
  //     return 'Select your time of birth';
  //   }

  //   final match = RegExp(
  //     r'^(\d{1,2}):(\d{2})\s*(AM|PM)$',
  //     caseSensitive: false,
  //   ).firstMatch(trim());

  //   if (match == null) {
  //     return 'Select a valid time';
  //   }

  //   final hour = int.parse(match.group(1)!);
  //   final minute = int.parse(match.group(2)!);

  //   if (hour < 1 || hour > 12 || minute < 0 || minute > 59) {
  //     return 'Select a valid time';
  //   }

  //   return null;
  // }

  String? validateTimeOfBirth() {
    final value = trim();

    if (value.isEmpty) {
      return 'Select your time of birth';
    }

    // 24-hour format: 20:14
    final match24 = RegExp(r'^(\d{1,2}):(\d{2})$').firstMatch(value);

    if (match24 != null) {
      final hour = int.parse(match24.group(1)!);
      final minute = int.parse(match24.group(2)!);

      if (hour < 0 || hour > 23 || minute < 0 || minute > 59) {
        return 'Select a valid time';
      }

      return null;
    }

    // 12-hour format: 8:14 PM
    final match12 = RegExp(
      r'^(\d{1,2}):(\d{2})\s*(AM|PM)$',
      caseSensitive: false,
    ).firstMatch(value);

    if (match12 != null) {
      final hour = int.parse(match12.group(1)!);
      final minute = int.parse(match12.group(2)!);

      if (hour < 1 || hour > 12 || minute < 0 || minute > 59) {
        return 'Select a valid time';
      }

      return null;
    }

    return 'Select a valid time';
  }

  String? validateBirthPlace() {
    if (trim().isEmpty) {
      return 'Select your birth place';
    }

    return null;
  }

  String? validateLatitude() {
    if (trim().isEmpty) {
      return 'Enter latitude';
    }

    final value = double.tryParse(trim());

    if (value == null || !value.isFinite) {
      return 'Enter a valid latitude';
    }

    if (value < -90 || value > 90) {
      return 'Latitude must be between -90 and 90';
    }

    return null;
  }

  String? validateLongitude() {
    if (trim().isEmpty) {
      return 'Enter longitude';
    }

    final value = double.tryParse(trim());

    if (value == null || !value.isFinite) {
      return 'Enter a valid longitude';
    }

    if (value < -180 || value > 180) {
      return 'Longitude must be between -180 and 180';
    }

    return null;
  }

  String? validateTimezone() {
    if (trim().isEmpty) {
      return 'Select your timezone';
    }

    return null;
  }
}

class Validators {
  static String? email(String? value) {
    if (value == null || value.isEmpty) {
      return "Email required";
    }

    final regex = RegExp(r'^[^@]+@[^@]+\.[^@]+');

    if (!regex.hasMatch(value)) {
      return "Enter valid email";
    }

    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return "Password required";
    }

    if (value.length < 8) {
      return "Minimum 8 characters";
    }

    if (value.length > 20) {
      return "Maximum 20 characters";
    }

    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return "Add uppercase letter";
    }

    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return "Add lowercase letter";
    }

    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return "Add one number";
    }

    return null;
  }

  static String? confirm(String? value, String password) {
    if (value != password) {
      return "Passwords don't match";
    }

    return null;
  }
}

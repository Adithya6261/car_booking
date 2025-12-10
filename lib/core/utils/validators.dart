  class Validators {
  /// Ensures a field is not empty
  static String? required(String? value, {String fieldName = "This field"}) {
    if (value == null || value.trim().isEmpty) {
      return "$fieldName is required";
    }
    return null;
  }

  /// Simple email validation
  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Email is required";
    }
    final regex = RegExp(r"^[\w\.-]+@[\w\.-]+\.\w+$");
    if (!regex.hasMatch(value.trim())) {
      return "Enter a valid email";
    }
    return null;
  }

  /// Validates a name field
  static String? name(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Name is required";
    }
    if (value.trim().length < 3) {
      return "Name must be at least 3 characters";
    }
    return null;
  }

  /// Validates date selection
  static String? date(DateTime? value) {
    if (value == null) return "Date is required";
    return null;
  }

  /// Validates time selection
  static String? time(dynamic value) {
    if (value == null) return "Time is required";
    return null;
  }
}

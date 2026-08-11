/// Form-field validators used across the app.
class Validators {
  Validators._();

  static String? required(String? value, [String fieldName = 'This field']) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  static String? maxLength(String? value, int max, [String fieldName = 'This field']) {
    if (value != null && value.length > max) {
      return '$fieldName must be at most $max characters';
    }
    return null;
  }

  static String? positiveInteger(String? value, [String fieldName = 'This field']) {
    if (value == null || value.trim().isEmpty) return null; // optional
    final parsed = int.tryParse(value);
    if (parsed == null || parsed < 0) {
      return '$fieldName must be a positive number';
    }
    return null;
  }

  /// Compose multiple validators for a single field.
  static String? Function(String?) compose(List<String? Function(String?)> validators) {
    return (String? value) {
      for (final validator in validators) {
        final result = validator(value);
        if (result != null) return result;
      }
      return null;
    };
  }
}

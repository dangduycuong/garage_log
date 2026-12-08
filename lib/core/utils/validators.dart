class Validators {
  Validators._();

  static String? requiredText(
    String? value, {
    String fieldName = 'This field',
  }) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  static String? validYear(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Year is required';
    }
    final year = int.tryParse(value.trim());
    final maxYear = DateTime.now().year + 2;
    if (year == null || year < 1900 || year > maxYear) {
      return 'Enter a valid year (1900–$maxYear)';
    }
    return null;
  }

  static String? nonNegativeInt(
    String? value, {
    String fieldName = 'Value',
    bool isRequired = true,
  }) {
    if (value == null || value.trim().isEmpty) {
      return isRequired ? '$fieldName is required' : null;
    }
    final parsed = int.tryParse(value.replaceAll(',', '').trim());
    if (parsed == null || parsed < 0) {
      return 'Enter a valid non-negative number';
    }
    return null;
  }

  static String? nonNegativeDouble(
    String? value, {
    String fieldName = 'Amount',
    bool isRequired = true,
  }) {
    if (value == null || value.trim().isEmpty) {
      return isRequired ? '$fieldName is required' : null;
    }
    final parsed = double.tryParse(value.replaceAll(',', '').trim());
    if (parsed == null || parsed < 0) {
      return 'Enter a valid amount';
    }
    return null;
  }
}

class Validator {
  static String? email(String? value) {
    if (value == null || value.isEmpty) return "Email rỗng";
    if (!value.contains("@")) return "Email không hợp lệ";
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.length < 6) {
      return "Password >= 6 ký tự";
    }
    return null;
  }
}
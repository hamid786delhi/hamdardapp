class Validation {
  static bool isValidPassword(String value) {
    String pattern =
        r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$';
    RegExp regExp = RegExp(pattern);
    return !regExp.hasMatch(value);
  }

  static bool isValidPanCard(String value) {
    RegExp regex = RegExp("[A-Z]{5}[0-9]{4}[A-Z]{1}");
    if (regex.hasMatch(value)) {
      return true;
    }else{
      return false;
    }
  }

  static bool isValidIfscCode(String value) {
    RegExp regex = RegExp(r'^[A-Z]{4}0[A-Z0-9]{6}$');
    if (regex.hasMatch(value)) {
      return true;
    }else{
      return false;
    }
  }
}

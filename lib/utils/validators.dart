class Validators {
static bool hasMinLength(String s, [int min = 8]) => s.length >= min;
static bool hasUppercase(String s) => RegExp(r'[A-Z]').hasMatch(s);
static bool hasLowercase(String s) => RegExp(r'[a-z]').hasMatch(s);
static bool hasDigit(String s) => RegExp(r'\d').hasMatch(s);
static bool hasSpecial(String s) => RegExp(r'[!@#\$%\^&*(),.?":{}|<>]').hasMatch(s);
static bool isValidPassword(String s) {
return hasMinLength(s) && hasUppercase(s) && hasLowercase(s) && hasDigit(s) && hasSpecial(s);
}
}
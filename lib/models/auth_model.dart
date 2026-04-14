class LoginModel {
  String email;
  String password;

  LoginModel({
    required this.email,
    required this.password,
  });
}

class OTPModel {
  String email;
  String otp;

  OTPModel({
    required this.email,
    required this.otp,
  });
}

class ResetPasswordModel {
  String email;
  String newPassword;

  ResetPasswordModel({
    required this.email,
    required this.newPassword,
  });
}
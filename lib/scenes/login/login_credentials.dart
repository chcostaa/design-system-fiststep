class LoginCredentials {
  final String email;
  final String password;

  const LoginCredentials({this.email = '', this.password = ''});

  LoginCredentials copyWith({String? email, String? password}) {
    return LoginCredentials(
      email: email ?? this.email,
      password: password ?? this.password,
    );
  }
}

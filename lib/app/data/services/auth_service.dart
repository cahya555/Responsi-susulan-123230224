class AuthService {
  static bool login(
    String username,
    String password,
  ) {
    if (username == 'admin' && password == '123') {
      return true;
    }

    return false;
  }
}

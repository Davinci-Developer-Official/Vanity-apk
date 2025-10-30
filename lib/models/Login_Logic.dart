import 'dart:convert';
import 'package:http/http.dart' as http;

class LoginLogic {
  final String email;
  final String password;

  LoginLogic({required this.email, required this.password});

  Future<bool> loginUser() async {
    final url = Uri.parse("https://yourapi.com/login"); // replace with your real URL

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "email": email,
        "password": password,
      }),
    );

    if (response.statusCode == 200) {
      print("✅ Login Success: ${response.body}");
      return true;
    } else {
      print("❌ Login failed: ${response.statusCode}");
      return false;
    }
  }
}

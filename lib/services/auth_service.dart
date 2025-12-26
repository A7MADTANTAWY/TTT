import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthRepository {
  Future<void> realApiLogin({
    required String email,
    required String password,
  }) async {
    final url = Uri.parse(
      'https://e-commerce-back-codie.vercel.app/api/v1/auth/login',
    );

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}),
      );

      print(' Endpoint: $url');
      print(' Request Body: {"email": "$email", "password": "$password"}');
      print(' Status Code: ${response.statusCode}');
      print(' Response Body: ${response.body}');

      if (response.statusCode == 200) {
        print(' تم تسجيل الدخول بنجاح!');
      } else if (response.statusCode == 400 || response.statusCode == 401) {
        throw Exception(' البريد الإلكتروني أو كلمة المرور غير صحيحة.');
      } else {
        throw Exception(' خطأ غير متوقع: ${response.statusCode}');
      }
    } catch (e) {
      print(' حدث خطأ أثناء محاولة تسجيل الدخول: $e');
      rethrow;
    }
  }

  Future<void> signupco({
    required String name,
    required String email,
    required String password,
    required String passwordcon,
  }) async {
    final url = Uri.parse(
      'https://e-commerce-back-codie.vercel.app/api/v1/auth/signup',
    );

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': name,
          'email': email,
          'password': password,
          'passwordConfirmation': passwordcon,
        }),
      );

      print(' Endpoint: $url');
      print(
        ' Request Body: {"name": "$name", "email": "$email", "password": "$password", "password": "$passwordcon"}',
      );
      print(' Status Code: ${response.statusCode}');
      print(' Response Body: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        print(' تم إنشاء الحساب بنجاح!');
      } else if (response.statusCode == 400) {
        throw Exception(
          ' البيانات المدخلة غير صالحة أو المستخدم موجود مسبقًا.',
        );
      } else {
        throw Exception(' خطأ غير متوقع: ${response.statusCode}');
      }
    } catch (e) {
      print(' حدث خطأ أثناء إنشاء الحساب: $e');
      rethrow;
    }
  }
}

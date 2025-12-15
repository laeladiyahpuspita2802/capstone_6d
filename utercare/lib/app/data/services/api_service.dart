import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:utercare/app/data/models/UserActivityItem.dart';
import 'package:utercare/app/data/models/history_model.dart';

class ApiService extends GetxService {
  static const String baseUrl = 'https://communal-snail-main.ngrok-free.app';

  // Endpoints
  static const String loginEndpoint = '/login';
  static const String registerEndpoint = '/register';
  static const String verifyEmailEndpoint = '/verify-email';
  static const String forgotPasswordEndpoint = '/forgot-password';
  static const String resetPasswordEndpoint = '/reset-password';
  static const String verifyOtpEndpoint = '/verify-otp';
  static const String googleLoginEndpoint = '/login/google';
  static const String articlesEndpoint = '/articles';
  static const String latihanEndpoint = '/latihan';
  static const String profileEndpoint = '/api/profile';
  static const String updateProfileEndpoint = '/api/profile/update';
  static const String deleteProfileEndpoint = '/api/profile/delete';
  static const String gerakanEndpoint = '/gerakan'; // ✅ Sesuai Flask route

  Map<String, String> get _headers => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };

  Map<String, String> _headersWithAuth(String token) => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      };

  // Articles
  Future<List<Map<String, dynamic>>> getArticles() async {
    final response = await http.get(
      Uri.parse('$baseUrl$articlesEndpoint'),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body)['data'];
      return List<Map<String, dynamic>>.from(data);
    } else {
      throw Exception('Gagal mengambil artikel: ${response.body}');
    }
  }

  Future<List<Map<String, dynamic>>> getlatihan() async {
    final response = await http.get(
      Uri.parse('$baseUrl$latihanEndpoint'),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body)['data'];
      return List<Map<String, dynamic>>.from(data);
    } else {
      throw Exception('Gagal mengambil latihan: ${response.body}');
    }
  }

  // Authentication
  Future<Map<String, dynamic>> login(String username, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl$loginEndpoint'),
      headers: _headers,
      body: jsonEncode({'username': username, 'password': password}),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Login gagal: ${response.body}');
    }
  }

  Future<Map<String, dynamic>> googleLogin(String email, String idToken) async {
    final response = await http.post(
      Uri.parse('$baseUrl$googleLoginEndpoint'),
      headers: _headers,
      body: jsonEncode({'email': email, 'id_token': idToken}),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Login Google gagal: ${response.body}');
    }
  }

  Future<Map<String, dynamic>> register(
    String username,
    String email,
    String password,
    String confirmPassword,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl$registerEndpoint'),
      headers: _headers,
      body: jsonEncode({
        'username': username,
        'email': email,
        'password': password,
        'confirm_password': confirmPassword,
      }),
    );

    if (response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Registrasi gagal: ${response.body}');
    }
  }

  Future<Map<String, dynamic>> verifyEmail(String email, String otp) async {
    final response = await http.post(
      Uri.parse('$baseUrl$verifyEmailEndpoint'),
      headers: _headers,
      body: jsonEncode({'email': email, 'otp': otp}),
    );

    return jsonDecode(response.body);
  }

  Future<Map<String, dynamic>> sendOtp(String email) async {
    final response = await http.post(
      Uri.parse('$baseUrl$forgotPasswordEndpoint'),
      headers: _headers,
      body: jsonEncode({'email': email}),
    );
    return jsonDecode(response.body);
  }

  Future<Map<String, dynamic>> verifyOtp(String email, String otp) async {
    final response = await http.post(
      Uri.parse('$baseUrl$verifyOtpEndpoint'),
      headers: _headers,
      body: jsonEncode({'email': email, 'otp': otp}),
    );
    return jsonDecode(response.body);
  }

  Future<Map<String, dynamic>> resetPassword(
    String email,
    String password,
    String confirmPassword,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl$resetPasswordEndpoint'),
      headers: _headers,
      body: jsonEncode({
        'email': email,
        'password': password,
        'confirm_password': confirmPassword,
      }),
    );
    return jsonDecode(response.body);
  }

  Future<Map<String, dynamic>> getProfile(String token) async {
    final response = await http.get(
      Uri.parse('$baseUrl$profileEndpoint'),
      headers: _headersWithAuth(token),
    );
    return _processResponse(response);
  }

  // Profile Management
  Future<Map<String, dynamic>> updateProfile({
    required String token,
    String? username,
    String? email,
  }) async {
    final body = <String, dynamic>{};
    if (username != null) body['username'] = username;
    if (email != null) body['email'] = email;

    final response = await http.put(
      Uri.parse('$baseUrl$updateProfileEndpoint'),
      headers: _headersWithAuth(token),
      body: jsonEncode(body),
    );
    return _processResponse(response);
  }

  Future<Map<String, dynamic>> deleteProfile(String token) async {
    final response = await http.delete(
      Uri.parse('$baseUrl$deleteProfileEndpoint'),
      headers: _headersWithAuth(token),
    );

    final jsonResponse = jsonDecode(response.body);
    jsonResponse['statusCode'] = response.statusCode;
    return jsonResponse;
  }

  Future<List<HistoryItem>> getHistory(String token) async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/history'),
      headers: _headersWithAuth(token),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body)['data'];
      return data.map((item) => HistoryItem.fromJson(item)).toList();
    } else {
      throw Exception('Gagal mengambil history: ${response.body}');
    }
  }

  Future<void> addHistoryToServer(String token, String label) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/history'),
      headers: {..._headersWithAuth(token), 'Content-Type': 'application/json'},
      body: jsonEncode({'label': label}),
    );

    if (response.statusCode != 201) {
      throw Exception('Gagal menambahkan history: ${response.body}');
    }
  }

  Future<void> clearHistoryFromServer(String token) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/api/history'),
      headers: _headersWithAuth(token),
    );

    if (response.statusCode != 200) {
      throw Exception('Gagal menghapus history: ${response.body}');
    }
  }

  Future<void> addUserActivity(String token, String action) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/user-activity'),
      headers: {..._headersWithAuth(token), 'Content-Type': 'application/json'},
      body: jsonEncode({'action': action}),
    );

    if (response.statusCode != 201) {
      throw Exception('Gagal mencatat aktivitas: ${response.body}');
    }
  }

  Future<List<UserActivityItem>> getUserActivities(String token) async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/user-activity'),
      headers: _headersWithAuth(token),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body)['data'];
      return data.map((item) => UserActivityItem.fromJson(item)).toList();
    } else {
      throw Exception('Gagal mengambil aktivitas: ${response.body}');
    }
  }

  Future<List<Map<String, dynamic>>> getGerakan({
    String tingkat = 'aman',
  }) async {
    final response = await http.get(
      Uri.parse('$baseUrl$gerakanEndpoint?tingkat=$tingkat'),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body)['data'];
      return List<Map<String, dynamic>>.from(data);
    } else {
      throw Exception('Gagal mengambil gerakan: ${response.body}');
    }
  }

  Future<void> submitAssesment(String token, Map<String, dynamic> data) async {
    final response = await http.post(
      Uri.parse('$baseUrl/assesment'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
      body: jsonEncode(data),
    );

    print('Status code: ${response.statusCode}');
    print('Response body: ${response.body}');

    if (response.statusCode != 201) {
      throw Exception("Gagal mengirim data assesment: ${response.body}");
    }
  }

  Future<void> clearUserActivities(String token) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/api/user-activity'),
      headers: _headersWithAuth(token),
    );

    if (response.statusCode != 200) {
      throw Exception('Gagal menghapus aktivitas: ${response.body}');
    }
  }

  // Helper for uniform response processing
  Map<String, dynamic> _processResponse(http.Response response) {
    try {
      final Map<String, dynamic> responseData = jsonDecode(response.body);
      responseData['statusCode'] = response.statusCode;
      return responseData;
    } catch (e) {
      return {
        'status': 'error',
        'message': 'Gagal memproses response: ${e.toString()}',
        'statusCode': response.statusCode,
      };
    }
  }
}

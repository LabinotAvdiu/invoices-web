import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import 'api_service.dart';

class AuthService {
  final ApiService _apiService = ApiService();
  static const String _tokenKey = 'auth_token';
  static const String _userKey = 'user_data';

  Future<Map<String, dynamic>> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String passwordConfirmation,
    String? phone,
    String? address,
    String? city,
    String? zip,
    String? country,
  }) async {
    final response = await _apiService.post(
      '/register',
      body: {
        'first_name': firstName,
        'last_name': lastName,
        'email': email,
        'password': password,
        'password_confirmation': passwordConfirmation,
        if (phone != null) 'phone': phone,
        if (address != null) 'address': address,
        if (city != null) 'city': city,
        if (zip != null) 'zip': zip,
        if (country != null) 'country': country,
      },
    );

    final token = response['token'] as String;
    final userData = response['data'] as Map<String, dynamic>;
    final user = User.fromJson(userData);

    await _saveAuthData(token, user);

    return {'token': token, 'user': user};
  }

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await _apiService.post(
      '/login',
      body: {
        'email': email,
        'password': password,
      },
    );

    final token = response['token'] as String;
    final userData = response['data'] as Map<String, dynamic>;
    final user = User.fromJson(userData);

    await _saveAuthData(token, user);

    return {'token': token, 'user': user};
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    final token = await getToken();

    if (token != null) {
      try {
        await _apiService.post('/logout', token: token);
      } catch (e) {
        // Ignore logout errors, we'll clear local data anyway
      }
    }

    await prefs.remove(_tokenKey);
    await prefs.remove(_userKey);
  }

  Future<void> _saveAuthData(String token, User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
    await prefs.setString(_userKey, user.toJson().toString());
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  Future<User?> getUser() async {
    final token = await getToken();
    if (token == null) return null;

    try {
      final response = await _apiService.get('/user', token: token);
      return User.fromJson(response);
    } catch (e) {
      return null;
    }
  }

  Future<bool> isAuthenticated() async {
    final token = await getToken();
    return token != null;
  }
}

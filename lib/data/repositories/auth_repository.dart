import 'package:shared_preferences/shared_preferences.dart';
import '../data_sources/auth_remote_data_source.dart';
import '../models/auth_response_model.dart';
import '../models/user_model.dart';

class AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final SharedPreferences _prefs;

  AuthRepository(this._remoteDataSource, this._prefs);

  // Register
  Future<AuthData> register({
    required String name,
    required String email,
    required String password,
    String? phoneNumber,
  }) async {
    try {
      final response = await _remoteDataSource.register(
        name: name,
        email: email,
        password: password,
        phoneNumber: phoneNumber,
      );

      if (response.success && response.data != null) {
        // Save token
        await _saveToken(response.data!.token);
        return response.data!;
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  // Login
  Future<AuthData> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _remoteDataSource.login(
        email: email,
        password: password,
      );

      if (response.success && response.data != null) {
        // Save token
        await _saveToken(response.data!.token);
        return response.data!;
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  // Get Current User
  Future<UserModel> getCurrentUser() async {
    try {
      return await _remoteDataSource.getCurrentUser();
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  // Logout
  Future<void> logout() async {
    try {
      await _prefs.remove('auth_token');
    } catch (e) {
      throw Exception('Failed to logout');
    }
  }

  // Check if user is logged in
  Future<bool> isLoggedIn() async {
    final token = _prefs.getString('auth_token');
    return token != null && token.isNotEmpty;
  }

  // Get saved token
  String? getToken() {
    return _prefs.getString('auth_token');
  }

  // Save token
  Future<void> _saveToken(String token) async {
    await _prefs.setString('auth_token', token);
  }
}
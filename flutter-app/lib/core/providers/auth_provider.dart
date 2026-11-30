import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  User? _currentUser;
  bool _isLoading = false;
  String? _errorMessage;

  User? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isStudent => _currentUser?.role == UserRole.student;
  bool get isTeacher => _currentUser?.role == UserRole.teacher;

  Future<void> initialize() async {
    _setLoading(true);
    await AuthService.initialize();
    _currentUser = AuthService.currentUser;
    _setLoading(false);
  }

  Future<bool> login(String email, String password) async {
    _setLoading(true);
    _clearError();

    final result = await AuthService.login(email, password);

    if (result.success) {
      _currentUser = result.user;
      _clearError();
    } else {
      _setError(result.message);
    }

    _setLoading(false);
    return result.success;
  }

  Future<bool> register({
    String? email,
    required String password,
    required String firstName,
    required String lastName,
    required UserRole role,
    String? studentId,
    String? teacherId,
  }) async {
    _setLoading(true);
    _clearError();

    final result = await AuthService.register(
      email: email,
      password: password,
      firstName: firstName,
      lastName: lastName,
      role: role,
      studentId: studentId,
      teacherId: teacherId,
    );

    if (result.success) {
      _currentUser = result.user;
      _clearError();
    } else {
      _setError(result.message);
    }

    _setLoading(false);
    return result.success;
  }

  Future<void> logout() async {
    _setLoading(true);
    await AuthService.logout();
    _currentUser = null;
    _clearError();
    _setLoading(false);
  }

  Future<bool> updateProfile({
    required String firstName,
    required String lastName,
    String? studentId,
    String? teacherId,
  }) async {
    _setLoading(true);
    _clearError();

    final result = await AuthService.updateProfile(
      firstName: firstName,
      lastName: lastName,
      studentId: studentId,
      teacherId: teacherId,
    );

    if (result.success) {
      _currentUser = result.user;
      _clearError();
    } else {
      _setError(result.message);
    }

    _setLoading(false);
    return result.success;
  }

  Future<bool> changePassword(String currentPassword, String newPassword) async {
    _setLoading(true);
    _clearError();

    final result = await AuthService.changePassword(currentPassword, newPassword);

    if (!result.success) {
      _setError(result.message);
    }

    _setLoading(false);
    return result.success;
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _errorMessage = error;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void clearError() {
    _clearError();
  }
}
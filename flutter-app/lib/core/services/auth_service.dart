import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/user.dart';
import '../database/database_helper.dart';

class AuthService {
  static const String _userKey = 'current_user';
  static const String _isLoggedInKey = 'is_logged_in';

  static User? _currentUser;

  static User? get currentUser => _currentUser;
  static bool get isLoggedIn => _currentUser != null;

  static Future<void> initialize() async {
    await _createTestUsers();

    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getBool(_isLoggedInKey) ?? false;

    if (isLoggedIn) {
      final userJson = prefs.getString(_userKey);
      if (userJson != null) {
        final userMap = jsonDecode(userJson);
        _currentUser = User.fromMap(userMap);
      }
    }
  }

  static Future<void> _createTestUsers() async {
    try {
      // Check if test users already exist
      final existingStudents = await DatabaseHelper.query(
        'users',
        where: 'studentId = ?',
        whereArgs: ['12345678'],
      );

      final existingTeachers = await DatabaseHelper.query(
        'users',
        where: 'teacherId = ?',
        whereArgs: ['12345'],
      );

      // Create test student if not exists
      if (existingStudents.isEmpty) {
        final studentUser = User(
          id: 'test_student_001',
          email: 'student@test.com',
          firstName: 'Test',
          lastName: 'Student',
          role: UserRole.student,
          studentId: '12345678',
          teacherId: null,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        await DatabaseHelper.insert('users', studentUser.toMap());
        await DatabaseHelper.insert('user_credentials', {
          'userId': studentUser.id,
          'passwordHash': _hashPassword('password'),
          'createdAt': DateTime.now().toIso8601String(),
        });
      }

      // Create test teacher if not exists
      if (existingTeachers.isEmpty) {
        final teacherUser = User(
          id: 'test_teacher_001',
          email: 'teacher@test.com',
          firstName: 'Test',
          lastName: 'Teacher',
          role: UserRole.teacher,
          studentId: null,
          teacherId: '12345',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        await DatabaseHelper.insert('users', teacherUser.toMap());
        await DatabaseHelper.insert('user_credentials', {
          'userId': teacherUser.id,
          'passwordHash': _hashPassword('password'),
          'createdAt': DateTime.now().toIso8601String(),
        });
      }
    } catch (e) {
      // Ignore errors during test user creation
    }
  }

  static String _hashPassword(String password) {
    final bytes = utf8.encode(password);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  static Future<AuthResult> register({
    String? email,
    required String password,
    required String firstName,
    required String lastName,
    required UserRole role,
    String? studentId,
    String? teacherId,
  }) async {
    try {
      // Check if ID already exists
      if (role == UserRole.student) {
        if (studentId == null || studentId.isEmpty) {
          return AuthResult(success: false, message: 'Student ID is required');
        }
        final existingUsers = await DatabaseHelper.query(
          'users',
          where: 'studentId = ?',
          whereArgs: [studentId],
        );
        if (existingUsers.isNotEmpty) {
          return AuthResult(success: false, message: 'Student ID already exists');
        }
      }

      if (role == UserRole.teacher) {
        if (teacherId == null || teacherId.isEmpty) {
          return AuthResult(success: false, message: 'Teacher ID is required');
        }
        final existingUsers = await DatabaseHelper.query(
          'users',
          where: 'teacherId = ?',
          whereArgs: [teacherId],
        );
        if (existingUsers.isNotEmpty) {
          return AuthResult(success: false, message: 'Teacher ID already exists');
        }
      }

      // Check if email exists (if provided)
      if (email != null && email.isNotEmpty) {
        final existingUsers = await DatabaseHelper.query(
          'users',
          where: 'email = ?',
          whereArgs: [email],
        );
        if (existingUsers.isNotEmpty) {
          return AuthResult(success: false, message: 'Email already exists');
        }
      }

      final user = User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        email: email,
        firstName: firstName,
        lastName: lastName,
        role: role,
        studentId: studentId,
        teacherId: teacherId,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await DatabaseHelper.insert('users', user.toMap());

      await DatabaseHelper.insert('user_credentials', {
        'userId': user.id,
        'passwordHash': _hashPassword(password),
        'createdAt': DateTime.now().toIso8601String(),
      });

      return AuthResult(success: true, user: user, message: 'Registration successful');
    } catch (e) {
      return AuthResult(success: false, message: 'Registration failed: ${e.toString()}');
    }
  }

  static Future<AuthResult> login(String idOrEmail, String password) async {
    try {
      List<Map<String, dynamic>> users = [];

      // Try to find user by student ID or teacher ID
      if (RegExp(r'^[0-9]+$').hasMatch(idOrEmail)) {
        // It's a numeric ID, search by studentId or teacherId
        final studentUsers = await DatabaseHelper.query(
          'users',
          where: 'studentId = ?',
          whereArgs: [idOrEmail],
        );
        if (studentUsers.isNotEmpty) {
          users = studentUsers;
        } else {
          final teacherUsers = await DatabaseHelper.query(
            'users',
            where: 'teacherId = ?',
            whereArgs: [idOrEmail],
          );
          users = teacherUsers;
        }
      } else {
        // It's an email
        users = await DatabaseHelper.query(
          'users',
          where: 'email = ?',
          whereArgs: [idOrEmail],
        );
      }

      if (users.isEmpty) {
        return AuthResult(success: false, message: 'User not found');
      }

      final user = User.fromMap(users.first);
      final passwordHash = _hashPassword(password);

      final credentials = await DatabaseHelper.query(
        'user_credentials',
        where: 'userId = ? AND passwordHash = ?',
        whereArgs: [user.id, passwordHash],
      );

      if (credentials.isEmpty) {
        return AuthResult(success: false, message: 'Invalid password');
      }

      _currentUser = user;
      await _saveUserSession(user);

      return AuthResult(success: true, user: user, message: 'Login successful');
    } catch (e) {
      return AuthResult(success: false, message: 'Login failed: ${e.toString()}');
    }
  }

  static Future<void> logout() async {
    _currentUser = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
    await prefs.setBool(_isLoggedInKey, false);
  }

  static Future<void> _saveUserSession(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userKey, jsonEncode(user.toMap()));
    await prefs.setBool(_isLoggedInKey, true);
  }

  static Future<AuthResult> updateProfile({
    required String firstName,
    required String lastName,
    String? studentId,
    String? teacherId,
  }) async {
    if (_currentUser == null) {
      return AuthResult(success: false, message: 'Not logged in');
    }

    try {
      final updatedUser = _currentUser!.copyWith(
        firstName: firstName,
        lastName: lastName,
        studentId: studentId,
        teacherId: teacherId,
        updatedAt: DateTime.now(),
      );

      await DatabaseHelper.update(
        'users',
        updatedUser.toMap(),
        where: 'id = ?',
        whereArgs: [updatedUser.id],
      );

      _currentUser = updatedUser;
      await _saveUserSession(updatedUser);

      return AuthResult(success: true, user: updatedUser, message: 'Profile updated successfully');
    } catch (e) {
      return AuthResult(success: false, message: 'Update failed: ${e.toString()}');
    }
  }

  static Future<AuthResult> changePassword(String currentPassword, String newPassword) async {
    if (_currentUser == null) {
      return AuthResult(success: false, message: 'Not logged in');
    }

    try {
      final currentPasswordHash = _hashPassword(currentPassword);
      final credentials = await DatabaseHelper.query(
        'user_credentials',
        where: 'userId = ? AND passwordHash = ?',
        whereArgs: [_currentUser!.id, currentPasswordHash],
      );

      if (credentials.isEmpty) {
        return AuthResult(success: false, message: 'Current password is incorrect');
      }

      final newPasswordHash = _hashPassword(newPassword);
      await DatabaseHelper.update(
        'user_credentials',
        {'passwordHash': newPasswordHash},
        where: 'userId = ?',
        whereArgs: [_currentUser!.id],
      );

      return AuthResult(success: true, message: 'Password changed successfully');
    } catch (e) {
      return AuthResult(success: false, message: 'Password change failed: ${e.toString()}');
    }
  }
}

class AuthResult {
  final bool success;
  final User? user;
  final String message;

  AuthResult({
    required this.success,
    this.user,
    required this.message,
  });
}
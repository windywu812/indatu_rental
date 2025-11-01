import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:indatu_rental/Service/user_service.dart';

class AuthService {
  final SupabaseClient _supabase = Supabase.instance.client;
  final UserService _userService = UserService();

  bool isLoggedIn() {
    return _supabase.auth.currentSession != null;
  }

  void logout() {
    _supabase.auth.signOut();
  }

  // Get the current user's account type from metadata
  String? getUserAccountType() {
    final user = _supabase.auth.currentUser;
    if (user?.userMetadata != null) {
      return user!.userMetadata!['account_type'] as String?;
    }
    return null;
  }

  // Get the current user's display name from metadata
  String? getUserDisplayName() {
    final user = _supabase.auth.currentUser;
    if (user?.userMetadata != null) {
      return user!.userMetadata!['display_name'] as String?;
    }
    return user?.email?.split('@')[0]; // Fallback to email prefix
  }

  // Check if current user is a business account
  bool isBusinessAccount() {
    return getUserAccountType() == 'business';
  }

  // Check if current user is a personal account
  bool isPersonalAccount() {
    return getUserAccountType() == 'personal';
  }

  // Get the current user
  User? getCurrentUser() {
    return _supabase.auth.currentUser;
  }

  // Get all user metadata
  Map<String, dynamic>? getUserMetadata() {
    final user = _supabase.auth.currentUser;
    return user?.userMetadata;
  }

  Future<void> loginOrCreateUser({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user == null) {
        await _createUser(email, password);
      }
    } on AuthException catch (e) {
      if (e.statusCode == "400") {
        await _createUser(email, password);
      } else {
        rethrow;
      }
    }
  }

  Future<void> _createUser(String email, String password) async {
    await _supabase.auth.signUp(email: email, password: password);
  }
}

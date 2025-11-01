import 'package:supabase_flutter/supabase_flutter.dart';

class UserModel {
  final String id;
  final String email;
  final String phoneNumber;
  final bool isAdmin;

  UserModel({
    required this.id,
    required this.email,
    required this.phoneNumber,
    required this.isAdmin,
  });

  factory UserModel.fromMap(Map<String, dynamic> data) {
    return UserModel(
      id: data['id'],
      email: data['email'] ?? '',
      phoneNumber: data['phone_number'] ?? '',
      isAdmin: data['is_admin'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'phone_number': phoneNumber,
      'is_admin': isAdmin,
    };
  }
}

class UserService {
  final SupabaseClient _supabase = Supabase.instance.client;

  Future<void> create(UserModel user) async {
    await _supabase.from('users').insert(user.toMap());
  }

  Future<UserModel?> getUser(String uid) async {
    try {
      // Query the 'users' table to get the user by UID
      final response = await _supabase
          .from('users')
          .select()
          .eq('id', uid)
          .single(); // Fetch a single user

      return UserModel.fromMap(response);
    } catch (e) {
      rethrow;
    }
  }
}

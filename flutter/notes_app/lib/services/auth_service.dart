// lib/services/auth_service.dart
import 'package:appwrite/appwrite.dart';
import 'package:appwrite/models.dart' show Session;
import 'appwrite_config.dart';

class AuthService {
  late final Account account;

  AuthService() {
    account = Account(AppwriteConfig.client);
  }

  // Register a new user
  Future<Session> createAccount(String email, String password, String name) async {
    try {
      final user = await account.create(
        userId: ID.unique(),
        email: email,
        password: password,
        name: name,
      );

      if (user.$id.isNotEmpty) {
        return login(email, password);
      } else {
        throw Exception('Failed to create account');
      }
    } catch (error) {
      print('Error creating account: $error');
      rethrow;
    }
  }

  // Log in an existing user
  Future<Session> login(String email, String password) async {
    try {
      return await account.createEmailSession(
        email: email,
        password: password,
      );
    } catch (error) {
      print('Error logging in: $error');
      rethrow;
    }
  }

  // Get current session/user (returns dynamic type from Appwrite)
  Future<dynamic> getCurrentUser() async {
    try {
      return await account.get();
    } catch (error) {
      // Silently return null if user is not authenticated (guests don't have account access)
      // This is normal when no user is logged in
      return null;
    }
  }

  // Log out the current user
  Future<void> logout() async {
    try {
      await account.deleteSession(sessionId: 'current');
    } catch (error) {
      print('Error logging out: $error');
      rethrow;
    }
  }
}

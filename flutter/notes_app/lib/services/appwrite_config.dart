import 'package:appwrite/appwrite.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppwriteConfig {
  static Client? _client;
  
  static Client get client {
    _client ??= Client()
        .setEndpoint(dotenv.env['APPWRITE_ENDPOINT'] ?? 'https://cloud.appwrite.io/v1')
        .setProject(dotenv.env['APPWRITE_PROJECT_ID'] ?? '');
    return _client!;
  }

  static String get databaseId => dotenv.env['APPWRITE_DATABASE_ID'] ?? '';
  static String get collectionId => dotenv.env['APPWRITE_COLLECTION_ID'] ?? '';
}

// Initialize Appwrite client (deprecated - use AppwriteConfig.client instead)
Client getClient() {
  return AppwriteConfig.client;
}

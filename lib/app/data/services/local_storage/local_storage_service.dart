import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:ilearn/app/core/result/result.dart';

class LocalStorageService {
  final FlutterSecureStorage storage;

  LocalStorageService({
    required this.storage,
  });

  Future<Result<String>> getToken() async {
    final token = await storage.read(key: 'user_token');
    if (token != null) {
      return Success(token);
    }
    return Failure(Exception('Token not found'));
  }

  Future<Result<Nil>> removeToken() async {
    await storage.delete(key: 'user_token');
    return successOfNil();
  }

  Future<Result<Nil>> saveToken(String token) async {
    await storage.write(key: 'user_token', value: token);
    return successOfNil();
  }
}

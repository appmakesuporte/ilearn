import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:ilearn/app/data/services/local_storage/local_storage_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'services_provider.g.dart';

@Riverpod(keepAlive: true)
LocalStorageService localStorageService(Ref ref) {
  return LocalStorageService(storage: FlutterSecureStorage());
}

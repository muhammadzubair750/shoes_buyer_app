
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {

  /// private constructor
  SecureStorageService._();

  /// single instance
  static final SecureStorageService _instance =
  SecureStorageService._();

  /// global access point
  static SecureStorageService get instance => _instance;

  /// actual secure storage object
  final FlutterSecureStorage _storage =
  const FlutterSecureStorage();

  /// save token
  Future<void> saveToken(String token) async {

    await _storage.write(
      key: "token",
      value: token,
    );

  }

  /// save user id
  Future<void> saveUserId(String userId) async {

    await _storage.write(
      key: "userId",
      value: userId,
    );

  }
  /// save name
  Future<void> saveName(String name) async {
    await _storage.write(
      key: "name",
      value: name,
    );
  }

  /// save email
  Future<void> saveEmail(String email) async {
    await _storage.write(
      key: "email",
      value: email,
    );
  }

  Future<void> savePassword(String password) async {
    await _storage.write(key: "password", value: password);
  }

  /// get token
  Future<String?> getToken() async {

    return await _storage.read(
      key: "token",
    );

  }

  /// get user id
  Future<String?> getUserId() async {

    return await _storage.read(
      key: "userId",
    );

  }
  /// get name
  Future<String?> getName() async {
    return await _storage.read(
      key: "name",
    );
  }

  /// get email
  Future<String?> getEmail() async {
    return await _storage.read(
      key: "email",
    );
  }
  Future<String?> getPassword() async {
    return await _storage.read(key: "password");
  }

  /// delete all (logout)
  Future<void> clear() async {

    await _storage.deleteAll();

  }

}
import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/adapters.dart';


class FlutterSecureStorageManager {
  final FlutterSecureStorage storage;

  const FlutterSecureStorageManager(this.storage);

  Future<String?> getAccessToken() async {
    final box = await openEncryptedBoxAccessToken();
    final encryptedToken = box.get("accessTokenKeyHive");
    return encryptedToken;
  }

  Future<void> saveAccessToken(String token) async {
    var box = await openEncryptedBoxAccessToken();
    await box.put("accessTokenKeyHive", token);
  }

  Future<String?> getRefreshToken() async {
    final box = await openEncryptedBoxRefreshToken();
    final encryptedToken = box.get("refreshTokenKeyHive");
    return encryptedToken;
  }

  Future<void> saveRefreshToken(String token) async {
    var box = await openEncryptedBoxRefreshToken();
    await box.put("refreshTokenKeyHive", token);
  }

  Future<Box<String>> openEncryptedBoxAccessToken() async {
    String? encodedKey = await storage.read(
      key: "accessTokenKeySecured",
    );

    if (encodedKey == null) {
      final newKey = generateSecureKey();
      encodedKey = base64UrlEncode(newKey);
      await storage.write(
        key: "accessTokenKeySecured",
        value: encodedKey,
      );
    }
    return Hive.openBox<String>(
      "accessTokenBoxName",
      encryptionCipher: HiveAesCipher(base64Url.decode(encodedKey)),
    );
  }

  Future<Box<String>> openEncryptedBoxRefreshToken() async {
    String? encodedKey = await storage.read(
      key: "refreshTokenKeySecured",
    );

    if (encodedKey == null) {
      final newKey = generateSecureKey();
      encodedKey = base64UrlEncode(newKey);
      await storage.write(
        key: "refreshTokenKeySecured",
        value: encodedKey,
      );
    }
    return Hive.openBox<String>(
      "refreshTokenBoxName",
      encryptionCipher: HiveAesCipher(base64Url.decode(encodedKey)),
    );
  }

  Uint8List generateSecureKey() {
    final random = Random.secure();
    return Uint8List.fromList(
      List<int>.generate(32, (_) => random.nextInt(256)),
    );
  }

  Future<void> deleteAccessToken() async {
    var box = await openEncryptedBoxAccessToken();
    await box.delete("accessTokenKeyHive");
    await storage.delete(key: "accessTokenKeySecured");
  }

  Future<void> deleteRefreshToken() async {
    var box = await openEncryptedBoxRefreshToken();
    await box.delete("refreshTokenKeyHive");
    await storage.delete(key: "refreshTokenKeySecured");
  }
}
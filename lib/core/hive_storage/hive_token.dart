

import 'package:akel_saleem/features/shared_features/auth/shared_model/user_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/adapters.dart';
import 'dart:convert';



class TokenStorage {
  TokenStorage._();

  static const _boxName = 'authBox';
  static const _tokenKey = 'token';
  static const _userKey = 'user';
  static const _encKeyName = 'hive_enc_key';
  static Box? _box;
  static const _onboardingKey = 'onboarding_seen';

  static bool get isOnboardingSeen =>
      (_box?.get(_onboardingKey, defaultValue: false) as bool?) ?? false;

  static Future<void> setOnboardingSeen() async =>
      await _box?.put(_onboardingKey, true);


  static Future<void> init() async {
    await Hive.initFlutter();


    const secureStorage = FlutterSecureStorage();
    final storedKey = await secureStorage.read(key: _encKeyName);

    late final List<int> key;
    if (storedKey == null) {
      key = Hive.generateSecureKey();
      await secureStorage.write(
        key: _encKeyName,
        value: base64UrlEncode(key),
      );
    } else {
      key = base64Url.decode(storedKey);
    }

    final cipher = HiveAesCipher(key);

    try {
      _box = await Hive.openBox(_boxName, encryptionCipher: cipher);
    } catch (_) {
      await Hive.deleteBoxFromDisk(_boxName);
      _box = await Hive.openBox(_boxName, encryptionCipher: cipher);
    }
  }


  static String? get token => _box?.get(_tokenKey) as String?;

  static bool get hasToken => token != null && token!.isNotEmpty;

  static Future<void> saveToken(String token) async =>
      await _box?.put(_tokenKey, token);

  static Future<void> mergeUser(UserModel updated) async {
    final box = _box;
    if (box == null) return;
    final oldMap = user?.toJson() ?? <String, dynamic>{};
    final newMap = updated.toJson();
    await box.put(_userKey, jsonEncode({...oldMap, ...newMap}));
  }
  static UserModel? get user {
    final raw = _box?.get(_userKey);
    if (raw == null) return null;
    try {
      return UserModel.fromJson(jsonDecode(raw as String));
    } catch (_) {
      return null;
    }
  }
  static ValueListenable<Box> get userListenable =>
      _box!.listenable(keys: [_userKey]);
  static Future<void> saveUser(UserModel user) async =>
      await _box?.put(_userKey, jsonEncode(user.toJson()));

  static Future<void> saveSession({
    required String token,
    UserModel? user,
  }) async {
    final box = _box;
    if (box == null) return;
    await box.put(_tokenKey, token);
    if (user != null) {
      await box.put(_userKey, jsonEncode(user.toJson()));
    }
  }


  static Future<void> clear() async =>
      await _box?.deleteAll([_tokenKey, _userKey]);
}
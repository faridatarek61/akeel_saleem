import 'package:akel_saleem/core/data/injectable/injectable.config.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import '../../../utils/constants/constant_api.dart';

final getIt = GetIt.instance;

/// Switch between [mock] and [api] here to toggle patient features data source.
abstract final class AppDataEnv {
  static const String mock = 'mock';
  static const String api = 'api';

  // غيّر دي من mock إلى api للرجوع للربط مع الـ API الحقيقي
  static const String current = mock;
}

@InjectableInit()
void configureDependencies() => getIt.init(environment: AppDataEnv.current);

@module
abstract class DioModule {
  @lazySingleton
  Dio get dio => Dio(
    BaseOptions(
      baseUrl: ConstantApi.baseUrl,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
      headers: {
        'Accept': 'application/json',
      },
    ),
  );
}

@module
abstract class FirebaseModule {
  @lazySingleton
  FirebaseFirestore get firestore => FirebaseFirestore.instance;

  @lazySingleton
  FirebaseAuth get auth => FirebaseAuth.instance;
}

import 'package:akel_saleem/core/hanell_error/dio_map_failuer.dart';
import 'package:akel_saleem/core/hanell_error/exceptions.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:dio/dio.dart';
import 'package:either_dart/either.dart';

Future<Either<Failure, T>> handleFailure<T>(
    Future<T> Function() call,
    ) async {
  try {
    return Right(await call());
  } on DioException catch (e) {
    return Left(mapDioError(e));
  } on ServerException catch (e) {
    return Left(ServerFailure(null, e.message));
  } catch (_) {
    return const Left(UnknownFailure());
  }
}

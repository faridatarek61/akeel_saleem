

import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/dio_client.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hanell_error/handel_failure.dart';
import 'package:akel_saleem/features/patient_features/assesments/model/assessment_result_model.dart';
import 'package:akel_saleem/features/patient_features/assesments/model/assessment_session_model.dart';
import 'package:akel_saleem/features/patient_features/assesments/model/past_result_model.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';

import '../../../../../utils/constants/constant_api.dart';

abstract class AssessmentService {
  Future<Either<Failure, ApiResponse<List<PastResult>>>> getResults();
  Future<Either<Failure, ApiResponse<AssessmentSession>>> start(int testId);
  Future<Either<Failure, ApiResponse<AssessmentResult>>> submit(
      int attemptId,
      Map<int, int> answers,
      );
}

@Injectable(as: AssessmentService, env: [AppDataEnv.api])
class AssessmentApiService implements AssessmentService {
  final DioClient dioClient;
  AssessmentApiService(this.dioClient);

  @override
  Future<Either<Failure, ApiResponse<List<PastResult>>>> getResults() =>
      handleFailure(() async {
        final res = await dioClient.getData(url:ConstantApi.assessmentResults);
        return ApiResponse<List<PastResult>>.fromJson(
          res.data,
              (json) => (json as List)
              .map((e) => PastResult.fromJson(e as Map<String, dynamic>))
              .toList(),
        );
      });

  @override
  Future<Either<Failure, ApiResponse<AssessmentSession>>> start(int testId) =>
      handleFailure(() async {
        final res = await dioClient.postData(
          url: ConstantApi.startAssessment(testId),
        );
        return ApiResponse<AssessmentSession>.fromJson(
          res.data,
              (json) => AssessmentSession.fromJson(json as Map<String, dynamic>),
        );
      });

  @override
  Future<Either<Failure, ApiResponse<AssessmentResult>>> submit(
      int attemptId,
      Map<int, int> answers,
      ) =>
      handleFailure(() async {
        final res = await dioClient.postData(
          url: ConstantApi.submitAssessment(attemptId),
          data: {
            'answers': answers.entries
                .map((e) => {'question_id': e.key, 'option_id': e.value})
                .toList(),
          },
        );
        return ApiResponse<AssessmentResult>.fromJson(
          res.data,
              (json) => AssessmentResult.fromJson(json as Map<String, dynamic>),
        );
      });
}
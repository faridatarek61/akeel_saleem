import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/patient_features/assesments/model/assessment_options_model.dart';
import 'package:akel_saleem/features/patient_features/assesments/model/assessment_question_model.dart';
import 'package:akel_saleem/features/patient_features/assesments/model/assessment_result_model.dart';
import 'package:akel_saleem/features/patient_features/assesments/model/assessment_session_model.dart';
import 'package:akel_saleem/features/patient_features/assesments/model/past_result_model.dart';
import 'package:akel_saleem/features/patient_features/assesments/view_model/service/assessment_service.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AssessmentService, env: [AppDataEnv.mock])
class AssessmentMockService implements AssessmentService {
  static const _delay = Duration(milliseconds: 800);

  final List<PastResult> _results = [
    const PastResult(
      id: 40,
      testId: 1,
      title: 'مقياس القلق العام (GAD-7)',
      score: 8,
      maxScore: 21,
      date: '2026-08-15',
    ),
    const PastResult(
      id: 39,
      testId: 2,
      title: 'مقياس الاكتئاب (PHQ-9)',
      score: 5,
      maxScore: 27,
      date: '2026-08-15',
    ),
  ];

  static const _questions = [
    'الشعور بالتوتر أو القلق أو الانفعال',
    'عدم القدرة على التوقف عن القلق أو السيطرة عليه',
    'القلق الزائد بشأن أمور مختلفة',
    'صعوبة في الاسترخاء',
    'التململ لدرجة يصعب معها الجلوس بهدوء',
    'الانزعاج أو العصبية بسهولة',
    'الشعور بالخوف كأن شيئًا سيئًا قد يحدث',
  ];

  static const _optionTexts = [
    'لا أبداً',
    'عدة أيام',
    'أكثر من نصف الأيام',
    'تقريباً كل يوم',
  ];

  @override
  Future<Either<Failure, ApiResponse<List<PastResult>>>> getResults() async {
    await Future.delayed(_delay);
    return Right(ApiResponse(
      status: 'Success',
      message: '',
      data: List.unmodifiable(_results),
    ));
  }

  @override
  Future<Either<Failure, ApiResponse<AssessmentSession>>> start(
      int testId) async {
    await Future.delayed(_delay);
    return Right(ApiResponse(
      status: 'Success',
      message: '',
      data: AssessmentSession(
        attemptId: 101,
        testId: testId,
        title: 'مقياس القلق (GAD-7)',
        questions: List.generate(_questions.length, (i) {
          final qId = i + 1;
          return AssessmentQuestion(
            id: qId,
            text: 'خلال الأسبوعين الماضيين، كم مرة شعرت بـ: ${_questions[i]}',
            options: List.generate(
              _optionTexts.length,
                  (k) => AssessmentOption(id: qId * 10 + k + 1, text: _optionTexts[k]),
            ),
          );
        }),
      ),
    ));
  }

  @override
  Future<Either<Failure, ApiResponse<AssessmentResult>>> submit(
      int attemptId,
      Map<int, int> answers,
      ) async {
    await Future.delayed(_delay);

    final score = answers.values.fold<int>(0, (sum, optionId) => sum + (optionId % 10 - 1));

    final String level;
    final String message;
    if (score <= 4) {
      level = 'minimal';
      message = 'مستوى القلق لديك منخفض جداً.';
    } else if (score <= 9) {
      level = 'mild';
      message = 'مستوى القلق لديك خفيف، تابع حالتك.';
    } else if (score <= 14) {
      level = 'moderate';
      message =
      'يشير مستوى قلقك إلى الحاجة لمتابعة مع متخصص. ننصح بحجز جلسة مع أحد الأطباء المتخصصين.';
    } else {
      level = 'severe';
      message = 'مستوى القلق لديك مرتفع، ننصح بحجز جلسة مع متخصص في أقرب وقت.';
    }

    final now = DateTime.now();
    final dateStr =
        '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    _results.insert(
      0,
      PastResult(
        id: _results.isEmpty ? 1 : _results.first.id + 1,
        testId: 1,
        title: 'مقياس القلق العام (GAD-7)',
        score: score,
        maxScore: 21,
        date: dateStr,
      ),
    );

    return Right(ApiResponse(
      status: 'Success',
      message: '',
      data: AssessmentResult(
        score: score,
        maxScore: 21,
        level: level,
        message: message,
      ),
    ));
  }
}
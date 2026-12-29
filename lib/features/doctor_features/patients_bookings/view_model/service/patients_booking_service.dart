import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/dio_client.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hanell_error/handel_failure.dart';
import 'package:akel_saleem/features/patient_features/booking/model/booking_model.dart';
import 'package:akel_saleem/utils/constants/constant_api.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';

abstract class PatientsBookingService {
  Future<Either<Failure, ApiResponse<List<BookingModel>>>> getDoctorAppointments();

  Future<Either<Failure, ApiResponse<BookingModel>>> updateConsultationStatus({
    required int bookingId,
    required int patientId,
    required int doctorId,
    required bool isStart,
  });
}

@Injectable(as: PatientsBookingService, env: [AppDataEnv.api])
class PatientsBookingApiService implements PatientsBookingService {
  final DioClient dioClient;
  PatientsBookingApiService(this.dioClient);

  @override
  Future<Either<Failure, ApiResponse<List<BookingModel>>>> getDoctorAppointments() =>
      handleFailure(() async {
        final res = await dioClient.getData(url: ConstantApi.DoctorAppointments);
        return ApiResponse<List<BookingModel>>.fromJson(
          res.data,
          (json) => (json as List)
              .map((e) => BookingModel.fromJson(e as Map<String, dynamic>))
              .toList(),
        );
      });

  @override
  Future<Either<Failure, ApiResponse<BookingModel>>> updateConsultationStatus({
    required int bookingId,
    required int patientId,
    required int doctorId,
    required bool isStart,
  }) =>
      handleFailure(() async {
        final res = await dioClient.postData(
          url: ConstantApi.toggleConsultation,
          data: {
            'booking_id': bookingId,
            'patient_id': patientId,
            'doctor_id': doctorId,
            'is_start': isStart,
          },
        );
        return ApiResponse<BookingModel>.fromJson(
          res.data,
          (json) => BookingModel.fromJson(json as Map<String, dynamic>),
        );
      });
}

import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view_model/service/patients_booking_service.dart';
import 'package:akel_saleem/features/patient_features/booking/model/booking_model.dart';
import 'package:akel_saleem/features/patient_features/mock_data/patient_mock_data_source.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: PatientsBookingService, env: [AppDataEnv.mock])
class PatientsBookingMockService implements PatientsBookingService {
  final PatientMockDataSource _data;

  PatientsBookingMockService(this._data);

  @override
  Future<Either<Failure, ApiResponse<List<BookingModel>>>>
      getDoctorAppointments() async {
    await Future.delayed(const Duration(milliseconds: 350));

    return Right(
      ApiResponse<List<BookingModel>>(
        status: 'Success',
        message: 'Mock doctor appointments loaded successfully',
        data: _data.doctorAppointments,
      ),
    );
  }

  @override
  Future<Either<Failure, ApiResponse<BookingModel>>> updateConsultationStatus({
    required int bookingId,
    required int patientId,
    required int doctorId,
    required bool isStart,
  }) async {
    await Future.delayed(const Duration(milliseconds: 350));

    final updated = _data.updateConsultationStatus(
      bookingId: bookingId,
      patientId: patientId,
      doctorId: doctorId,
      isStart: isStart,
    );

    if (updated == null) {
      return const Left(UnknownFailure());
    }

    return Right(
      ApiResponse<BookingModel>(
        status: 'Success',
        message: isStart ? 'تم بدء الاستشارة' : 'تم إنهاء السيشن',
        data: updated,
      ),
    );
  }
}

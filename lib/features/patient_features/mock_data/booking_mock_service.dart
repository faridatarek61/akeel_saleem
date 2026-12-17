
import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/patient_features/mock_data/patient_mock_data_source.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/model/appointment_model.dart';
import 'package:akel_saleem/features/patient_features/booking/model/booking_model.dart';
import 'package:akel_saleem/utils/constants/enum_appointment_status.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';

import '../booking/view_model/service/booking_service.dart';


/// Mock implementation of [BookingService] for testing booking features without an API.
@Injectable(as: BookingService, env: [AppDataEnv.mock])
class BookingMockService implements BookingService {
  final PatientMockDataSource _data;

  BookingMockService(this._data);

  @override
  Future<Either<Failure, ApiResponse<BookingModel>>> book({
    required int doctorId,
    required String doctorName,
    required double sessionPrice,
    required int slotId,
    required String date,
    required String slot,
    required String bookingType,
    required String paymentMethod,
  }) async {
    await Future.delayed(const Duration(milliseconds: 350));

    final times = slot.split(' - ');
    final doctor = _data.findDoctorById(doctorId);

    final booking = BookingModel(
      id: _data.nextBookingId(),
      doctorId: doctorId,
      doctorName: doctorName,
      doctorImage: doctor?.image ?? '',
      specialty: doctor?.specialty ?? '',
      clinicLocation: doctor?.clinicLocation ?? '',
      sessionPrice: sessionPrice,
      bookingType: bookingType,
      paymentMethod: paymentMethod,
      status: AppointmentStatus.upcoming,
      slots: [
        AppointmentModel(
          id: slotId,
          date: date,
          startTime: times.first,
          endTime: times.length > 1 ? times.last : '',
          isBooked: true,
        ),
      ],
    );

    _data.addBooking(booking);

    return Right(
      ApiResponse<BookingModel>(
        status: 'Success',
        message: 'Mock booking created successfully',
        data: booking,
      ),
    );
  }

  @override
  Future<Either<Failure, ApiResponse<BookingModel>>> getBookingDetails(
      int id,
      ) async {
    await Future.delayed(const Duration(milliseconds: 350));

    final booking = _data.findBookingById(id);

    if (booking == null) {
      return const Left(UnknownFailure());
    }

    return Right(
      ApiResponse<BookingModel>(
        status: 'Success',
        message: 'Mock booking details loaded successfully',
        data: booking,
      ),
    );
  }

  @override
  Future<Either<Failure, bool>> cancelBooking(int id) async {
    await Future.delayed(const Duration(milliseconds: 350));

    final cancelled = _data.cancelBooking(id);

    if (!cancelled) {
      return const Left(UnknownFailure());
    }

    return const Right(true);
  }

  @override
  Future<Either<Failure, ApiResponse<BookingModel>>> editAppointment({
    required int slotId,
    required String date,
    required String slot,
    required String bookingType,
  }) async {
    await Future.delayed(const Duration(milliseconds: 350));

    final times = slot.split(' - ');

    final updated = _data.updateBooking(
      id: slotId,
      slotId: slotId,
      date: date,
      startTime: times.first,
      endTime: times.last,
      bookingType: bookingType,
    );

    if (updated == null) return const Left(UnknownFailure());

    return Right(
      ApiResponse<BookingModel>(
        status: 'Success',
        message: 'Mock booking updated successfully',
        data: updated,
      ),
    );
  }


}


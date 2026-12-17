import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/dio_client.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hanell_error/handel_failure.dart';
import 'package:akel_saleem/features/patient_features/booking/model/booking_model.dart';
import 'package:akel_saleem/utils/constants/constant_api.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';

abstract class BookingService {
  Future<Either<Failure, ApiResponse<BookingModel>>> book({
    required int doctorId,
    required String doctorName,
    required double sessionPrice,
    required int slotId,
    required String date,
    required String slot,
    required String bookingType,
    required String paymentMethod,
  });


  Future<Either<Failure, ApiResponse<BookingModel>>> editAppointment({

    required int slotId,
    required String date,
    required String slot,
    required String bookingType,
  });
  Future<Either<Failure, ApiResponse<BookingModel>>> getBookingDetails(int id);
  Future<Either<Failure, bool>> cancelBooking(int id);
}

@Injectable(as: BookingService, env: [AppDataEnv.api])
class BookingApiService implements BookingService {
  final DioClient dioClient;

  BookingApiService(this.dioClient);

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
  }) =>
      handleFailure(() async {
        final res = await dioClient.postData(
          url: ConstantApi.booking,
          data: {
            'doctor_id': doctorId,
            'doctor_name': doctorName,
            'session_price': sessionPrice,
            'slot_id': slotId,
            'date': date,
            'slot': slot,
            'booking_type': bookingType,
            'payment_method': paymentMethod,
          },
        );

        return ApiResponse<BookingModel>.fromJson(
          res.data,
              (json) => BookingModel.fromJson(json),
        );
      });



  @override
  Future<Either<Failure, ApiResponse<BookingModel>>> getBookingDetails(int id) =>
      handleFailure(() async {
        final res = await dioClient.getData(url: ConstantApi.bookingDetails(id));
        return ApiResponse<BookingModel>.fromJson(
          res.data,
              (json) => BookingModel.fromJson(json as Map<String, dynamic>),
        );
      });

  @override
  Future<Either<Failure, bool>> cancelBooking(int id) =>
      handleFailure(() async {
        await dioClient.deleteData(url: ConstantApi.cancelBooking(id));
        return true;
      });
  @override
  Future<Either<Failure, ApiResponse<BookingModel>>> editAppointment({
    required int slotId,
    required String date,
    required String slot,
    required String bookingType,
  }) =>
      handleFailure(() async {
        final res = await dioClient.putData(
          url: ConstantApi.editAppointment(slotId),
          data: {
            'date': date,
            'slot': slot,
            'booking_type': bookingType,
          },
        );

        return ApiResponse<BookingModel>.fromJson(
          res.data,
              (json) => BookingModel.fromJson(json as Map<String, dynamic>),
        );
      });

}

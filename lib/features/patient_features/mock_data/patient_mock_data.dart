import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/patient_features/booking/model/booking_model.dart';
import 'package:akel_saleem/features/patient_features/mock_data/patient_mock_data_source.dart';
import 'package:either_dart/either.dart';

late final PatientMockDataSource _data;
BookingMockService(_data)

{
@override
Future<Either<Failure, ApiResponse<BookingModel>>> getBookingDetails(int id) async {
  await Future.delayed(const Duration(milliseconds: 350));

  final booking = _data.findBookingById(id);
  if (booking == null) return const Left(UnknownFailure());

  return Right(
    ApiResponse<BookingModel>(
      status: 'Success',
      message: 'Mock booking details',
      data: booking,
    ),
  );
}


@override
Future<Either<Failure, bool>> cancelBooking(int id) async {
  await Future.delayed(const Duration(milliseconds: 350));
  _data.removeBooking(id);
  return const Right(true);
}}



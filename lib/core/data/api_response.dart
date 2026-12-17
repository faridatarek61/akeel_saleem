class ApiResponse<T> {
  final String? status;
  final String? message;
  final T? data;

  ApiResponse({this.status, this.message, this.data});

  bool get isSuccess => status == 'Success';

  factory ApiResponse.fromJson(
      Map<String, dynamic> json,
      T Function(dynamic json) fromJsonT,
      ) {
    return ApiResponse<T>(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: json['data'] != null ? fromJsonT(json['data']) : null,
    );
  }
}
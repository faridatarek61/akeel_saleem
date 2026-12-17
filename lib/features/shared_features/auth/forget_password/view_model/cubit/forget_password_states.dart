enum ForgotPasswordStatus {
  initial,
  loading,
  success,
  error,
}

class ForgotPasswordState {
  final ForgotPasswordStatus status;
  final String? errorMessage;
  final String? successMessage;

  const ForgotPasswordState({
    this.status = ForgotPasswordStatus.initial,
    this.errorMessage,
    this.successMessage,
  });

  bool get isLoading =>
      status == ForgotPasswordStatus.loading;

  bool get isSuccess =>
      status == ForgotPasswordStatus.success;

  bool get hasError =>
      status == ForgotPasswordStatus.error;
}
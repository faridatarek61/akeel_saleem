class ConstantApi {
  static const String baseUrl ="";
  static const String login ='';
  static const String forgetPassword="";
  static const String checkCode="";
  static const String resetPassword="";
  static  const String createAccount="";
  static const String topDoctors="";
  static const String appointments="";
  static const String DoctorAppointments="";
  static const String doctorHome="";
  static const String doctorWorkingHours="";
  static String doctorDetails(int id) => 'doctors/$id';
  static String booking ="";
  static String bookingDetails(int id) => 'bookings/$id';
  static String cancelBooking(int id) => 'cancelbooking/$id';
  static String editAppointment(int id) => 'editbooking/$id';
  static String PrescriptionDetails(int id) => 'prescriptiondetails/$id';
  static const String logout = 'logout';
  static const String deleteAccount = 'deleteAccount';
  static const String profile = 'profile';
  static const String editProfile ="";
  static const String doctorProfile = 'doctor/profile';
  static const String editDoctorProfile = 'doctor/profile';
  static const String doctorAvailability = 'doctor/availability';
  static const String assessmentResults="";
  static String startAssessment(int testId) => 'starttest/$testId';
  static String submitAssessment(int attemptId) => 'submittest/$attemptId';
  static String prescriptions="";

  static String PatientDetails(int id) => 'PatientDetails/$id';
  static const String toggleConsultation = 'consultation/status';
  static const String DoctorRegister ="";
  static const String VerifyEmail ="";
  static const String ResendEmailCode ="";


}
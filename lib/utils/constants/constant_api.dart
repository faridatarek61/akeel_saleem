class ConstantApi {
  static const String baseUrl ="https://backend.smartvision4p.com/etzan/public/api/v1/";
  static const String login ='user/auth/login';
  static const String forgetPassword="";
  static const String checkCodeUser="";
  static const String verifyAccount="user/auth/activate";
  static const String resetPassword="";
  static  const String createAccount="user/auth/register";
  static const String topDoctors="user/doctors?search=&specialty_id=&sort=top_rated&page=1";
  static const String allDoctors='/user/doctors';
  static const String userHome = 'user/home';
  static const String appointments="user/appointments";
  static const String DoctorAppointments="";
  static const String doctorHome="";
  static const String doctorWorkingHours="";
  static String doctorDetails(int id) => 'user/doctors/$id';
  static String doctorSlots(int id) => 'user/doctors/$id/slots';
  static String booking = "user/appointments";
  static String bookingDetails(int id) => 'user/appointments/$id';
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
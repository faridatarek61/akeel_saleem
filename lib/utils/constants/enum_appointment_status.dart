enum AppointmentStatus {
  upcoming,
  startingSoon,
  inProgress,
  completed,
  cancelled,
  noShow;


  static AppointmentStatus fromValue(String? v) => switch (v) {
    'completed' => completed,
    'cancelled' || 'canceled' => cancelled,
    'no_show' => noShow,
    'in_progress' => inProgress,
    'starting_soon' => startingSoon,
    _ => upcoming,
  };
}
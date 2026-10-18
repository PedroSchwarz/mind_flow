enum PartOfDay {
  morning,
  afternoon,
  evening;

  /// Morning is 05:00–11:59, afternoon 12:00–17:59, evening the rest.
  factory PartOfDay.of(DateTime time) => switch (time.hour) {
    >= 5 && < 12 => morning,
    >= 12 && < 18 => afternoon,
    _ => evening,
  };
}

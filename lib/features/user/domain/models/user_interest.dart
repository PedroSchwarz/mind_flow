/// A topic the learner follows: one of the [builtIns], or one they made
/// (a `CustomTopic`, whose id this is).
///
/// Only the id is stored with conversations, cards and paths, so a custom
/// topic can be renamed or recolored without touching them. Its name, color
/// and icon come from the `TopicCatalog`. Being the id itself, two with the
/// same id are equal, in const sets too.
extension type const UserInterest(String id) {
  factory UserInterest.fromJson(String id) => UserInterest(id);

  static const technology = UserInterest('technology');
  static const health = UserInterest('health');
  static const fitness = UserInterest('fitness');
  static const movies = UserInterest('movies');
  static const music = UserInterest('music');
  static const gaming = UserInterest('gaming');
  static const food = UserInterest('food');

  /// The topics every learner can pick, in the order they're shown.
  static const List<UserInterest> builtIns = [
    technology,
    health,
    fitness,
    movies,
    music,
    gaming,
    food,
  ];

  bool get isBuiltIn => builtIns.contains(this);

  String toJson() => id;
}

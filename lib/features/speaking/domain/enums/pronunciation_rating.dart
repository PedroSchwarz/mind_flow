/// How close the learner's attempt at a phrase came. Coarse on purpose: the
/// model's finer scores vary from one try to the next.
enum PronunciationRating { good, close, tryAgain }

import groovy.time.Duration;

/** Use `groovy.time.Duration` to access these members. */
class Duration {

  /** Returns the date represented by this duration ago. */
  Date getAgo();

  /** Returns a helper for computing dates relative to now. */
  From getFrom();

  /** Subtracts a datum-dependent duration. */
  DatumDependentDuration minus(DatumDependentDuration rhs);

  /** Subtracts another fixed duration. */
  Duration minus(Duration rhs);

  /** Subtracts a mixed time and datum-dependent duration. */
  TimeDatumDependentDuration minus(TimeDatumDependentDuration rhs);

  /** Subtracts a time duration. */
  TimeDuration minus(TimeDuration rhs);

  /** Adds a datum-dependent duration. */
  DatumDependentDuration plus(DatumDependentDuration rhs);

  /** Adds another fixed duration. */
  Duration plus(Duration rhs);

  /** Adds a time duration. */
  Duration plus(TimeDuration rhs);

  /** Converts this duration to milliseconds assuming 24-hour days. */
  long toMilliseconds();

}

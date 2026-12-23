import groovy.time.TimeDuration;

/** Use `groovy.time.TimeDuration` to access these members. */
class TimeDuration {

  /** Returns the date represented by this duration ago. */
  Date getAgo();

  /** Returns a helper for computing dates relative to now. */
  From getFrom();

  /** Subtracts a datum-dependent duration. */
  DatumDependentDuration minus(DatumDependentDuration rhs);

  /** Subtracts a fixed duration. */
  Duration minus(Duration rhs);

  /** Adds a datum-dependent duration. */
  DatumDependentDuration plus(DatumDependentDuration rhs);

  /** Adds a fixed duration. */
  Duration plus(Duration rhs);

}

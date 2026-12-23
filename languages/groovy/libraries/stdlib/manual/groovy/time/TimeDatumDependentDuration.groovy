import groovy.time.TimeDatumDependentDuration;

/** Use `groovy.time.TimeDatumDependentDuration` to access these members. */
class TimeDatumDependentDuration {

  /** Returns a helper for computing dates relative to now. */
  From getFrom();

  /** Subtracts a datum-dependent duration. */
  DatumDependentDuration minus(DatumDependentDuration rhs);

  /** Subtracts a fixed duration. */
  DatumDependentDuration minus(Duration rhs);

  /** Adds a datum-dependent duration. */
  DatumDependentDuration plus(DatumDependentDuration rhs);

  /** Adds a fixed duration. */
  DatumDependentDuration plus(Duration rhs);

}

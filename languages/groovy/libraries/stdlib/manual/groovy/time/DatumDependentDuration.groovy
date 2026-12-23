import groovy.time.DatumDependentDuration;

/** Use `groovy.time.DatumDependentDuration` to access these members. */
class DatumDependentDuration {

  /** Returns the date represented by this duration ago. */
  Date getAgo();

  /** Returns a helper for computing dates relative to now. */
  From getFrom();

  /** * Returns the month component. * * */
  int getMonths();

  /** * Returns the year component. * * */
  int getYears();

  /** Subtracts another datum-dependent duration. */
  DatumDependentDuration minus(DatumDependentDuration rhs);

  /** Subtracts a fixed duration. */
  DatumDependentDuration minus(Duration rhs);

  /** Adds another datum-dependent duration. */
  DatumDependentDuration plus(DatumDependentDuration rhs);

  /** Adds a fixed duration. */
  DatumDependentDuration plus(Duration rhs);

  /** Adds a mixed time and datum-dependent duration. */
  DatumDependentDuration plus(TimeDatumDependentDuration rhs);

  /** Adds a time duration. */
  DatumDependentDuration plus(TimeDuration rhs);

  /** &copy; 2003-2022 The Apache Software FoundationLicensed under the Apache license. https://docs.groovy-lang.org/6.0.1/html/gapi/groovy/time/DatumDependentDuration.html */
  long toMilliseconds();

}

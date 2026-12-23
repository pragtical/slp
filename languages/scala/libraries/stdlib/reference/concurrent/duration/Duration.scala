import scala.concurrent.duration.Duration

/** Members of `scala.concurrent.duration.Duration` from the Scala standard library. */
class Duration {

  /** Constructs a `Duration` from the given length and unit. Observe that nanosecond precision may be lost if */
  def apply(length: Double, unit: TimeUnit): Duration

  /** Constructs a finite duration from the given length and time unit. The unit given is retained throughout calculations as long as possible, so that it can be retrieved later. */
  def apply(length: Long, unit: TimeUnit): FiniteDuration

  /** Constructs a finite duration from the given length and time unit, where the latter is looked up in a list of string representation. Valid choices are: */
  def apply(length: Long, unit: String): FiniteDuration

  /** Parses String into Duration. Format is `"<length><unit>"`, where whitespace is allowed before, between and after the parts. Infinities are designated by `"Inf"`, `"PlusInf"`, `"+Inf"`, `"Duration.Inf"` and `"-Inf"`, `"MinusInf"` or `"Duration.MinusInf"`. Undefined is designated by `"Duration.Undefined"`. */
  def apply(s: String): Duration

  /** Extracts length and time unit out of a string, where the format must match the description for `Duration$.apply(s:String)* apply(String)`. The extractor will not match for malformed strings or non-finite durations. */
  def unapply(s: String): Option[(Long, TimeUnit)]

  /** Extracts length and time unit out of a duration, if it is finite. */
  def unapply(d: Duration): Option[(Long, TimeUnit)]

  /** Constructs a possibly infinite or undefined `Duration` from the given number of nanoseconds. */
  def fromNanos(nanos: Double): Duration

  /** Constructs a finite duration from the given number of nanoseconds. The result will have the coarsest possible time unit which can exactly express this duration. */
  def fromNanos(nanos: Long): FiniteDuration

  /** Constructs a finite duration from the given length and time unit. The unit given is retained throughout calculations as long as possible, so that it can be retrieved later. */
  def create(length: Long, unit: TimeUnit): FiniteDuration

  /** Constructs a `Duration` from the given length and unit. Observe that nanosecond precision may be lost if */
  def create(length: Double, unit: TimeUnit): Duration

  /** Constructs a finite duration from the given length and time unit, where the latter is looked up in a list of string representation. Valid choices are: */
  def create(length: Long, unit: String): FiniteDuration

  /** Parses String into Duration. Format is `"<length><unit>"`, where whitespace is allowed before, between and after the parts. Infinities are designated by `"Inf"`, `"PlusInf"`, `"+Inf"` and `"-Inf"` or `"MinusInf"`. */
  def create(s: String): Duration

  /** Obtains the length of this `Duration` measured in the unit obtained by the `unit` method. */
  def length(): Long

  /** Obtains the time unit in which the length of this duration is measured. */
  def unit(): TimeUnit

  /** Returns the length of this duration measured in whole nanoseconds, rounding towards zero. */
  def toNanos(): Long

  /** Returns the length of this duration measured in whole microseconds, rounding towards zero. */
  def toMicros(): Long

  /** Returns the length of this duration measured in whole milliseconds, rounding towards zero. */
  def toMillis(): Long

  /** Returns the length of this duration measured in whole seconds, rounding towards zero. */
  def toSeconds(): Long

  /** Returns the length of this duration measured in whole minutes, rounding towards zero. */
  def toMinutes(): Long

  /** Returns the length of this duration measured in whole hours, rounding towards zero. */
  def toHours(): Long

  /** Returns the length of this duration measured in whole days, rounding towards zero. */
  def toDays(): Long

  /** Returns the number of nanoseconds as floating point number, scaled down to the given unit. The result may not precisely represent this duration due to the `Double` datatype's inherent limitations (mantissa size effectively 53 bits). Non-finite durations are represented as - `Duration.Undefined` is mapped to `Double.NaN` - `Duration.Inf` is mapped to `Double.PositiveInfinity` - `Duration.MinusInf` is mapped to `Double.NegativeInfinity` */
  def toUnit(unit: TimeUnit): Double

  /** This method returns whether this duration is finite, which is not the same as `!isInfinite` for `Double` because this method also returns `false` for `Duration.Undefined`. */
  def isFinite(): Boolean

  /** Returns the smaller of this and that duration as determined by the natural ordering. */
  def min(other: Duration): Duration

  /** Returns the larger of this and that duration as determined by the natural ordering. */
  def max(other: Duration): Duration

  /** Returns this duration divided by the scalar factor. When involving non-finite factors the semantics match those of `Double`. */
  def div(divisor: Double): Duration

  /** Returns the quotient of this and that duration as floating-point number. The semantics are determined by `Double` as if calculating the quotient of the nanosecond lengths of both factors. */
  def div(other: Duration): Double

  /** Returns the difference of that duration and this. When involving non-finite summands the semantics match those of `Double`. */
  def minus(other: Duration): Duration

  /** Returns this duration multiplied by the scalar factor. When involving non-finite factors the semantics match those of `Double`. */
  def mul(factor: Double): Duration

  /** Negates this duration. The only two values which are mapped to themselves are `Duration.Zero` and `Duration.Undefined`. */
  def neg(): Duration

  /** Returns the sum of that duration and this. When involving non-finite summands the semantics match those of `Double`. */
  def plus(other: Duration): Duration

  /** Returns duration which is equal to this duration but with a coarsest Unit, or self in case it is already the coarsest Unit <p/> Examples: {{{ Duration(60, MINUTES).toCoarsest // Duration(1, HOURS) Duration(1000, MILLISECONDS).toCoarsest // Duration(1, SECONDS) Duration(48, HOURS).toCoarsest // Duration(2, DAYS) Duration(5, SECONDS).toCoarsest // Duration(5, SECONDS) }}} */
  def toCoarsest(): Duration

  /** Constructs a `Deadline` from this duration by adding it to the current instant `Deadline.now`. */
  def fromNow(): Deadline

  /** Returns the quotient of this duration and the given integer factor. */
  def div(divisor: Long): FiniteDuration

  /** Returns the product of this duration and the given integer factor. */
  def mul(factor: Long): FiniteDuration

}

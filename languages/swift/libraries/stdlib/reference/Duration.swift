/// Operations declared on `Duration` by the Swift standard library.
extension Duration {

  /// The composite components of the `Duration`.
  var components: (seconds: Int64, attoseconds: Int64)

  /// The number of attoseconds represented by this `Duration`.
  var attoseconds: Int128

  /// Construct a `Duration` given a number of seconds represented as a `BinaryInteger`.
  static func seconds(_ seconds: T) -> Duration

  /// Construct a `Duration` given a number of seconds represented as a `Double` by converting the value into the closest attosecond scale value.
  static func seconds(_ seconds: Double) -> Duration

  /// Construct a `Duration` given a number of milliseconds represented as a `BinaryInteger`.
  static func milliseconds(_ milliseconds: T) -> Duration

  /// Construct a `Duration` given a number of seconds milliseconds as a `Double` by converting the value into the closest attosecond scale value.
  static func milliseconds(_ milliseconds: Double) -> Duration

  /// Construct a `Duration` given a number of microseconds represented as a `BinaryInteger`.
  static func microseconds(_ microseconds: T) -> Duration

  /// Construct a `Duration` given a number of seconds microseconds as a `Double` by converting the value into the closest attosecond scale value.
  static func microseconds(_ microseconds: Double) -> Duration

  /// Construct a `Duration` given a number of nanoseconds represented as a `BinaryInteger`.
  static func nanoseconds(_ nanoseconds: T) -> Duration

  /// Construct a `Duration` given a number of nanoseconds as a `Double` by converting the value into the closest attosecond scale value.
  static func nanoseconds(_ nanoseconds: Double) -> Duration

  /// Call `Duration.encode`.
  func encode(to encoder: Encoder) -> Void

  /// Call `Duration.hash`.
  func hash(into hasher: inout Hasher) -> Void

  /// Access the type member `Duration.zero`.
  static var zero: Duration

  /// Read the property `Duration.description` for a value of type `String`.
  var description: String

}

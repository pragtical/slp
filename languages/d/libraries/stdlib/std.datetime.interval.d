import std.datetime.interval;

/// Represents an interval of time.
struct Interval(TP);

/// Represents an interval of time which has positive infinity as its end point.
struct PosInfInterval(TP);

/// Represents an interval of time which has negative infinity as its starting point.
struct NegInfInterval(TP);

/// Range-generating function.
TP delegate(scope const TP);

/// Range-generating function.
TP delegate(scope const TP);

/// Range-generating function.
TP delegate(return scope const TP);

/// Range-generating function.
TP delegate(scope const TP);

/// A range over an `Interval`.
struct IntervalRange(TP, Direction dir);

/// A range over a `PosInfInterval`. It is an infinite range.
struct PosInfIntervalRange(TP);

/// A range over a `NegInfInterval`. It is an infinite range.
struct NegInfIntervalRange(TP);

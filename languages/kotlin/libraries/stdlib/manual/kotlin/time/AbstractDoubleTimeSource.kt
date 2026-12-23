package kotlin.time

/** Using AbstractDoubleTimeSource is no longer recommended, use AbstractLongTimeSource instead. */
class AbstractDoubleTimeSource {
}

/** Construct `AbstractDoubleTimeSource` with `AbstractDoubleTimeSource(unit: DurationUnit)`. */
class AbstractDoubleTimeSource(unit: DurationUnit) {
}

/** Marks a point in time on this time source. */
fun AbstractDoubleTimeSource.markNow(): ComparableTimeMark

/** This protected method should be overridden to return the current reading of the time source expressed as a Double number in the unit specified by the unit property. */
fun AbstractDoubleTimeSource.read(): Double

/** Use `AbstractDoubleTimeSource.unit` to obtain `DurationUnit`. */
val AbstractDoubleTimeSource.unit: DurationUnit

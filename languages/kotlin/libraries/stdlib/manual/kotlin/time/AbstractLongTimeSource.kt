package kotlin.time

/** An abstract class used to implement time sources that return their readings as Long values in the specified unit. */
class AbstractLongTimeSource {
}

/** Construct `AbstractLongTimeSource` with `AbstractLongTimeSource(unit: DurationUnit)`. */
class AbstractLongTimeSource(unit: DurationUnit) {
}

/** Marks a point in time on this time source. */
fun AbstractLongTimeSource.markNow(): ComparableTimeMark

/** This protected method should be overridden to return the current reading of the time source expressed as a Long number in the unit specified by the unit property. */
fun AbstractLongTimeSource.read(): Long

/** Use `AbstractLongTimeSource.unit` to obtain `DurationUnit`. */
val AbstractLongTimeSource.unit: DurationUnit

package kotlin.time

/** The list of possible time measurement units, in which a duration can be expressed. */
class DurationUnit : Enum<DurationUnit> {
}

/** Time unit representing one day, which is always equal to 24 hours. */
const val DurationUnit.DAYS: DurationUnit

/** Returns an immutable kotlin.enums.EnumEntries list containing the constants of this enum type, in the order they're declared. */
val DurationUnit.entries: EnumEntries<DurationUnit>

/** Time unit representing one hour. */
const val DurationUnit.HOURS: DurationUnit

/** Time unit representing one microsecond, which is 1/1000 of a millisecond. */
const val DurationUnit.MICROSECONDS: DurationUnit

/** Time unit representing one millisecond, which is 1/1000 of a second. */
const val DurationUnit.MILLISECONDS: DurationUnit

/** Time unit representing one minute. */
const val DurationUnit.MINUTES: DurationUnit

/** Time unit representing one nanosecond, which is 1/1000 of a microsecond. */
const val DurationUnit.NANOSECONDS: DurationUnit

/** Time unit representing one second. */
const val DurationUnit.SECONDS: DurationUnit

/** Returns the enum constant of this type with the specified name. The string must match exactly an identifier used to declare an enum constant in this type. (Extraneous whitespace characters are not permitted.) */
fun DurationUnit.valueOf(value: String): DurationUnit

/** Returns an array containing the constants of this enum type, in the order they're declared. */
fun DurationUnit.values(): Array<DurationUnit>

/** Converts this kotlin.time.DurationUnit enum value to the corresponding java.util.concurrent.TimeUnit value.
 * @see kotlin.time.toTimeUnit */
fun DurationUnit.toTimeUnit(): TimeUnit

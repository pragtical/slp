package kotlin.ranges

/** Creates CharProgression within the specified bounds of a closed range. */
fun CharProgression.Companion.fromClosedRange(rangeStart: Char, rangeEnd: Char, step: Int): CharProgression

/** An empty range of values of type Char. */
val CharRange.Companion.EMPTY: CharRange

/** Creates IntProgression within the specified bounds of a closed range. */
fun IntProgression.Companion.fromClosedRange(rangeStart: Int, rangeEnd: Int, step: Int): IntProgression

/** An empty range of values of type Int. */
val IntRange.Companion.EMPTY: IntRange

/** Creates LongProgression within the specified bounds of a closed range. */
fun LongProgression.Companion.fromClosedRange(rangeStart: Long, rangeEnd: Long, step: Long): LongProgression

/** An empty range of values of type Long. */
val LongRange.Companion.EMPTY: LongRange

/** Creates UIntProgression within the specified bounds of a closed range. */
fun UIntProgression.Companion.fromClosedRange(rangeStart: UInt, rangeEnd: UInt, step: Int): UIntProgression

/** An empty range of values of type UInt. */
val UIntRange.Companion.EMPTY: UIntRange

/** Creates ULongProgression within the specified bounds of a closed range. */
fun ULongProgression.Companion.fromClosedRange(rangeStart: ULong, rangeEnd: ULong, step: Long): ULongProgression

/** An empty range of values of type ULong. */
val ULongRange.Companion.EMPTY: ULongRange

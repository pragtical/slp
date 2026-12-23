package kotlin.comparisons

/** Creates a comparator using the sequence of functions to calculate a result of comparison. The functions are called sequentially, receive the given values a and b and return Comparable objects. As soon as the Comparable instances returned by a function for a and b values do not compare as equal, the result of that comparison is returned from the Comparator. */
fun <T> compareBy(vararg selectors: (T) -> Comparable<*>?): Comparator<T>

/** Creates a comparator using the function to transform value to a Comparable instance for comparison. */
fun <T> compareBy(crossinline selector: (T) -> Comparable<*>?): Comparator<T>

/** Creates a comparator using the selector function to transform values being compared and then applying the specified comparator to compare transformed values. */
fun <T, K> compareBy(comparator: Comparator<in K>, crossinline selector: (T) -> K): Comparator<T>

/** Creates a descending comparator using the function to transform value to a Comparable instance for comparison. */
fun <T> compareByDescending(crossinline selector: (T) -> Comparable<*>?): Comparator<T>

/** Creates a descending comparator using the selector function to transform values being compared and then applying the specified comparator to compare transformed values. */
fun <T, K> compareByDescending(comparator: Comparator<in K>, crossinline selector: (T) -> K): Comparator<T>

/** Compares two nullable Comparable values. Null is considered less than any value. */
fun <T : Comparable<*>> compareValues(a: T?, b: T?): Int

/** Compares two values using the specified functions selectors to calculate the result of the comparison. The functions are called sequentially, receive the given values a and b and return Comparable objects. As soon as the Comparable instances returned by a function for a and b values do not compare as equal, the result of that comparison is returned. */
fun <T> compareValuesBy(a: T, b: T, vararg selectors: (T) -> Comparable<*>?): Int

/** Compares two values using the specified selector function to calculate the result of the comparison. The function is applied to the given values a and b and return Comparable objects. The result of comparison of these Comparable instances is returned. */
fun <T> compareValuesBy(a: T, b: T, selector: (T) -> Comparable<*>?): Int

/** Compares two values using the specified selector function to calculate the result of the comparison. The function is applied to the given values a and b and return objects of type K which are then being compared with the given comparator. */
fun <T, K> compareValuesBy(a: T, b: T, comparator: Comparator<in K>, selector: (T) -> K): Int

/** Returns the greater of three values according to the order specified by the given comparator. */
fun <T> maxOf(a: T, b: T, c: T, comparator: Comparator<in T>): T

/** Returns the greater of two values according to the order specified by the given comparator. */
fun <T> maxOf(a: T, b: T, comparator: Comparator<in T>): T

/** Returns the greater of the given values according to the order specified by the given comparator. */
fun <T> maxOf(a: T, vararg other: T, comparator: Comparator<in T>): T

/** Use `maxOf(a: UInt, b: UInt)` to obtain `UInt`. */
fun maxOf(a: UInt, b: UInt): UInt

/** Use `maxOf(a: ULong, b: ULong)` to obtain `ULong`. */
fun maxOf(a: ULong, b: ULong): ULong

/** Use `maxOf(a: UByte, b: UByte)` to obtain `UByte`. */
fun maxOf(a: UByte, b: UByte): UByte

/** Returns the greater of two values. */
fun maxOf(a: UShort, b: UShort): UShort

/** Use `maxOf(a: UInt, b: UInt, c: UInt)` to obtain `UInt`. */
fun maxOf(a: UInt, b: UInt, c: UInt): UInt

/** Use `maxOf(a: ULong, b: ULong, c: ULong)` to obtain `ULong`. */
fun maxOf(a: ULong, b: ULong, c: ULong): ULong

/** Use `maxOf(a: UByte, b: UByte, c: UByte)` to obtain `UByte`. */
fun maxOf(a: UByte, b: UByte, c: UByte): UByte

/** Returns the greater of three values. */
fun maxOf(a: UShort, b: UShort, c: UShort): UShort

/** Use `maxOf(a: UInt, vararg other: UInt)` to obtain `UInt`. */
fun maxOf(a: UInt, vararg other: UInt): UInt

/** Use `maxOf(a: ULong, vararg other: ULong)` to obtain `ULong`. */
fun maxOf(a: ULong, vararg other: ULong): ULong

/** Use `maxOf(a: UByte, vararg other: UByte)` to obtain `UByte`. */
fun maxOf(a: UByte, vararg other: UByte): UByte

/** Use `maxOf(a: UShort, vararg other: UShort)` to obtain `UShort`. */
fun maxOf(a: UShort, vararg other: UShort): UShort

/** Use `maxOf(a: Byte, vararg other: Byte)` to obtain `Byte`. */
fun maxOf(a: Byte, vararg other: Byte): Byte

/** Use `maxOf(a: Short, vararg other: Short)` to obtain `Short`. */
fun maxOf(a: Short, vararg other: Short): Short

/** Use `maxOf(a: Int, vararg other: Int)` to obtain `Int`. */
fun maxOf(a: Int, vararg other: Int): Int

/** Returns the greater of the given values. */
fun maxOf(a: Long, vararg other: Long): Long

/** Returns the greater of two values. */
fun <T : Comparable<T>> maxOf(a: T, b: T): T

/** Use `maxOf(a: Byte, b: Byte)` to obtain `Byte`. */
fun maxOf(a: Byte, b: Byte): Byte

/** Use `maxOf(a: Short, b: Short)` to obtain `Short`. */
fun maxOf(a: Short, b: Short): Short

/** Use `maxOf(a: Int, b: Int)` to obtain `Int`. */
fun maxOf(a: Int, b: Int): Int

/** Returns the greater of two values. */
fun maxOf(a: Long, b: Long): Long

/** Use `maxOf(a: Float, b: Float)` to obtain `Float`. */
fun maxOf(a: Float, b: Float): Float

/** Returns the greater of two values. */
fun maxOf(a: Double, b: Double): Double

/** Returns the greater of three values. */
fun <T : Comparable<T>> maxOf(a: T, b: T, c: T): T

/** Use `maxOf(a: Byte, b: Byte, c: Byte)` to obtain `Byte`. */
fun maxOf(a: Byte, b: Byte, c: Byte): Byte

/** Use `maxOf(a: Short, b: Short, c: Short)` to obtain `Short`. */
fun maxOf(a: Short, b: Short, c: Short): Short

/** Use `maxOf(a: Int, b: Int, c: Int)` to obtain `Int`. */
fun maxOf(a: Int, b: Int, c: Int): Int

/** Returns the greater of three values. */
fun maxOf(a: Long, b: Long, c: Long): Long

/** Use `maxOf(a: Float, b: Float, c: Float)` to obtain `Float`. */
fun maxOf(a: Float, b: Float, c: Float): Float

/** Returns the greater of three values. */
fun maxOf(a: Double, b: Double, c: Double): Double

/** Returns the greater of the given values. */
fun <T : Comparable<T>> maxOf(a: T, vararg other: T): T

/** Use `maxOf(a: Float, vararg other: Float)` to obtain `Float`. */
fun maxOf(a: Float, vararg other: Float): Float

/** Returns the greater of the given values. */
fun maxOf(a: Double, vararg other: Double): Double

/** Returns the smaller of three values according to the order specified by the given comparator. */
fun <T> minOf(a: T, b: T, c: T, comparator: Comparator<in T>): T

/** Returns the smaller of two values according to the order specified by the given comparator. */
fun <T> minOf(a: T, b: T, comparator: Comparator<in T>): T

/** Returns the smaller of the given values according to the order specified by the given comparator. */
fun <T> minOf(a: T, vararg other: T, comparator: Comparator<in T>): T

/** Use `minOf(a: UInt, b: UInt)` to obtain `UInt`. */
fun minOf(a: UInt, b: UInt): UInt

/** Use `minOf(a: ULong, b: ULong)` to obtain `ULong`. */
fun minOf(a: ULong, b: ULong): ULong

/** Use `minOf(a: UByte, b: UByte)` to obtain `UByte`. */
fun minOf(a: UByte, b: UByte): UByte

/** Returns the smaller of two values. */
fun minOf(a: UShort, b: UShort): UShort

/** Use `minOf(a: UInt, b: UInt, c: UInt)` to obtain `UInt`. */
fun minOf(a: UInt, b: UInt, c: UInt): UInt

/** Use `minOf(a: ULong, b: ULong, c: ULong)` to obtain `ULong`. */
fun minOf(a: ULong, b: ULong, c: ULong): ULong

/** Use `minOf(a: UByte, b: UByte, c: UByte)` to obtain `UByte`. */
fun minOf(a: UByte, b: UByte, c: UByte): UByte

/** Returns the smaller of three values. */
fun minOf(a: UShort, b: UShort, c: UShort): UShort

/** Use `minOf(a: UInt, vararg other: UInt)` to obtain `UInt`. */
fun minOf(a: UInt, vararg other: UInt): UInt

/** Use `minOf(a: ULong, vararg other: ULong)` to obtain `ULong`. */
fun minOf(a: ULong, vararg other: ULong): ULong

/** Use `minOf(a: UByte, vararg other: UByte)` to obtain `UByte`. */
fun minOf(a: UByte, vararg other: UByte): UByte

/** Use `minOf(a: UShort, vararg other: UShort)` to obtain `UShort`. */
fun minOf(a: UShort, vararg other: UShort): UShort

/** Use `minOf(a: Byte, vararg other: Byte)` to obtain `Byte`. */
fun minOf(a: Byte, vararg other: Byte): Byte

/** Use `minOf(a: Short, vararg other: Short)` to obtain `Short`. */
fun minOf(a: Short, vararg other: Short): Short

/** Use `minOf(a: Int, vararg other: Int)` to obtain `Int`. */
fun minOf(a: Int, vararg other: Int): Int

/** Returns the smaller of the given values. */
fun minOf(a: Long, vararg other: Long): Long

/** Returns the smaller of two values. */
fun <T : Comparable<T>> minOf(a: T, b: T): T

/** Use `minOf(a: Byte, b: Byte)` to obtain `Byte`. */
fun minOf(a: Byte, b: Byte): Byte

/** Use `minOf(a: Short, b: Short)` to obtain `Short`. */
fun minOf(a: Short, b: Short): Short

/** Use `minOf(a: Int, b: Int)` to obtain `Int`. */
fun minOf(a: Int, b: Int): Int

/** Returns the smaller of two values. */
fun minOf(a: Long, b: Long): Long

/** Use `minOf(a: Float, b: Float)` to obtain `Float`. */
fun minOf(a: Float, b: Float): Float

/** Returns the smaller of two values. */
fun minOf(a: Double, b: Double): Double

/** Returns the smaller of three values. */
fun <T : Comparable<T>> minOf(a: T, b: T, c: T): T

/** Use `minOf(a: Byte, b: Byte, c: Byte)` to obtain `Byte`. */
fun minOf(a: Byte, b: Byte, c: Byte): Byte

/** Use `minOf(a: Short, b: Short, c: Short)` to obtain `Short`. */
fun minOf(a: Short, b: Short, c: Short): Short

/** Use `minOf(a: Int, b: Int, c: Int)` to obtain `Int`. */
fun minOf(a: Int, b: Int, c: Int): Int

/** Returns the smaller of three values. */
fun minOf(a: Long, b: Long, c: Long): Long

/** Use `minOf(a: Float, b: Float, c: Float)` to obtain `Float`. */
fun minOf(a: Float, b: Float, c: Float): Float

/** Returns the smaller of three values. */
fun minOf(a: Double, b: Double, c: Double): Double

/** Returns the smaller of the given values. */
fun <T : Comparable<T>> minOf(a: T, vararg other: T): T

/** Use `minOf(a: Float, vararg other: Float)` to obtain `Float`. */
fun minOf(a: Float, vararg other: Float): Float

/** Returns the smaller of the given values. */
fun minOf(a: Double, vararg other: Double): Double

/** Returns a comparator that compares Comparable objects in natural order. */
fun <T : Comparable<T>> naturalOrder(): Comparator<T>

/** Extends the given comparator of non-nullable values to a comparator of nullable values considering null value less than any other value. Non-null values are compared with the provided comparator. */
fun <T : Any> nullsFirst(comparator: Comparator<in T>): Comparator<T?>

/** Provides a comparator of nullable Comparable values considering null value less than any other value. Non-null values are compared according to their natural order. */
fun <T : Comparable<T>> nullsFirst(): Comparator<T?>

/** Extends the given comparator of non-nullable values to a comparator of nullable values considering null value greater than any other value. Non-null values are compared with the provided comparator. */
fun <T : Any> nullsLast(comparator: Comparator<in T>): Comparator<T?>

/** Provides a comparator of nullable Comparable values considering null value greater than any other value. Non-null values are compared according to their natural order. */
fun <T : Comparable<T>> nullsLast(): Comparator<T?>

/** Returns a comparator that compares Comparable objects in reversed natural order. */
fun <T : Comparable<T>> reverseOrder(): Comparator<T>

package kotlin

/** Superclass for all platform classes representing numeric values. */
class Number {
}

/** Construct `Number` with `Number()`. */
class Number() {
}

/** Returns the value of this number as a Byte, which may involve rounding or truncation. */
fun Number.toByte(): Byte

/** Warning since 1.9 */
fun Number.toChar(): Char

/** Returns the value of this number as a Double, which may involve rounding. */
fun Number.toDouble(): Double

/** Returns the value of this number as a Float, which may involve rounding. */
fun Number.toFloat(): Float

/** Returns the value of this number as an Int, which may involve rounding or truncation. */
fun Number.toInt(): Int

/** Returns the value of this number as a Long, which may involve rounding or truncation. */
fun Number.toLong(): Long

/** Returns the value of this number as a Short, which may involve rounding or truncation. */
fun Number.toShort(): Short

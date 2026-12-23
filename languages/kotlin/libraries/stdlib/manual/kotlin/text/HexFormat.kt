package kotlin.text

/** Represents hexadecimal format options for formatting and parsing byte arrays and integer numeric values, both signed and unsigned. */
class HexFormat {
}

/** Provides an API for building a HexFormat. */
class HexFormat.Builder {
}

/** Specifies the hexadecimal format used for formatting and parsing byte arrays. */
val HexFormat.bytes: HexFormat.BytesHexFormat

/** Represents hexadecimal format options for formatting and parsing byte arrays. */
class HexFormat.BytesHexFormat {
}

/** Use `HexFormat.Companion` from `kotlin.text`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.text/-hex-format/-companion/index.html). */
object HexFormat.Companion {
}

/** Specifies the hexadecimal format used for formatting and parsing numeric values. */
val HexFormat.number: HexFormat.NumberHexFormat

/** Represents hexadecimal format options for formatting and parsing numeric values. */
class HexFormat.NumberHexFormat {
}

/** Returns a string representation of the object. */
fun HexFormat.toString(): String

/** Specifies whether upper-case hexadecimal digits should be used for formatting, false by default. */
val HexFormat.upperCase: Boolean

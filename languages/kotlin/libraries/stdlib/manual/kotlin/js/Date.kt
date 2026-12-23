package kotlin.js

/** Exposes the Date API to Kotlin. */
class Date {
}

/** Use `Date.Companion` from `kotlin.js`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.js/-date/-companion/index.html). */
object Date.Companion {
}

/** Construct `Date` with `Date()`. */
class Date() {
}

/** Construct `Date` with `Date(milliseconds: Number)`. */
class Date(milliseconds: Number) {
}

/** Construct `Date` with `Date(dateString: String)`. */
class Date(dateString: String) {
}

/** Construct `Date` with `Date(year: Int, month: Int)`. */
class Date(year: Int, month: Int) {
}

/** Construct `Date` with `Date(year: Int, month: Int, day: Int)`. */
class Date(year: Int, month: Int, day: Int) {
}

/** Construct `Date` with `Date(year: Int, month: Int, day: Int, hour: Int)`. */
class Date(year: Int, month: Int, day: Int, hour: Int) {
}

/** Construct `Date` with `Date(year: Int, month: Int, day: Int, hour: Int, minute: Int)`. */
class Date(year: Int, month: Int, day: Int, hour: Int, minute: Int) {
}

/** Construct `Date` with `Date(year: Int, month: Int, day: Int, hour: Int, minute: Int, second: Int)`. */
class Date(year: Int, month: Int, day: Int, hour: Int, minute: Int, second: Int) {
}

/** Construct `Date` with `Date(year: Int, month: Int, day: Int, hour: Int, minute: Int, second: Int, millisecond: Number)`. */
class Date(year: Int, month: Int, day: Int, hour: Int, minute: Int, second: Int, millisecond: Number) {
}

/** Use `Date.getDate()` to obtain `Int`. */
fun Date.getDate(): Int

/** Use `Date.getDay()` to obtain `Int`. */
fun Date.getDay(): Int

/** Use `Date.getFullYear()` to obtain `Int`. */
fun Date.getFullYear(): Int

/** Use `Date.getHours()` to obtain `Int`. */
fun Date.getHours(): Int

/** Use `Date.getMilliseconds()` to obtain `Int`. */
fun Date.getMilliseconds(): Int

/** Use `Date.getMinutes()` to obtain `Int`. */
fun Date.getMinutes(): Int

/** Use `Date.getMonth()` to obtain `Int`. */
fun Date.getMonth(): Int

/** Use `Date.getSeconds()` to obtain `Int`. */
fun Date.getSeconds(): Int

/** Use `Date.getTime()` to obtain `Double`. */
fun Date.getTime(): Double

/** Use `Date.getTimezoneOffset()` to obtain `Int`. */
fun Date.getTimezoneOffset(): Int

/** Use `Date.getUTCDate()` to obtain `Int`. */
fun Date.getUTCDate(): Int

/** Use `Date.getUTCDay()` to obtain `Int`. */
fun Date.getUTCDay(): Int

/** Use `Date.getUTCFullYear()` to obtain `Int`. */
fun Date.getUTCFullYear(): Int

/** Use `Date.getUTCHours()` to obtain `Int`. */
fun Date.getUTCHours(): Int

/** Use `Date.getUTCMilliseconds()` to obtain `Int`. */
fun Date.getUTCMilliseconds(): Int

/** Use `Date.getUTCMinutes()` to obtain `Int`. */
fun Date.getUTCMinutes(): Int

/** Use `Date.getUTCMonth()` to obtain `Int`. */
fun Date.getUTCMonth(): Int

/** Use `Date.getUTCSeconds()` to obtain `Int`. */
fun Date.getUTCSeconds(): Int

/** Use `Date.LocaleOptions` from `kotlin.js`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.js/-date/-locale-options/index.html). */
interface Date.LocaleOptions {
}

/** Use `Date.toDateString()` to obtain `String`. */
fun Date.toDateString(): String

/** Use `Date.toISOString()` to obtain `String`. */
fun Date.toISOString(): String

/** Use `Date.toJSON()` to obtain `Json`. */
fun Date.toJSON(): Json

/** Use `Date.toLocaleDateString(locales: Array<String> = definedExternally, options: Date.LocaleOptions = definedExternally)` to obtain `String`. */
fun Date.toLocaleDateString(locales: Array<String> = definedExternally, options: Date.LocaleOptions = definedExternally): String

/** Use `Date.toLocaleDateString(locales: String, options: Date.LocaleOptions = definedExternally)` to obtain `String`. */
fun Date.toLocaleDateString(locales: String, options: Date.LocaleOptions = definedExternally): String

/** Use `Date.toLocaleString(locales: Array<String> = definedExternally, options: Date.LocaleOptions = definedExternally)` to obtain `String`. */
fun Date.toLocaleString(locales: Array<String> = definedExternally, options: Date.LocaleOptions = definedExternally): String

/** Use `Date.toLocaleString(locales: String, options: Date.LocaleOptions = definedExternally)` to obtain `String`. */
fun Date.toLocaleString(locales: String, options: Date.LocaleOptions = definedExternally): String

/** Use `Date.toLocaleTimeString(locales: Array<String> = definedExternally, options: Date.LocaleOptions = definedExternally)` to obtain `String`. */
fun Date.toLocaleTimeString(locales: Array<String> = definedExternally, options: Date.LocaleOptions = definedExternally): String

/** Use `Date.toLocaleTimeString(locales: String, options: Date.LocaleOptions = definedExternally)` to obtain `String`. */
fun Date.toLocaleTimeString(locales: String, options: Date.LocaleOptions = definedExternally): String

/** Use `Date.toTimeString()` to obtain `String`. */
fun Date.toTimeString(): String

/** Use `Date.toUTCString()` to obtain `String`. */
fun Date.toUTCString(): String

package kotlin.js

/** Exposes the console API to Kotlin. */
val console: Console

/** Use `dateLocaleOptions(init: Date.LocaleOptions.() -> Unit)` to obtain `Date.LocaleOptions`. */
fun dateLocaleOptions(init: Date.LocaleOptions.() -> Unit): Date.LocaleOptions

/** The property that can be used as a placeholder for statements and values that are defined in JavaScript. */
val definedExternally: Nothing

/** Exposes the JavaScript eval function to Kotlin. */
fun eval(expr: String): dynamic

/** Puts the given piece of a JavaScript code right into the calling function. The compiler replaces call to js(...) code with the string constant provided as a parameter. */
fun js(code: String): dynamic

/** Use `JsArray()` to obtain `JsArray<T>`. */
fun <T> JsArray(): JsArray<T>

/** Returns a simple JavaScript object (as Json) using provided key-value pairs as names and values of its properties. */
fun json(vararg pairs: Pair<String, Any?>): Json

/** Function corresponding to JavaScript's typeof operator */
fun jsTypeOf(a: Any?): String

/** Use toDouble() instead. */
fun parseFloat(s: String, radix: Int = definedExternally): Double

/** Use toInt() instead. */
fun parseInt(s: String): Int

/** Use toInt(radix) instead. */
fun parseInt(s: String, radix: Int = definedExternally): Int

/** Exposes the JavaScript undefined property to Kotlin. */
val undefined: Nothing?

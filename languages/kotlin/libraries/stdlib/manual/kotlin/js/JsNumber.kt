package kotlin.js

/** JavaScript primitive number */
typealias JsNumber = Double

/** Use `JsNumber.toDouble()` to obtain `Double`.
 * @see kotlin.js.toDouble */
fun JsNumber.toDouble(): Double

/** Use `JsNumber.toInt()` to obtain `Int`.
 * @see kotlin.js.toInt */
fun JsNumber.toInt(): Int

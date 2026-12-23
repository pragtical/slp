package kotlin.js

/** Use `JsBigInt` from `kotlin.js`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.js/-js-big-int/index.html). */
typealias JsBigInt = Long

/** Use `JsBigInt.toLong()` to obtain `Long`.
 * @see kotlin.js.toLong */
fun JsBigInt.toLong(): Long

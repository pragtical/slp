package kotlin.js

/** Use `Date.Companion.now()` to obtain `Double`. */
fun Date.Companion.now(): Double

/** Use `Date.Companion.parse(dateString: String)` to obtain `Double`. */
fun Date.Companion.parse(dateString: String): Double

/** Use `Date.Companion.UTC(year: Int, month: Int)` to obtain `Double`. */
fun Date.Companion.UTC(year: Int, month: Int): Double

/** Use `Date.Companion.UTC(year: Int, month: Int, day: Int)` to obtain `Double`. */
fun Date.Companion.UTC(year: Int, month: Int, day: Int): Double

/** Use `Date.Companion.UTC(year: Int, month: Int, day: Int, hour: Int)` to obtain `Double`. */
fun Date.Companion.UTC(year: Int, month: Int, day: Int, hour: Int): Double

/** Use `Date.Companion.UTC(year: Int, month: Int, day: Int, hour: Int, minute: Int)` to obtain `Double`. */
fun Date.Companion.UTC(year: Int, month: Int, day: Int, hour: Int, minute: Int): Double

/** Use `Date.Companion.UTC(year: Int, month: Int, day: Int, hour: Int, minute: Int, second: Int)` to obtain `Double`. */
fun Date.Companion.UTC(year: Int, month: Int, day: Int, hour: Int, minute: Int, second: Int): Double

/** Use `Date.Companion.UTC(year: Int, month: Int, day: Int, hour: Int, minute: Int, second: Int, millisecond: Number)` to obtain `Double`. */
fun Date.Companion.UTC(year: Int, month: Int, day: Int, hour: Int, minute: Int, second: Int, millisecond: Number): Double

/** Use `Promise.Companion.all(promise: Array<out Promise<S>>)` to obtain `Promise<Array<out S>>`. */
fun <S> Promise.Companion.all(promise: Array<out Promise<S>>): Promise<Array<out S>>

/** Use `Promise.Companion.all(promise: JsArray<out Promise<S>>)` to obtain `Promise<JsArray<out S>>`. */
fun <S : JsAny?> Promise.Companion.all(promise: JsArray<out Promise<S>>): Promise<JsArray<out S>>

/** Use `Promise.Companion.race(promise: Array<out Promise<S>>)` to obtain `Promise<S>`. */
fun <S> Promise.Companion.race(promise: Array<out Promise<S>>): Promise<S>

/** Use `Promise.Companion.race(promise: JsArray<out Promise<S>>)` to obtain `Promise<S>`. */
fun <S : JsAny?> Promise.Companion.race(promise: JsArray<out Promise<S>>): Promise<S>

/** Use `Promise.Companion.reject(e: Throwable)` to obtain `Promise<Nothing>`. */
fun Promise.Companion.reject(e: Throwable): Promise<Nothing>

/** Use `Promise.Companion.reject(e: JsAny)` to obtain `Promise<Nothing>`. */
fun Promise.Companion.reject(e: JsAny): Promise<Nothing>

/** Use `Promise.Companion.resolve(e: S)` to obtain `Promise<S>`. */
fun <S> Promise.Companion.resolve(e: S): Promise<S>

/** Use `Promise.Companion.resolve(e: Promise<S>)` to obtain `Promise<S>`. */
fun <S> Promise.Companion.resolve(e: Promise<S>): Promise<S>

/** Use `Promise.Companion.resolve(e: S)` to obtain `Promise<S>`. */
fun <S : JsAny?> Promise.Companion.resolve(e: S): Promise<S>

/** Use `Promise.Companion.resolve(e: Promise<S>)` to obtain `Promise<S>`. */
fun <S : JsAny?> Promise.Companion.resolve(e: Promise<S>): Promise<S>

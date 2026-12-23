package kotlin.js

/** Exposes the JavaScript Promise object to Kotlin. */
class Promise<out T> {
}

/** Use `Promise.catch(onRejected: (Throwable) -> S)` to obtain `Promise<S>`. */
fun <S> Promise.catch(onRejected: (Throwable) -> S): Promise<S>

/** Use `Promise.catch(onRejected: (JsAny) -> S)` to obtain `Promise<S>`. */
fun <S : JsAny?> Promise.catch(onRejected: (JsAny) -> S): Promise<S>

/** Use `Promise.Companion` from `kotlin.js`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.js/-promise/-companion/index.html). */
object Promise.Companion {
}

/** Use `Promise.finally(onFinally: () -> Unit)` to obtain `Promise<T>`. */
fun Promise.finally(onFinally: () -> Unit): Promise<T>

/** Construct `Promise` with `Promise(executor: (resolve: (T) -> Unit, reject: (Throwable) -> Unit) -> Unit)`. */
class Promise(executor: (resolve: (T) -> Unit, reject: (Throwable) -> Unit) -> Unit) {
}

/** Construct `Promise` with `Promise(executor: (resolve: (T) -> Unit, reject: (JsAny) -> Unit) -> Unit)`. */
class Promise(executor: (resolve: (T) -> Unit, reject: (JsAny) -> Unit) -> Unit) {
}

/** Use `Promise.then(onFulfilled: (T) -> S?)` to obtain `Promise<S>`. */
fun <S> Promise.then(onFulfilled: (T) -> S?): Promise<S>

/** Use `Promise.then(onFulfilled: (T) -> S?, onRejected: (Throwable) -> S?)` to obtain `Promise<S>`. */
fun <S> Promise.then(onFulfilled: (T) -> S?, onRejected: (Throwable) -> S?): Promise<S>

/** Use `Promise.then(onFulfilled: (T) -> S?)` to obtain `Promise<S>`. */
fun <S : JsAny?> Promise.then(onFulfilled: (T) -> S?): Promise<S>

/** Use `Promise.then(onFulfilled: (T) -> S?, onRejected: (JsAny) -> S?)` to obtain `Promise<S>`. */
fun <S : JsAny?> Promise.then(onFulfilled: (T) -> S?, onRejected: (JsAny) -> S?): Promise<S>

/** Use `Promise<Promise<T>>.then(noinline onFulfilled: (T) -> S?)` to obtain `Promise<S>`.
 * @see kotlin.js.then */
fun <T, S> Promise<Promise<T>>.then(noinline onFulfilled: (T) -> S?): Promise<S>

/** Use `Promise<Promise<T>>.then(noinline onFulfilled: (T) -> S?, noinline onRejected: (Throwable) -> S?)` to obtain `Promise<S>`.
 * @see kotlin.js.then */
fun <T, S> Promise<Promise<T>>.then(noinline onFulfilled: (T) -> S?, noinline onRejected: (Throwable) -> S?): Promise<S>

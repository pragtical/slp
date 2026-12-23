package kotlin.native.concurrent

/** Use 'waitForMultipleFutures' top-level function instead
 * @see kotlin.native.concurrent.waitForMultipleFutures */
fun <T> Collection<Future<T>>.waitForMultipleFutures(millis: Int): Set<Future<T>>

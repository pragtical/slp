package kotlin.concurrent

/** Executes the given action under the read lock of this lock.
 * @see kotlin.concurrent.read */
fun <T> ReentrantReadWriteLock.read(action: () -> T): T

/** Executes the given action under the write lock of this lock.
 * @see kotlin.concurrent.write */
fun <T> ReentrantReadWriteLock.write(action: () -> T): T

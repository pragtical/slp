package kotlin.concurrent

/** Executes the given action under this lock.
 * @see kotlin.concurrent.withLock */
fun <T> Lock.withLock(action: () -> T): T

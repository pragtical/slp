package kotlin.coroutines.debug

/** A Throwable that is aware of stacktrace recovery and explicitly supports a procedure for copying it. */
interface StackTraceRecoverable<T : Throwable, StackTraceRecoverable<T>> : Throwable, StackTraceRecoverable<T>> {
}

/** Creates a copy of this for stacktrace recovery. */
fun StackTraceRecoverable.copyForStackTraceRecovery(): T?

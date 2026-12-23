package kotlin.native.runtime

/** Note: this API is unstable and may change in any release. */
object Debugging {
}

/** Dump memory in binary format to the given POSIX file descriptor and returns success flag. */
fun Debugging.dumpMemory(fd: Long): Boolean

/** Checked deinitialization is deprecated. */
var Debugging.forceCheckedShutdown: Boolean

/** Whether the current thread's state allows running Kotlin code. */
val Debugging.isThreadStateRunnable: Boolean

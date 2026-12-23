package kotlin.concurrent

/** A kotlinx.cinterop.NativePtr value that is always updated atomically. For additional details about atomicity guarantees for reads and writes see kotlin.concurrent.Volatile. */
class AtomicNativePtr {
}

/** Creates a new AtomicNativePtr initialized with the specified value. */
class AtomicNativePtr(value: NativePtr) {
}

/** Atomically sets the value to the given new value if the current value equals the expected value and returns the old value in any case. */
fun AtomicNativePtr.compareAndExchange(expected: NativePtr, newValue: NativePtr): NativePtr

/** Atomically sets the value to the given new value if the current value equals the expected value, returns true if the operation was successful and false only if the current value was not equal to the expected value. */
fun AtomicNativePtr.compareAndSet(expected: NativePtr, newValue: NativePtr): Boolean

/** Atomically sets the value to the given new value and returns the old value. */
fun AtomicNativePtr.getAndSet(newValue: NativePtr): NativePtr

/** Returns the string representation of the current value. */
fun AtomicNativePtr.toString(): String

/** Use `AtomicNativePtr.value` to obtain `NativePtr`. */
var AtomicNativePtr.value: NativePtr

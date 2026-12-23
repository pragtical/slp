package kotlin.native.concurrent

/** Use kotlin.concurrent.atomics.AtomicNativePtr instead. */
class AtomicNativePtr {
}

/** Construct `AtomicNativePtr` with `AtomicNativePtr(value: NativePtr)`. */
class AtomicNativePtr(value: NativePtr) {
}

/** Atomically sets the value to the given new value if the current value equals the expected value, returns true if the operation was successful and false only if the current value was not equal to the expected value. */
fun AtomicNativePtr.compareAndSet(expected: NativePtr, newValue: NativePtr): Boolean

/** Atomically sets the value to the given new value if the current value equals the expected value and returns the old value in any case. */
fun AtomicNativePtr.compareAndSwap(expected: NativePtr, newValue: NativePtr): NativePtr

/** Atomically sets the value to the given new value and returns the old value. */
fun AtomicNativePtr.getAndSet(newValue: NativePtr): NativePtr

/** Returns the string representation of this object. */
fun AtomicNativePtr.toString(): String

/** Use `AtomicNativePtr.value` to obtain `NativePtr`. */
var AtomicNativePtr.value: NativePtr

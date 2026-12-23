package kotlin.concurrent.atomics

/** A kotlinx.cinterop.NativePtr that may be updated atomically. */
class AtomicNativePtr {
}

/** Creates a new AtomicNativePtr initialized with the specified value. */
class AtomicNativePtr(value: NativePtr) {
}

/** Atomically stores the given new value into this AtomicNativePtr if the current value equals the expected value and returns the old value in any case. */
fun AtomicNativePtr.compareAndExchange(expectedValue: NativePtr, newValue: NativePtr): NativePtr

/** Atomically stores the given new value into this AtomicNativePtr if the current value equals the expected value, returns true if the operation was successful and false only if the current value was not equal to the expected value. */
fun AtomicNativePtr.compareAndSet(expectedValue: NativePtr, newValue: NativePtr): Boolean

/** Atomically stores the given new value into this AtomicNativePtr and returns the old value. */
fun AtomicNativePtr.exchange(newValue: NativePtr): NativePtr

/** Use exchange(newValue: NativePtr) instead. */
fun AtomicNativePtr.getAndSet(newValue: NativePtr): NativePtr

/** Atomically loads the value from this AtomicNativePtr. */
fun AtomicNativePtr.load(): NativePtr

/** Atomically stores the new value into this AtomicNativePtr. */
fun AtomicNativePtr.store(newValue: NativePtr): Unit

/** Returns the string representation of the underlying NativePtr. */
fun AtomicNativePtr.toString(): String

/** Use `AtomicNativePtr.value` to obtain `NativePtr`. */
var AtomicNativePtr.value: NativePtr

/** Atomically updates the value of this AtomicNativePtr with the value obtained by calling the transform function on the current value and returns the value replaced by the updated one.
 * @see kotlin.concurrent.atomics.fetchAndUpdate */
fun AtomicNativePtr.fetchAndUpdate(transform: (NativePtr) -> NativePtr): NativePtr

/** Atomically updates the value of this AtomicNativePtr with the value obtained by calling the transform function on the current value.
 * @see kotlin.concurrent.atomics.update */
fun AtomicNativePtr.update(transform: (NativePtr) -> NativePtr): Unit

/** Atomically updates the value of this AtomicNativePtr with the value obtained by calling the transform function on the current value and returns the new value.
 * @see kotlin.concurrent.atomics.updateAndFetch */
fun AtomicNativePtr.updateAndFetch(transform: (NativePtr) -> NativePtr): NativePtr

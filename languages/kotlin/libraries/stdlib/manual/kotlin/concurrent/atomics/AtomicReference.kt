package kotlin.concurrent.atomics

/** Casts the given AtomicReference instance to java.util.concurrent.atomic.AtomicReference.
 * @see kotlin.concurrent.atomics.asJavaAtomic */
fun <T> AtomicReference<T>.asJavaAtomic(): AtomicReference<T>

/** Casts the given java.util.concurrent.atomic.AtomicReference instance to AtomicReference.
 * @see kotlin.concurrent.atomics.asKotlinAtomic */
fun <T> AtomicReference<T>.asKotlinAtomic(): AtomicReference<T>

/** An object reference that may be updated atomically. */
class AtomicReference<T> {
}

/** Creates a new AtomicReference initialized with the specified value. */
class AtomicReference(value: T) {
}

/** Atomically stores the given new value into this AtomicReference if the current value equals the expected value and returns the old value in any case. */
fun AtomicReference.compareAndExchange(expectedValue: T, newValue: T): T

/** Atomically stores the given new value into this AtomicReference if the current value equals the expected value, returns true if the operation was successful and false only if the current value was not equal to the expected value. */
fun AtomicReference.compareAndSet(expectedValue: T, newValue: T): Boolean

/** Atomically stores the given new value into this AtomicReference. and returns the old value. */
fun AtomicReference.exchange(newValue: T): T

/** Use exchange(newValue: T) instead. */
fun AtomicReference.getAndSet(newValue: T): T

/** Atomically loads the value from this AtomicReference. */
fun AtomicReference.load(): T

/** Atomically stores the new value into this AtomicReference. */
fun AtomicReference.store(newValue: T): Unit

/** Returns the string representation of the underlying object. */
fun AtomicReference.toString(): String

/** Use `AtomicReference.value` to obtain `T`. */
var AtomicReference.value: T

/** Atomically updates the value of this AtomicReference with the value obtained by calling the transform function on the current value and returns the value replaced by the updated one.
 * @see kotlin.concurrent.atomics.fetchAndUpdate */
fun <T> AtomicReference<T>.fetchAndUpdate(transform: (T) -> T): T

/** Atomically updates the value of this AtomicReference with the value obtained by calling the transform function on the current value.
 * @see kotlin.concurrent.atomics.update */
fun <T> AtomicReference<T>.update(transform: (T) -> T): Unit

/** Atomically updates the value of this AtomicReference with the value obtained by calling the transform function on the current value and returns the new value.
 * @see kotlin.concurrent.atomics.updateAndFetch */
fun <T> AtomicReference<T>.updateAndFetch(transform: (T) -> T): T

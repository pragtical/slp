import java.util.concurrent.atomic.AtomicLongFieldUpdater;

/**
 * A reflection-based utility that enables atomic updates to designated non-static `volatile long` fields of designated classes, providing a subset of the functionality of class `VarHandle` that should be used instead.
 */
public class AtomicLongFieldUpdater {

  /**
   * Creates and returns an updater for objects with the given field.
   * @param tclass the class of the objects holding the field
   * @param fieldName the name of the field to be updated
   * @return the updater
   * @throws IllegalArgumentException if the field is not a volatile long type
   * @throws RuntimeException with a nested reflection-based exception if the class does not hold field or is the wrong type, or the field is inaccessible to the caller according to Java language access control
   */
  public static AtomicLongFieldUpdater<U> newUpdater(Class<U> tclass, String fieldName);

  /**
   * Atomically sets the field of the given object managed by this updater to the given updated value if the current value `==` the expected value.
   * @param obj An object whose field to conditionally set
   * @param expect the expected value
   * @param update the new value
   * @return `true` if successful
   */
  public boolean compareAndSet(T obj, long expect, long update);

  /**
   * Atomically sets the field of the given object managed by this updater to the given updated value if the current value `==` the expected value.
   * @param obj An object whose field to conditionally set
   * @param expect the expected value
   * @param update the new value
   * @return `true` if successful
   */
  public boolean weakCompareAndSet(T obj, long expect, long update);

  /**
   * Sets the field of the given object managed by this updater to the given updated value.
   * @param obj An object whose field to set
   * @param newValue the new value
   */
  public void set(T obj, long newValue);

  /**
   * Eventually sets the field of the given object managed by this updater to the given updated value.
   * @param obj An object whose field to set
   * @param newValue the new value
   */
  public void lazySet(T obj, long newValue);

  /**
   * Returns the current value held in the field of the given object managed by this updater.
   * @param obj An object whose field to get
   * @return the current value
   */
  public long get(T obj);

  /**
   * Atomically sets the field of the given object managed by this updater to the given value and returns the old value.
   * @param obj An object whose field to get and set
   * @param newValue the new value
   * @return the previous value
   */
  public long getAndSet(T obj, long newValue);

  /**
   * Atomically increments by one the current value of the field of the given object managed by this updater.
   * @param obj An object whose field to get and set
   * @return the previous value
   */
  public long getAndIncrement(T obj);

  /**
   * Atomically decrements by one the current value of the field of the given object managed by this updater.
   * @param obj An object whose field to get and set
   * @return the previous value
   */
  public long getAndDecrement(T obj);

  /**
   * Atomically adds the given value to the current value of the field of the given object managed by this updater.
   * @param obj An object whose field to get and set
   * @param delta the value to add
   * @return the previous value
   */
  public long getAndAdd(T obj, long delta);

  /**
   * Atomically increments by one the current value of the field of the given object managed by this updater.
   * @param obj An object whose field to get and set
   * @return the updated value
   */
  public long incrementAndGet(T obj);

  /**
   * Atomically decrements by one the current value of the field of the given object managed by this updater.
   * @param obj An object whose field to get and set
   * @return the updated value
   */
  public long decrementAndGet(T obj);

  /**
   * Atomically adds the given value to the current value of the field of the given object managed by this updater.
   * @param obj An object whose field to get and set
   * @param delta the value to add
   * @return the updated value
   */
  public long addAndGet(T obj, long delta);

  /**
   * Atomically updates (with memory effects as specified by `VarHandle#compareAndSet`) the field of the given object managed by this updater with the results of applying the given function, returning the previous value.
   * @param obj An object whose field to get and set
   * @param updateFunction a side-effect-free function
   * @return the previous value
   */
  public long getAndUpdate(T obj, LongUnaryOperator updateFunction);

  /**
   * Atomically updates (with memory effects as specified by `VarHandle#compareAndSet`) the field of the given object managed by this updater with the results of applying the given function, returning the updated value.
   * @param obj An object whose field to get and set
   * @param updateFunction a side-effect-free function
   * @return the updated value
   */
  public long updateAndGet(T obj, LongUnaryOperator updateFunction);

  /**
   * Atomically updates (with memory effects as specified by `VarHandle#compareAndSet`) the field of the given object managed by this updater with the results of applying the given function to the current and given values, returning the previous value.
   * @param obj An object whose field to get and set
   * @param x the update value
   * @param accumulatorFunction a side-effect-free function of two arguments
   * @return the previous value
   */
  public long getAndAccumulate(T obj, long x, LongBinaryOperator accumulatorFunction);

  /**
   * Atomically updates (with memory effects as specified by `VarHandle#compareAndSet`) the field of the given object managed by this updater with the results of applying the given function to the current and given values, returning the updated value.
   * @param obj An object whose field to get and set
   * @param x the update value
   * @param accumulatorFunction a side-effect-free function of two arguments
   * @return the updated value
   */
  public long accumulateAndGet(T obj, long x, LongBinaryOperator accumulatorFunction);
}

import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;

/**
 * A reflection-based utility that enables atomic updates to designated non-static `volatile` reference fields of designated classes, providing a subset of the functionality of class `VarHandle` that should be used instead.
 */
public class AtomicReferenceFieldUpdater {

  /**
   * Creates and returns an updater for objects with the given field.
   * @param tclass the class of the objects holding the field
   * @param vclass the class of the field
   * @param fieldName the name of the field to be updated
   * @return the updater
   * @throws ClassCastException if the field is of the wrong type
   * @throws IllegalArgumentException if the field is not volatile
   * @throws RuntimeException with a nested reflection-based exception if the class does not hold field or is the wrong type, or the field is inaccessible to the caller according to Java language access control
   */
  public static AtomicReferenceFieldUpdater<U, W> newUpdater(Class<U> tclass, Class<W> vclass, String fieldName);

  /**
   * Atomically sets the field of the given object managed by this updater to the given updated value if the current value `==` the expected value.
   * @param obj An object whose field to conditionally set
   * @param expect the expected value
   * @param update the new value
   * @return `true` if successful
   */
  public boolean compareAndSet(T obj, V expect, V update);

  /**
   * Atomically sets the field of the given object managed by this updater to the given updated value if the current value `==` the expected value.
   * @param obj An object whose field to conditionally set
   * @param expect the expected value
   * @param update the new value
   * @return `true` if successful
   */
  public boolean weakCompareAndSet(T obj, V expect, V update);

  /**
   * Sets the field of the given object managed by this updater to the given updated value.
   * @param obj An object whose field to set
   * @param newValue the new value
   */
  public void set(T obj, V newValue);

  /**
   * Eventually sets the field of the given object managed by this updater to the given updated value.
   * @param obj An object whose field to set
   * @param newValue the new value
   */
  public void lazySet(T obj, V newValue);

  /**
   * Returns the current value held in the field of the given object managed by this updater.
   * @param obj An object whose field to get
   * @return the current value
   */
  public V get(T obj);

  /**
   * Atomically sets the field of the given object managed by this updater to the given value and returns the old value.
   * @param obj An object whose field to get and set
   * @param newValue the new value
   * @return the previous value
   */
  public V getAndSet(T obj, V newValue);

  /**
   * Atomically updates (with memory effects as specified by `VarHandle#compareAndSet`) the field of the given object managed by this updater with the results of applying the given function, returning the previous value.
   * @param obj An object whose field to get and set
   * @param updateFunction a side-effect-free function
   * @return the previous value
   */
  public V getAndUpdate(T obj, UnaryOperator<V> updateFunction);

  /**
   * Atomically updates (with memory effects as specified by `VarHandle#compareAndSet`) the field of the given object managed by this updater with the results of applying the given function, returning the updated value.
   * @param obj An object whose field to get and set
   * @param updateFunction a side-effect-free function
   * @return the updated value
   */
  public V updateAndGet(T obj, UnaryOperator<V> updateFunction);

  /**
   * Atomically updates (with memory effects as specified by `VarHandle#compareAndSet`) the field of the given object managed by this updater with the results of applying the given function to the current and given values, returning the previous value.
   * @param obj An object whose field to get and set
   * @param x the update value
   * @param accumulatorFunction a side-effect-free function of two arguments
   * @return the previous value
   */
  public V getAndAccumulate(T obj, V x, BinaryOperator<V> accumulatorFunction);

  /**
   * Atomically updates (with memory effects as specified by `VarHandle#compareAndSet`) the field of the given object managed by this updater with the results of applying the given function to the current and given values, returning the updated value.
   * @param obj An object whose field to get and set
   * @param x the update value
   * @param accumulatorFunction a side-effect-free function of two arguments
   * @return the updated value
   */
  public V accumulateAndGet(T obj, V x, BinaryOperator<V> accumulatorFunction);
}

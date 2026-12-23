import java.util.concurrent.atomic.AtomicReference;

/**
 * An object reference that may be updated atomically.
 */
public class AtomicReference extends Serializable {

  /**
   * Creates a new AtomicReference with the given initial value.
   * @param initialValue the initial value
   */
  public AtomicReference(V initialValue);

  /**
   * Creates a new AtomicReference with null initial value.
   */
  public AtomicReference();

  /**
   * Returns the current value, with memory effects as specified by `VarHandle#getVolatile`.
   * @return the current value
   */
  public V get();

  /**
   * Sets the value to `newValue`, with memory effects as specified by `VarHandle#setVolatile`.
   * @param newValue the new value
   */
  public void set(V newValue);

  /**
   * Sets the value to `newValue`, with memory effects as specified by `VarHandle#setRelease`.
   * @param newValue the new value
   */
  public void lazySet(V newValue);

  /**
   * Atomically sets the value to `newValue` if the current value `== expectedValue`, with memory effects as specified by `VarHandle#compareAndSet`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful. False return indicates that the actual value was not equal to the expected value.
   */
  public boolean compareAndSet(V expectedValue, V newValue);

  /**
   * Possibly atomically sets the value to `newValue` if the current value `== expectedValue`, with memory effects as specified by `VarHandle#weakCompareAndSetPlain`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful
   */
  public boolean weakCompareAndSet(V expectedValue, V newValue);

  /**
   * Possibly atomically sets the value to `newValue` if the current value `== expectedValue`, with memory effects as specified by `VarHandle#weakCompareAndSetPlain`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful
   */
  public boolean weakCompareAndSetPlain(V expectedValue, V newValue);

  /**
   * Atomically sets the value to `newValue` and returns the old value, with memory effects as specified by `VarHandle#getAndSet`.
   * @param newValue the new value
   * @return the previous value
   */
  public V getAndSet(V newValue);

  /**
   * Atomically updates (with memory effects as specified by `VarHandle#compareAndSet`) the current value with the results of applying the given function, returning the previous value.
   * @param updateFunction a side-effect-free function
   * @return the previous value
   */
  public V getAndUpdate(UnaryOperator<V> updateFunction);

  /**
   * Atomically updates (with memory effects as specified by `VarHandle#compareAndSet`) the current value with the results of applying the given function, returning the updated value.
   * @param updateFunction a side-effect-free function
   * @return the updated value
   */
  public V updateAndGet(UnaryOperator<V> updateFunction);

  /**
   * Atomically updates (with memory effects as specified by `VarHandle#compareAndSet`) the current value with the results of applying the given function to the current and given values, returning the previous value.
   * @param x the update value
   * @param accumulatorFunction a side-effect-free function of two arguments
   * @return the previous value
   */
  public V getAndAccumulate(V x, BinaryOperator<V> accumulatorFunction);

  /**
   * Atomically updates (with memory effects as specified by `VarHandle#compareAndSet`) the current value with the results of applying the given function to the current and given values, returning the updated value.
   * @param x the update value
   * @param accumulatorFunction a side-effect-free function of two arguments
   * @return the updated value
   */
  public V accumulateAndGet(V x, BinaryOperator<V> accumulatorFunction);

  /**
   * Returns the String representation of the current value.
   */
  public String toString();

  /**
   * Returns the current value, with memory semantics of reading as if the variable was declared non-`volatile`.
   * @return the value
   */
  public V getPlain();

  /**
   * Sets the value to `newValue`, with memory semantics of setting as if the variable was declared non-`volatile` and non-`final`.
   * @param newValue the new value
   */
  public void setPlain(V newValue);

  /**
   * Returns the current value, with memory effects as specified by `VarHandle#getOpaque`.
   * @return the value
   */
  public V getOpaque();

  /**
   * Sets the value to `newValue`, with memory effects as specified by `VarHandle#setOpaque`.
   * @param newValue the new value
   */
  public void setOpaque(V newValue);

  /**
   * Returns the current value, with memory effects as specified by `VarHandle#getAcquire`.
   * @return the value
   */
  public V getAcquire();

  /**
   * Sets the value to `newValue`, with memory effects as specified by `VarHandle#setRelease`.
   * @param newValue the new value
   */
  public void setRelease(V newValue);

  /**
   * Atomically sets the value to `newValue` if the current value, referred to as the witness value, `== expectedValue`, with memory effects as specified by `VarHandle#compareAndExchange`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return the witness value, which will be the same as the expected value if successful
   */
  public V compareAndExchange(V expectedValue, V newValue);

  /**
   * Atomically sets the value to `newValue` if the current value, referred to as the witness value, `== expectedValue`, with memory effects as specified by `VarHandle#compareAndExchangeAcquire`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return the witness value, which will be the same as the expected value if successful
   */
  public V compareAndExchangeAcquire(V expectedValue, V newValue);

  /**
   * Atomically sets the value to `newValue` if the current value, referred to as the witness value, `== expectedValue`, with memory effects as specified by `VarHandle#compareAndExchangeRelease`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return the witness value, which will be the same as the expected value if successful
   */
  public V compareAndExchangeRelease(V expectedValue, V newValue);

  /**
   * Possibly atomically sets the value to `newValue` if the current value `== expectedValue`, with memory effects as specified by `VarHandle#weakCompareAndSet`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful
   */
  public boolean weakCompareAndSetVolatile(V expectedValue, V newValue);

  /**
   * Possibly atomically sets the value to `newValue` if the current value `== expectedValue`, with memory effects as specified by `VarHandle#weakCompareAndSetAcquire`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful
   */
  public boolean weakCompareAndSetAcquire(V expectedValue, V newValue);

  /**
   * Possibly atomically sets the value to `newValue` if the current value `== expectedValue`, with memory effects as specified by `VarHandle#weakCompareAndSetRelease`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful
   */
  public boolean weakCompareAndSetRelease(V expectedValue, V newValue);
}

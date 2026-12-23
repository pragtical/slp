import java.util.concurrent.atomic.AtomicLong;

/**
 * A `long` value that may be updated atomically.
 */
public class AtomicLong extends Number, Serializable {

  /**
   * Creates a new AtomicLong with the given initial value.
   * @param initialValue the initial value
   */
  public AtomicLong(long initialValue);

  /**
   * Creates a new AtomicLong with initial value `0`.
   */
  public AtomicLong();

  /**
   * Returns the current value, with memory effects as specified by `VarHandle#getVolatile`.
   * @return the current value
   */
  public long get();

  /**
   * Sets the value to `newValue`, with memory effects as specified by `VarHandle#setVolatile`.
   * @param newValue the new value
   */
  public void set(long newValue);

  /**
   * Sets the value to `newValue`, with memory effects as specified by `VarHandle#setRelease`.
   * @param newValue the new value
   */
  public void lazySet(long newValue);

  /**
   * Atomically sets the value to `newValue` and returns the old value, with memory effects as specified by `VarHandle#getAndSet`.
   * @param newValue the new value
   * @return the previous value
   */
  public long getAndSet(long newValue);

  /**
   * Atomically sets the value to `newValue` if the current value `== expectedValue`, with memory effects as specified by `VarHandle#compareAndSet`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful. False return indicates that the actual value was not equal to the expected value.
   */
  public boolean compareAndSet(long expectedValue, long newValue);

  /**
   * Possibly atomically sets the value to `newValue` if the current value `== expectedValue`, with memory effects as specified by `VarHandle#weakCompareAndSetPlain`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful
   */
  public boolean weakCompareAndSet(long expectedValue, long newValue);

  /**
   * Possibly atomically sets the value to `newValue` if the current value `== expectedValue`, with memory effects as specified by `VarHandle#weakCompareAndSetPlain`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful
   */
  public boolean weakCompareAndSetPlain(long expectedValue, long newValue);

  /**
   * Atomically increments the current value, with memory effects as specified by `VarHandle#getAndAdd`.
   * @return the previous value
   */
  public long getAndIncrement();

  /**
   * Atomically decrements the current value, with memory effects as specified by `VarHandle#getAndAdd`.
   * @return the previous value
   */
  public long getAndDecrement();

  /**
   * Atomically adds the given value to the current value, with memory effects as specified by `VarHandle#getAndAdd`.
   * @param delta the value to add
   * @return the previous value
   */
  public long getAndAdd(long delta);

  /**
   * Atomically increments the current value, with memory effects as specified by `VarHandle#getAndAdd`.
   * @return the updated value
   */
  public long incrementAndGet();

  /**
   * Atomically decrements the current value, with memory effects as specified by `VarHandle#getAndAdd`.
   * @return the updated value
   */
  public long decrementAndGet();

  /**
   * Atomically adds the given value to the current value, with memory effects as specified by `VarHandle#getAndAdd`.
   * @param delta the value to add
   * @return the updated value
   */
  public long addAndGet(long delta);

  /**
   * Atomically updates (with memory effects as specified by `VarHandle#compareAndSet`) the current value with the results of applying the given function, returning the previous value.
   * @param updateFunction a side-effect-free function
   * @return the previous value
   */
  public long getAndUpdate(LongUnaryOperator updateFunction);

  /**
   * Atomically updates (with memory effects as specified by `VarHandle#compareAndSet`) the current value with the results of applying the given function, returning the updated value.
   * @param updateFunction a side-effect-free function
   * @return the updated value
   */
  public long updateAndGet(LongUnaryOperator updateFunction);

  /**
   * Atomically updates (with memory effects as specified by `VarHandle#compareAndSet`) the current value with the results of applying the given function to the current and given values, returning the previous value.
   * @param x the update value
   * @param accumulatorFunction a side-effect-free function of two arguments
   * @return the previous value
   */
  public long getAndAccumulate(long x, LongBinaryOperator accumulatorFunction);

  /**
   * Atomically updates (with memory effects as specified by `VarHandle#compareAndSet`) the current value with the results of applying the given function to the current and given values, returning the updated value.
   * @param x the update value
   * @param accumulatorFunction a side-effect-free function of two arguments
   * @return the updated value
   */
  public long accumulateAndGet(long x, LongBinaryOperator accumulatorFunction);

  /**
   * Returns the String representation of the current value.
   */
  public String toString();

  /**
   * Returns the current value of this `AtomicLong` as an `int` after a narrowing primitive conversion, with memory effects as specified by `VarHandle#getVolatile`.
   */
  public int intValue();

  /**
   * Returns the current value of this `AtomicLong` as a `long`, with memory effects as specified by `VarHandle#getVolatile`.
   */
  public long longValue();

  /**
   * Returns the current value of this `AtomicLong` as a `float` after a widening primitive conversion, with memory effects as specified by `VarHandle#getVolatile`.
   */
  public float floatValue();

  /**
   * Returns the current value of this `AtomicLong` as a `double` after a widening primitive conversion, with memory effects as specified by `VarHandle#getVolatile`.
   */
  public double doubleValue();

  /**
   * Returns the current value, with memory semantics of reading as if the variable was declared non-`volatile`.
   * @return the value
   */
  public long getPlain();

  /**
   * Sets the value to `newValue`, with memory semantics of setting as if the variable was declared non-`volatile` and non-`final`.
   * @param newValue the new value
   */
  public void setPlain(long newValue);

  /**
   * Returns the current value, with memory effects as specified by `VarHandle#getOpaque`.
   * @return the value
   */
  public long getOpaque();

  /**
   * Sets the value to `newValue`, with memory effects as specified by `VarHandle#setOpaque`.
   * @param newValue the new value
   */
  public void setOpaque(long newValue);

  /**
   * Returns the current value, with memory effects as specified by `VarHandle#getAcquire`.
   * @return the value
   */
  public long getAcquire();

  /**
   * Sets the value to `newValue`, with memory effects as specified by `VarHandle#setRelease`.
   * @param newValue the new value
   */
  public void setRelease(long newValue);

  /**
   * Atomically sets the value to `newValue` if the current value, referred to as the witness value, `== expectedValue`, with memory effects as specified by `VarHandle#compareAndExchange`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return the witness value, which will be the same as the expected value if successful
   */
  public long compareAndExchange(long expectedValue, long newValue);

  /**
   * Atomically sets the value to `newValue` if the current value, referred to as the witness value, `== expectedValue`, with memory effects as specified by `VarHandle#compareAndExchangeAcquire`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return the witness value, which will be the same as the expected value if successful
   */
  public long compareAndExchangeAcquire(long expectedValue, long newValue);

  /**
   * Atomically sets the value to `newValue` if the current value, referred to as the witness value, `== expectedValue`, with memory effects as specified by `VarHandle#compareAndExchangeRelease`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return the witness value, which will be the same as the expected value if successful
   */
  public long compareAndExchangeRelease(long expectedValue, long newValue);

  /**
   * Possibly atomically sets the value to `newValue` if the current value `== expectedValue`, with memory effects as specified by `VarHandle#weakCompareAndSet`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful
   */
  public boolean weakCompareAndSetVolatile(long expectedValue, long newValue);

  /**
   * Possibly atomically sets the value to `newValue` if the current value `== expectedValue`, with memory effects as specified by `VarHandle#weakCompareAndSetAcquire`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful
   */
  public boolean weakCompareAndSetAcquire(long expectedValue, long newValue);

  /**
   * Possibly atomically sets the value to `newValue` if the current value `== expectedValue`, with memory effects as specified by `VarHandle#weakCompareAndSetRelease`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful
   */
  public boolean weakCompareAndSetRelease(long expectedValue, long newValue);
}

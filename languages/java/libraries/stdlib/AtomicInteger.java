import java.util.concurrent.atomic.AtomicInteger;

/**
 * An `int` value that may be updated atomically.
 */
public class AtomicInteger extends Number, Serializable {

  /**
   * Creates a new AtomicInteger with the given initial value.
   * @param initialValue the initial value
   */
  public AtomicInteger(int initialValue);

  /**
   * Creates a new AtomicInteger with initial value `0`.
   */
  public AtomicInteger();

  /**
   * Returns the current value, with memory effects as specified by `VarHandle#getVolatile`.
   * @return the current value
   */
  public int get();

  /**
   * Sets the value to `newValue`, with memory effects as specified by `VarHandle#setVolatile`.
   * @param newValue the new value
   */
  public void set(int newValue);

  /**
   * Sets the value to `newValue`, with memory effects as specified by `VarHandle#setRelease`.
   * @param newValue the new value
   */
  public void lazySet(int newValue);

  /**
   * Atomically sets the value to `newValue` and returns the old value, with memory effects as specified by `VarHandle#getAndSet`.
   * @param newValue the new value
   * @return the previous value
   */
  public int getAndSet(int newValue);

  /**
   * Atomically sets the value to `newValue` if the current value `== expectedValue`, with memory effects as specified by `VarHandle#compareAndSet`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful. False return indicates that the actual value was not equal to the expected value.
   */
  public boolean compareAndSet(int expectedValue, int newValue);

  /**
   * Possibly atomically sets the value to `newValue` if the current value `== expectedValue`, with memory effects as specified by `VarHandle#weakCompareAndSetPlain`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful
   */
  public boolean weakCompareAndSet(int expectedValue, int newValue);

  /**
   * Possibly atomically sets the value to `newValue` if the current value `== expectedValue`, with memory effects as specified by `VarHandle#weakCompareAndSetPlain`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful
   */
  public boolean weakCompareAndSetPlain(int expectedValue, int newValue);

  /**
   * Atomically increments the current value, with memory effects as specified by `VarHandle#getAndAdd`.
   * @return the previous value
   */
  public int getAndIncrement();

  /**
   * Atomically decrements the current value, with memory effects as specified by `VarHandle#getAndAdd`.
   * @return the previous value
   */
  public int getAndDecrement();

  /**
   * Atomically adds the given value to the current value, with memory effects as specified by `VarHandle#getAndAdd`.
   * @param delta the value to add
   * @return the previous value
   */
  public int getAndAdd(int delta);

  /**
   * Atomically increments the current value, with memory effects as specified by `VarHandle#getAndAdd`.
   * @return the updated value
   */
  public int incrementAndGet();

  /**
   * Atomically decrements the current value, with memory effects as specified by `VarHandle#getAndAdd`.
   * @return the updated value
   */
  public int decrementAndGet();

  /**
   * Atomically adds the given value to the current value, with memory effects as specified by `VarHandle#getAndAdd`.
   * @param delta the value to add
   * @return the updated value
   */
  public int addAndGet(int delta);

  /**
   * Atomically updates (with memory effects as specified by `VarHandle#compareAndSet`) the current value with the results of applying the given function, returning the previous value.
   * @param updateFunction a side-effect-free function
   * @return the previous value
   */
  public int getAndUpdate(IntUnaryOperator updateFunction);

  /**
   * Atomically updates (with memory effects as specified by `VarHandle#compareAndSet`) the current value with the results of applying the given function, returning the updated value.
   * @param updateFunction a side-effect-free function
   * @return the updated value
   */
  public int updateAndGet(IntUnaryOperator updateFunction);

  /**
   * Atomically updates (with memory effects as specified by `VarHandle#compareAndSet`) the current value with the results of applying the given function to the current and given values, returning the previous value.
   * @param x the update value
   * @param accumulatorFunction a side-effect-free function of two arguments
   * @return the previous value
   */
  public int getAndAccumulate(int x, IntBinaryOperator accumulatorFunction);

  /**
   * Atomically updates (with memory effects as specified by `VarHandle#compareAndSet`) the current value with the results of applying the given function to the current and given values, returning the updated value.
   * @param x the update value
   * @param accumulatorFunction a side-effect-free function of two arguments
   * @return the updated value
   */
  public int accumulateAndGet(int x, IntBinaryOperator accumulatorFunction);

  /**
   * Returns the String representation of the current value.
   */
  public String toString();

  /**
   * Returns the current value of this `AtomicInteger` as an `int`, with memory effects as specified by `VarHandle#getVolatile`.
   */
  public int intValue();

  /**
   * Returns the current value of this `AtomicInteger` as a `long` after a widening primitive conversion, with memory effects as specified by `VarHandle#getVolatile`.
   */
  public long longValue();

  /**
   * Returns the current value of this `AtomicInteger` as a `float` after a widening primitive conversion, with memory effects as specified by `VarHandle#getVolatile`.
   */
  public float floatValue();

  /**
   * Returns the current value of this `AtomicInteger` as a `double` after a widening primitive conversion, with memory effects as specified by `VarHandle#getVolatile`.
   */
  public double doubleValue();

  /**
   * Returns the current value, with memory semantics of reading as if the variable was declared non-`volatile`.
   * @return the value
   */
  public int getPlain();

  /**
   * Sets the value to `newValue`, with memory semantics of setting as if the variable was declared non-`volatile` and non-`final`.
   * @param newValue the new value
   */
  public void setPlain(int newValue);

  /**
   * Returns the current value, with memory effects as specified by `VarHandle#getOpaque`.
   * @return the value
   */
  public int getOpaque();

  /**
   * Sets the value to `newValue`, with memory effects as specified by `VarHandle#setOpaque`.
   * @param newValue the new value
   */
  public void setOpaque(int newValue);

  /**
   * Returns the current value, with memory effects as specified by `VarHandle#getAcquire`.
   * @return the value
   */
  public int getAcquire();

  /**
   * Sets the value to `newValue`, with memory effects as specified by `VarHandle#setRelease`.
   * @param newValue the new value
   */
  public void setRelease(int newValue);

  /**
   * Atomically sets the value to `newValue` if the current value, referred to as the witness value, `== expectedValue`, with memory effects as specified by `VarHandle#compareAndExchange`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return the witness value, which will be the same as the expected value if successful
   */
  public int compareAndExchange(int expectedValue, int newValue);

  /**
   * Atomically sets the value to `newValue` if the current value, referred to as the witness value, `== expectedValue`, with memory effects as specified by `VarHandle#compareAndExchangeAcquire`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return the witness value, which will be the same as the expected value if successful
   */
  public int compareAndExchangeAcquire(int expectedValue, int newValue);

  /**
   * Atomically sets the value to `newValue` if the current value, referred to as the witness value, `== expectedValue`, with memory effects as specified by `VarHandle#compareAndExchangeRelease`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return the witness value, which will be the same as the expected value if successful
   */
  public int compareAndExchangeRelease(int expectedValue, int newValue);

  /**
   * Possibly atomically sets the value to `newValue` if the current value `== expectedValue`, with memory effects as specified by `VarHandle#weakCompareAndSet`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful
   */
  public boolean weakCompareAndSetVolatile(int expectedValue, int newValue);

  /**
   * Possibly atomically sets the value to `newValue` if the current value `== expectedValue`, with memory effects as specified by `VarHandle#weakCompareAndSetAcquire`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful
   */
  public boolean weakCompareAndSetAcquire(int expectedValue, int newValue);

  /**
   * Possibly atomically sets the value to `newValue` if the current value `== expectedValue`, with memory effects as specified by `VarHandle#weakCompareAndSetRelease`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful
   */
  public boolean weakCompareAndSetRelease(int expectedValue, int newValue);
}

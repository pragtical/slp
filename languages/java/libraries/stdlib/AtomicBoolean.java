import java.util.concurrent.atomic.AtomicBoolean;

/**
 * A `boolean` value that may be updated atomically.
 */
public class AtomicBoolean extends Serializable {

  /**
   * Creates a new `AtomicBoolean` with the given initial value.
   * @param initialValue the initial value
   */
  public AtomicBoolean(boolean initialValue);

  /**
   * Creates a new `AtomicBoolean` with initial value `false`.
   */
  public AtomicBoolean();

  /**
   * Returns the current value, with memory effects as specified by `VarHandle#getVolatile`.
   * @return the current value
   */
  public boolean get();

  /**
   * Atomically sets the value to `newValue` if the current value `== expectedValue`, with memory effects as specified by `VarHandle#compareAndSet`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful. False return indicates that the actual value was not equal to the expected value.
   */
  public boolean compareAndSet(boolean expectedValue, boolean newValue);

  /**
   * Possibly atomically sets the value to `newValue` if the current value `== expectedValue`, with memory effects as specified by `VarHandle#weakCompareAndSetPlain`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful
   */
  public boolean weakCompareAndSet(boolean expectedValue, boolean newValue);

  /**
   * Possibly atomically sets the value to `newValue` if the current value `== expectedValue`, with memory effects as specified by `VarHandle#weakCompareAndSetPlain`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful
   */
  public boolean weakCompareAndSetPlain(boolean expectedValue, boolean newValue);

  /**
   * Sets the value to `newValue`, with memory effects as specified by `VarHandle#setVolatile`.
   * @param newValue the new value
   */
  public void set(boolean newValue);

  /**
   * Sets the value to `newValue`, with memory effects as specified by `VarHandle#setRelease`.
   * @param newValue the new value
   */
  public void lazySet(boolean newValue);

  /**
   * Atomically sets the value to `newValue` and returns the old value, with memory effects as specified by `VarHandle#getAndSet`.
   * @param newValue the new value
   * @return the previous value
   */
  public boolean getAndSet(boolean newValue);

  /**
   * Returns the String representation of the current value.
   */
  public String toString();

  /**
   * Returns the current value, with memory semantics of reading as if the variable was declared non-`volatile`.
   * @return the value
   */
  public boolean getPlain();

  /**
   * Sets the value to `newValue`, with memory semantics of setting as if the variable was declared non-`volatile` and non-`final`.
   * @param newValue the new value
   */
  public void setPlain(boolean newValue);

  /**
   * Returns the current value, with memory effects as specified by `VarHandle#getOpaque`.
   * @return the value
   */
  public boolean getOpaque();

  /**
   * Sets the value to `newValue`, with memory effects as specified by `VarHandle#setOpaque`.
   * @param newValue the new value
   */
  public void setOpaque(boolean newValue);

  /**
   * Returns the current value, with memory effects as specified by `VarHandle#getAcquire`.
   * @return the value
   */
  public boolean getAcquire();

  /**
   * Sets the value to `newValue`, with memory effects as specified by `VarHandle#setRelease`.
   * @param newValue the new value
   */
  public void setRelease(boolean newValue);

  /**
   * Atomically sets the value to `newValue` if the current value, referred to as the witness value, `== expectedValue`, with memory effects as specified by `VarHandle#compareAndExchange`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return the witness value, which will be the same as the expected value if successful
   */
  public boolean compareAndExchange(boolean expectedValue, boolean newValue);

  /**
   * Atomically sets the value to `newValue` if the current value, referred to as the witness value, `== expectedValue`, with memory effects as specified by `VarHandle#compareAndExchangeAcquire`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return the witness value, which will be the same as the expected value if successful
   */
  public boolean compareAndExchangeAcquire(boolean expectedValue, boolean newValue);

  /**
   * Atomically sets the value to `newValue` if the current value, referred to as the witness value, `== expectedValue`, with memory effects as specified by `VarHandle#compareAndExchangeRelease`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return the witness value, which will be the same as the expected value if successful
   */
  public boolean compareAndExchangeRelease(boolean expectedValue, boolean newValue);

  /**
   * Possibly atomically sets the value to `newValue` if the current value `== expectedValue`, with memory effects as specified by `VarHandle#weakCompareAndSet`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful
   */
  public boolean weakCompareAndSetVolatile(boolean expectedValue, boolean newValue);

  /**
   * Possibly atomically sets the value to `newValue` if the current value `== expectedValue`, with memory effects as specified by `VarHandle#weakCompareAndSetAcquire`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful
   */
  public boolean weakCompareAndSetAcquire(boolean expectedValue, boolean newValue);

  /**
   * Possibly atomically sets the value to `newValue` if the current value `== expectedValue`, with memory effects as specified by `VarHandle#weakCompareAndSetRelease`.
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful
   */
  public boolean weakCompareAndSetRelease(boolean expectedValue, boolean newValue);
}

import java.util.concurrent.atomic.AtomicReferenceArray;

/**
 * An array of object references in which elements may be updated atomically.
 */
public class AtomicReferenceArray extends Serializable {

  /**
   * Creates a new AtomicReferenceArray of the given length, with all elements initially null.
   * @param length the length of the array
   */
  public AtomicReferenceArray(int length);

  /**
   * Creates a new AtomicReferenceArray with the same length as, and all elements copied from, the given array.
   * @param array the array to copy elements from
   * @throws NullPointerException if array is null
   */
  public AtomicReferenceArray(E[] array);

  /**
   * Returns the length of the array.
   * @return the length of the array
   */
  public int length();

  /**
   * Returns the current value of the element at index `i`, with memory effects as specified by `VarHandle#getVolatile`.
   * @param i the index
   * @return the current value
   */
  public E get(int i);

  /**
   * Sets the element at index `i` to `newValue`, with memory effects as specified by `VarHandle#setVolatile`.
   * @param i the index
   * @param newValue the new value
   */
  public void set(int i, E newValue);

  /**
   * Sets the element at index `i` to `newValue`, with memory effects as specified by `VarHandle#setRelease`.
   * @param i the index
   * @param newValue the new value
   */
  public void lazySet(int i, E newValue);

  /**
   * Atomically sets the element at index `i` to `newValue` and returns the old value, with memory effects as specified by `VarHandle#getAndSet`.
   * @param i the index
   * @param newValue the new value
   * @return the previous value
   */
  public E getAndSet(int i, E newValue);

  /**
   * Atomically sets the element at index `i` to `newValue` if the element's current value `== expectedValue`, with memory effects as specified by `VarHandle#compareAndSet`.
   * @param i the index
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful. False return indicates that the actual value was not equal to the expected value.
   */
  public boolean compareAndSet(int i, E expectedValue, E newValue);

  /**
   * Possibly atomically sets the element at index `i` to `newValue` if the element's current value `== expectedValue`, with memory effects as specified by `VarHandle#weakCompareAndSetPlain`.
   * @param i the index
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful
   */
  public boolean weakCompareAndSet(int i, E expectedValue, E newValue);

  /**
   * Possibly atomically sets the element at index `i` to `newValue` if the element's current value `== expectedValue`, with memory effects as specified by `VarHandle#weakCompareAndSetPlain`.
   * @param i the index
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful
   */
  public boolean weakCompareAndSetPlain(int i, E expectedValue, E newValue);

  /**
   * Atomically updates (with memory effects as specified by `VarHandle#compareAndSet`) the element at index `i` with the results of applying the given function, returning the previous value.
   * @param i the index
   * @param updateFunction a side-effect-free function
   * @return the previous value
   */
  public E getAndUpdate(int i, UnaryOperator<E> updateFunction);

  /**
   * Atomically updates (with memory effects as specified by `VarHandle#compareAndSet`) the element at index `i` with the results of applying the given function, returning the updated value.
   * @param i the index
   * @param updateFunction a side-effect-free function
   * @return the updated value
   */
  public E updateAndGet(int i, UnaryOperator<E> updateFunction);

  /**
   * Atomically updates (with memory effects as specified by `VarHandle#compareAndSet`) the element at index `i` with the results of applying the given function to the current and given values, returning the previous value.
   * @param i the index
   * @param x the update value
   * @param accumulatorFunction a side-effect-free function of two arguments
   * @return the previous value
   */
  public E getAndAccumulate(int i, E x, BinaryOperator<E> accumulatorFunction);

  /**
   * Atomically updates (with memory effects as specified by `VarHandle#compareAndSet`) the element at index `i` with the results of applying the given function to the current and given values, returning the updated value.
   * @param i the index
   * @param x the update value
   * @param accumulatorFunction a side-effect-free function of two arguments
   * @return the updated value
   */
  public E accumulateAndGet(int i, E x, BinaryOperator<E> accumulatorFunction);

  /**
   * Returns the String representation of the current values of array.
   */
  public String toString();

  /**
   * Returns the current value of the element at index `i`, with memory semantics of reading as if the variable was declared non-`volatile`.
   * @param i the index
   * @return the value
   */
  public E getPlain(int i);

  /**
   * Sets the element at index `i` to `newValue`, with memory semantics of setting as if the variable was declared non-`volatile` and non-`final`.
   * @param i the index
   * @param newValue the new value
   */
  public void setPlain(int i, E newValue);

  /**
   * Returns the current value of the element at index `i`, with memory effects as specified by `VarHandle#getOpaque`.
   * @param i the index
   * @return the value
   */
  public E getOpaque(int i);

  /**
   * Sets the element at index `i` to `newValue`, with memory effects as specified by `VarHandle#setOpaque`.
   * @param i the index
   * @param newValue the new value
   */
  public void setOpaque(int i, E newValue);

  /**
   * Returns the current value of the element at index `i`, with memory effects as specified by `VarHandle#getAcquire`.
   * @param i the index
   * @return the value
   */
  public E getAcquire(int i);

  /**
   * Sets the element at index `i` to `newValue`, with memory effects as specified by `VarHandle#setRelease`.
   * @param i the index
   * @param newValue the new value
   */
  public void setRelease(int i, E newValue);

  /**
   * Atomically sets the element at index `i` to `newValue` if the element's current value, referred to as the witness value, `== expectedValue`, with memory effects as specified by `VarHandle#compareAndExchange`.
   * @param i the index
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return the witness value, which will be the same as the expected value if successful
   */
  public E compareAndExchange(int i, E expectedValue, E newValue);

  /**
   * Atomically sets the element at index `i` to `newValue` if the element's current value, referred to as the witness value, `== expectedValue`, with memory effects as specified by `VarHandle#compareAndExchangeAcquire`.
   * @param i the index
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return the witness value, which will be the same as the expected value if successful
   */
  public E compareAndExchangeAcquire(int i, E expectedValue, E newValue);

  /**
   * Atomically sets the element at index `i` to `newValue` if the element's current value, referred to as the witness value, `== expectedValue`, with memory effects as specified by `VarHandle#compareAndExchangeRelease`.
   * @param i the index
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return the witness value, which will be the same as the expected value if successful
   */
  public E compareAndExchangeRelease(int i, E expectedValue, E newValue);

  /**
   * Possibly atomically sets the element at index `i` to `newValue` if the element's current value `== expectedValue`, with memory effects as specified by `VarHandle#weakCompareAndSet`.
   * @param i the index
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful
   */
  public boolean weakCompareAndSetVolatile(int i, E expectedValue, E newValue);

  /**
   * Possibly atomically sets the element at index `i` to `newValue` if the element's current value `== expectedValue`, with memory effects as specified by `VarHandle#weakCompareAndSetAcquire`.
   * @param i the index
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful
   */
  public boolean weakCompareAndSetAcquire(int i, E expectedValue, E newValue);

  /**
   * Possibly atomically sets the element at index `i` to `newValue` if the element's current value `== expectedValue`, with memory effects as specified by `VarHandle#weakCompareAndSetRelease`.
   * @param i the index
   * @param expectedValue the expected value
   * @param newValue the new value
   * @return `true` if successful
   */
  public boolean weakCompareAndSetRelease(int i, E expectedValue, E newValue);
}

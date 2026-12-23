/**
 * This class provides thread-local variables.
 */
public class ThreadLocal {

  /**
   * Creates a thread local variable.
   * @param supplier the supplier to be used to determine the initial value
   * @return a new thread local variable
   * @throws NullPointerException if the specified supplier is null
   */
  public static ThreadLocal<S> withInitial(Supplier<? extends S> supplier);

  /**
   * Creates a thread local variable.
   */
  public ThreadLocal();

  /**
   * Returns the value in the current thread's copy of this thread-local variable.
   * @return the current thread's value of this thread-local
   */
  public T get();

  /**
   * Sets the current thread's copy of this thread-local variable to the specified value.
   * @param value the value to be stored in the current thread's copy of this thread-local.
   */
  public void set(T value);

  /**
   * Removes the current thread's value for this thread-local variable.
   */
  public void remove();
}

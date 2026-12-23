/**
 * Class `Object` is the root of the class hierarchy.
 */
public class Object {

  /**
   * Constructs a new object.
   */
  public Object();

  /**
   * Returns the runtime class of this `Object`.
   * @return The `Class` object that represents the runtime class of this object.
   */
  public Class<?> getClass();

  /**
   * Returns a hash code value for this object.
   */
  public int hashCode();

  /**
   * Indicates whether some other object is "equal to" this one.
   * @param obj the reference object with which to compare.
   * @return `true` if this object is the same as the obj argument; `false` otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Returns a string representation of the object.
   */
  public String toString();

  /**
   * Wakes up a single thread that is waiting on this object's monitor.
   * @throws IllegalMonitorStateException if the current thread is not the owner of this object's monitor.
   */
  public void notify();

  /**
   * Wakes up all threads that are waiting on this object's monitor.
   * @throws IllegalMonitorStateException if the current thread is not the owner of this object's monitor.
   */
  public void notifyAll();

  /**
   * Causes the current thread to wait until it is awakened, typically by being notified or interrupted.
   * @throws IllegalMonitorStateException if the current thread is not the owner of the object's monitor
   * @throws InterruptedException if any thread interrupted the current thread before or while the current thread was waiting. The interrupted status of the current thread is cleared when this exception is thrown.
   */
  public void wait();

  /**
   * Causes the current thread to wait until it is awakened, typically by being notified or interrupted, or until a certain amount of real time has elapsed.
   * @param timeoutMillis the maximum time to wait, in milliseconds
   * @throws IllegalArgumentException if `timeoutMillis` is negative
   * @throws IllegalMonitorStateException if the current thread is not the owner of the object's monitor
   * @throws InterruptedException if any thread interrupted the current thread before or while the current thread was waiting. The interrupted status of the current thread is cleared when this exception is thrown.
   */
  public void wait(long timeoutMillis);

  /**
   * Causes the current thread to wait until it is awakened, typically by being notified or interrupted, or until a certain amount of real time has elapsed.
   * @param timeoutMillis the maximum time to wait, in milliseconds
   * @param nanos additional time, in nanoseconds, in the range 0-999999 inclusive
   * @throws IllegalArgumentException if `timeoutMillis` is negative, or if the value of `nanos` is out of range
   * @throws IllegalMonitorStateException if the current thread is not the owner of the object's monitor
   * @throws InterruptedException if any thread interrupted the current thread before or while the current thread was waiting. The interrupted status of the current thread is cleared when this exception is thrown.
   */
  public void wait(long timeoutMillis, int nanos);
}
